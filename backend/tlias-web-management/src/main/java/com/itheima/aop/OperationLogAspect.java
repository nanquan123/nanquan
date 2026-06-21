package com.itheima.aop;

import com.itheima.mapper.*;
import com.itheima.pojo.*;
import com.itheima.utils.CurrentHolder;
import lombok.extern.slf4j.Slf4j;
import org.aspectj.lang.ProceedingJoinPoint;
import org.aspectj.lang.annotation.Around;
import org.aspectj.lang.annotation.Aspect;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Component;

import java.time.LocalDateTime;
import java.util.*;

@Slf4j
@Component
@Aspect
public class OperationLogAspect {
    @Autowired
    private OperateLogMapper operateLogMapper;
    @Autowired
    private DeptMapper deptMapper;
    @Autowired
    private EmpMapper empMapper;
    @Autowired
    private ClazzMapper clazzMapper;
    @Autowired
    private StudentMapper studentMapper;
    @Autowired
    private CourseMapper courseMapper;

    @Around("@annotation(com.itheima.anno.Log)")
    public Object logOperation(ProceedingJoinPoint joinPoint) throws Throwable {
        long start = System.currentTimeMillis();
        String className = joinPoint.getTarget().getClass().getName();
        String methodName = joinPoint.getSignature().getName();
        Object[] args = joinPoint.getArgs();

        // 对于删除操作，在执行前先获取要删除的对象名称
        String preDeletedName = null;
        if (methodName.contains("delete") || methodName.contains("remove")) {
            preDeletedName = getObjectNameBeforeDelete(className, methodName, args);
        }
        Object oldObject = null;
        if (methodName.contains("update")) {
            oldObject = getObjectBeforeUpdate(className, args);
        }

        Object result = joinPoint.proceed();

        long end = System.currentTimeMillis();
        long costTime = end - start;

        OperateLog operateLog = new OperateLog();
        operateLog.setOperateEmpId(CurrentHolder.getCurrentId());
        operateLog.setOperateTime(LocalDateTime.now());
        operateLog.setClassName(className);
        operateLog.setMethodName(methodName);
        operateLog.setMethodParams(null);
        operateLog.setReturnValue(null);
        operateLog.setCostTime(costTime);
        operateLog.setOperateEmpName(CurrentHolder.getCurrentNAME());

        // 解析操作类型、操作对象类别和对象名称
        resolveBusinessInfo(operateLog, className, methodName, args, preDeletedName);
        fillChangeContent(operateLog, className, args, oldObject);
        fillBusinessContent(operateLog, className, methodName, args, oldObject, preDeletedName);

        log.info("操作日志：{}", operateLog);
        operateLogMapper.insert(operateLog);
        return result;
    }

    /**
     * 在执行删除前，先查询出要删除的对象名称
     */
    private String getObjectNameBeforeDelete(String className, String methodName, Object[] args) {
        if (args == null || args.length == 0) {
            return null;
        }
        try {
            if (className.contains("DeptController")) {
                // 部门删除：参数是Integer id
                if (args[0] instanceof Integer) {
                    Dept dept = deptMapper.getById((Integer) args[0]);
                    return dept != null ? dept.getName() : null;
                }
            } else if (className.contains("EmpController")) {
                // 员工删除：参数是List<Integer> ids
                if (args[0] instanceof List) {
                    List<Integer> ids = (List<Integer>) args[0];
                    if (ids.size() == 1) {
                        Emp emp = empMapper.getById(ids.get(0));
                        return emp != null ? emp.getName() : null;
                    } else if (ids.size() > 1) {
                        // 批量删除，拼接所有名称
                        List<String> names = ids.stream()
                                .map(id -> {
                                    Emp emp = empMapper.getById(id);
                                    return emp != null ? emp.getName() : null;
                                })
                                .filter(n -> n != null)
                                .collect(ArrayList::new, ArrayList::add, ArrayList::addAll);
                        return String.join("、", names);
                    }
                }
            } else if (className.contains("ClazzController")) {
                // 班级删除：参数是Integer id
                if (args[0] instanceof Integer) {
                    Clazz clazz = clazzMapper.getInfo((Integer) args[0]);
                    return clazz != null ? clazz.getName() : null;
                }
            } else if (className.contains("StudentController")) {
                // 学生删除：参数是List<Integer> ids
                if (args[0] instanceof List) {
                    List<Integer> ids = (List<Integer>) args[0];
                    if (ids.size() == 1) {
                        Student student = studentMapper.getById(ids.get(0));
                        return student != null ? student.getName() : null;
                    } else if (ids.size() > 1) {
                        List<String> names = ids.stream()
                                .map(id -> {
                                    Student student = studentMapper.getById(id);
                                    return student != null ? student.getName() : null;
                                })
                                .filter(n -> n != null)
                                .collect(ArrayList::new, ArrayList::add, ArrayList::addAll);
                        return String.join("、", names);
                    }
                }
            } else if (className.contains("CourseController")) {
                if (args[0] instanceof Integer) {
                    Course course = courseMapper.getById((Integer) args[0]);
                    return course != null ? String.valueOf(course.getId()) : null;
                }
            }
        } catch (Exception e) {
            log.warn("获取删除对象名称失败", e);
        }
        return null;
    }

    /**
     * 根据类名、方法名和参数解析出业务相关的操作信息
     */
    private void resolveBusinessInfo(OperateLog operateLog, String className, String methodName, Object[] args, String preDeletedName) {
        // 1. 解析操作类型
        if (methodName.contains("save") || methodName.contains("add") || methodName.contains("insert")) {
            operateLog.setOperation("新增");
        } else if (methodName.contains("delete") || methodName.contains("remove")) {
            operateLog.setOperation("删除");
        } else if (methodName.contains("update")) {
            operateLog.setOperation("修改");
        }

        // 2. 解析操作对象类别和对象名称
        if (className.contains("DeptController")) {
            operateLog.setCategory("部门");
            resolveDeptInfo(operateLog, methodName, args, preDeletedName);
        } else if (className.contains("EmpController")) {
            operateLog.setCategory("员工");
            resolveEmpInfo(operateLog, methodName, args, preDeletedName);
        } else if (className.contains("ClazzController")) {
            operateLog.setCategory("班级");
            resolveClazzInfo(operateLog, methodName, args, preDeletedName);
        } else if (className.contains("StudentController")) {
            operateLog.setCategory("学生");
            resolveStudentInfo(operateLog, methodName, args, preDeletedName);
        } else if (className.contains("CourseController")) {
            operateLog.setCategory("课程");
            resolveCourseInfo(operateLog, args, preDeletedName);
        } else if (className.contains("AttendanceController")) {
            operateLog.setCategory("考勤");
            operateLog.setOperation(attendanceOperation(methodName));
        } else if (className.contains("LeaveRequestController")) {
            operateLog.setCategory("请假");
            operateLog.setOperation(leaveOperation(methodName));
        }
    }

    private String attendanceOperation(String methodName) {
        if (methodName.contains("startSign")) return "发起签到";
        if (methodName.equals("sign") || methodName.contains("scanSign") || methodName.contains("codeSign")) return "签到";
        if (methodName.contains("batchSign")) return "批量签到";
        if (methodName.contains("endSign")) return "结束签到";
        return "考勤操作";
    }

    private String leaveOperation(String methodName) {
        if (methodName.contains("submit")) return "提交请假";
        if (methodName.contains("approve")) return "审批请假";
        return "请假操作";
    }

    private void resolveDeptInfo(OperateLog operateLog, String methodName, Object[] args, String preDeletedName) {
        if (args != null && args.length > 0) {
            Object arg = args[0];
            if (arg instanceof com.itheima.pojo.Dept) {
                com.itheima.pojo.Dept dept = (com.itheima.pojo.Dept) arg;
                operateLog.setObjectName(dept.getName());
            } else if (arg instanceof Integer && preDeletedName != null) {
                // 删除操作，使用预查询的名称
                operateLog.setObjectName(preDeletedName);
            }
        }
    }

    private void resolveEmpInfo(OperateLog operateLog, String methodName, Object[] args, String preDeletedName) {
        if (args != null && args.length > 0) {
            Object arg = args[0];
            if (arg instanceof com.itheima.pojo.Emp) {
                com.itheima.pojo.Emp emp = (com.itheima.pojo.Emp) arg;
                // 员工展示name属性
                operateLog.setObjectName(emp.getName());
            } else if (arg instanceof List && preDeletedName != null) {
                // 删除操作，使用预查询的名称
                operateLog.setObjectName(preDeletedName);
            }
        }
    }

    private void resolveClazzInfo(OperateLog operateLog, String methodName, Object[] args, String preDeletedName) {
        if (args != null && args.length > 0) {
            Object arg = args[0];
            if (arg instanceof com.itheima.pojo.Clazz) {
                com.itheima.pojo.Clazz clazz = (com.itheima.pojo.Clazz) arg;
                operateLog.setObjectName(clazz.getName());
            } else if (arg instanceof Integer && preDeletedName != null) {
                // 删除操作，使用预查询的名称
                operateLog.setObjectName(preDeletedName);
            }
        }
    }

    private void resolveStudentInfo(OperateLog operateLog, String methodName, Object[] args, String preDeletedName) {
        if (args != null && args.length > 0) {
            Object arg = args[0];
            if (arg instanceof com.itheima.pojo.Student) {
                com.itheima.pojo.Student student = (com.itheima.pojo.Student) arg;
                operateLog.setObjectName(student.getName());
            } else if (arg instanceof List && preDeletedName != null) {
                // 删除操作，使用预查询的名称
                operateLog.setObjectName(preDeletedName);
            }
        }
    }

    private void resolveCourseInfo(OperateLog operateLog, Object[] args, String preDeletedName) {
        if (args != null && args.length > 0) {
            Object arg = args[0];
            if (arg instanceof Course) {
                Course course = (Course) arg;
                operateLog.setObjectName(course.getName());
            } else if (arg instanceof Integer && preDeletedName != null) {
                operateLog.setObjectName(preDeletedName);
            }
        }
    }

    private Object getObjectBeforeUpdate(String className, Object[] args) {
        if (args == null || args.length == 0 || args[0] == null) {
            return null;
        }
        try {
            Object arg = args[0];
            if (className.contains("CourseController") && arg instanceof Course course && course.getId() != null) {
                return courseMapper.getById(course.getId());
            }
            if (className.contains("StudentController") && arg instanceof Student student && student.getId() != null) {
                return studentMapper.getById(student.getId());
            }
            if (className.contains("EmpController") && arg instanceof Emp emp && emp.getId() != null) {
                return empMapper.getById(emp.getId());
            }
            if (className.contains("ClazzController") && arg instanceof Clazz clazz && clazz.getId() != null) {
                return clazzMapper.getInfo(clazz.getId());
            }
        } catch (Exception e) {
            log.warn("获取修改前数据失败", e);
        }
        return null;
    }

    private void fillChangeContent(OperateLog operateLog, String className, Object[] args, Object oldObject) {
        String content = null;
        if (className.contains("CourseController")) {
            content = buildCourseChangeContent(oldObject, args);
        } else if (className.contains("StudentController")) {
            content = buildStudentChangeContent(oldObject, args);
        } else if (className.contains("EmpController")) {
            content = buildEmpChangeContent(oldObject, args);
        } else if (className.contains("ClazzController")) {
            content = buildClazzChangeContent(oldObject, args);
        }
        if (content != null && !content.isBlank()) {
            operateLog.setChangeContent(content);
        }
    }

    private String buildCourseChangeContent(Object oldObject, Object[] args) {
        if (!(oldObject instanceof Course oldCourse) || args == null || args.length == 0 || !(args[0] instanceof Course newCourse)) {
            return null;
        }
        List<String> changes = new ArrayList<>();
        addChange(changes, "课程名称", oldCourse.getName(), newCourse.getName());
        addChange(changes, "授课班级", clazzName(oldCourse.getClazzId()), clazzName(newCourse.getClazzId()));
        addChange(changes, "授课教师", empName(oldCourse.getTeacherId()), empName(newCourse.getTeacherId()));
        addChange(changes, "上课日期", oldCourse.getCourseDate(), newCourse.getCourseDate());
        addChange(changes, "上课时间", oldCourse.getStartTime(), newCourse.getStartTime());
        addChange(changes, "下课时间", oldCourse.getEndTime(), newCourse.getEndTime());
        addChange(changes, "教室", oldCourse.getRoom(), newCourse.getRoom());
        return String.join("；", changes);
    }

    private String buildStudentChangeContent(Object oldObject, Object[] args) {
        if (!(oldObject instanceof Student oldStudent) || args == null || args.length == 0 || !(args[0] instanceof Student newStudent)) {
            return null;
        }
        List<String> changes = new ArrayList<>();
        addChange(changes, "姓名", oldStudent.getName(), newStudent.getName());
        addChange(changes, "手机号", oldStudent.getPhone(), newStudent.getPhone());
        addChange(changes, "班级", clazzName(oldStudent.getClazzId()), clazzName(newStudent.getClazzId()));
        addChange(changes, "学历", degreeName(oldStudent.getDegree()), degreeName(newStudent.getDegree()));
        return String.join("；", changes);
    }

    private String buildEmpChangeContent(Object oldObject, Object[] args) {
        if (!(oldObject instanceof Emp oldEmp) || args == null || args.length == 0 || !(args[0] instanceof Emp newEmp)) {
            return null;
        }
        List<String> changes = new ArrayList<>();
        addChange(changes, "姓名", oldEmp.getName(), newEmp.getName());
        addChange(changes, "手机号", oldEmp.getPhone(), newEmp.getPhone());
        addChange(changes, "部门", deptName(oldEmp.getDeptId()), deptName(newEmp.getDeptId()));
        addChange(changes, "薪资", oldEmp.getSalary(), newEmp.getSalary());
        addChange(changes, "主职位", jobName(oldEmp.getJob()), jobName(newEmp.getJob()));
        return String.join("；", changes);
    }

    private String buildClazzChangeContent(Object oldObject, Object[] args) {
        if (!(oldObject instanceof Clazz oldClazz) || args == null || args.length == 0 || !(args[0] instanceof Clazz newClazz)) {
            return null;
        }
        List<String> changes = new ArrayList<>();
        addChange(changes, "班级名称", oldClazz.getName(), newClazz.getName());
        addChange(changes, "教室", oldClazz.getRoom(), newClazz.getRoom());
        addChange(changes, "班主任", empName(oldClazz.getMasterId()), empName(newClazz.getMasterId()));
        addChange(changes, "开课日期", oldClazz.getBeginDate(), newClazz.getBeginDate());
        addChange(changes, "结课日期", oldClazz.getEndDate(), newClazz.getEndDate());
        return String.join("；", changes);
    }

    private void addChange(List<String> changes, String label, Object oldValue, Object newValue) {
        if (newValue == null || Objects.equals(oldValue, newValue)) {
            return;
        }
        changes.add(label + "：由" + displayValue(oldValue) + "改为" + displayValue(newValue));
    }

    private void fillBusinessContent(OperateLog operateLog, String className, String methodName, Object[] args,
                                     Object oldObject, String preDeletedName) {
        String content = null;
        if (className.contains("DeptController")) {
            content = buildDeptBusinessContent(methodName, args, preDeletedName);
        } else if (className.contains("EmpController")) {
            content = buildEmpBusinessContent(methodName, args, preDeletedName, operateLog.getChangeContent());
        } else if (className.contains("ClazzController")) {
            content = buildClazzBusinessContent(methodName, args, preDeletedName, operateLog.getChangeContent());
        } else if (className.contains("StudentController")) {
            content = buildStudentBusinessContent(methodName, args, preDeletedName, operateLog.getChangeContent());
        } else if (className.contains("CourseController")) {
            content = buildCourseBusinessContent(methodName, args, preDeletedName, operateLog.getChangeContent());
        } else if (className.contains("AttendanceController")) {
            content = buildAttendanceBusinessContent(methodName, args);
        } else if (className.contains("LeaveRequestController")) {
            content = buildLeaveBusinessContent(methodName, args);
        }
        if (content == null || content.isBlank()) {
            content = operateLog.getOperation() + operateLog.getCategory() + "：" + displayValue(operateLog.getObjectName());
        }
        operateLog.setChangeContent(content);
    }

    private String buildDeptBusinessContent(String methodName, Object[] args, String preDeletedName) {
        if (methodName.contains("delete")) {
            return "删除部门：" + displayValue(preDeletedName);
        }
        if (args != null && args.length > 0 && args[0] instanceof Dept dept) {
            if (methodName.contains("add") || methodName.contains("save")) {
                return "新增部门：" + displayValue(dept.getName());
            }
            if (methodName.contains("update")) {
                return "修改部门：" + displayValue(dept.getName());
            }
        }
        return null;
    }

    private String buildEmpBusinessContent(String methodName, Object[] args, String preDeletedName, String changes) {
        if (methodName.contains("delete")) {
            return "删除员工：" + displayValue(preDeletedName);
        }
        if (args != null && args.length > 0 && args[0] instanceof Emp emp) {
            if (methodName.contains("save")) {
                return "新增员工：" + displayValue(emp.getName()) + "，部门：" + deptName(emp.getDeptId())
                        + "，角色职位：" + roleNames(emp.getRoleIds());
            }
            if (methodName.contains("update")) {
                return "修改员工：" + displayValue(emp.getName()) + appendChanges(changes);
            }
        }
        return null;
    }

    private String buildClazzBusinessContent(String methodName, Object[] args, String preDeletedName, String changes) {
        if (methodName.contains("delete")) {
            return "删除班级：" + displayValue(preDeletedName);
        }
        if (args != null && args.length > 0 && args[0] instanceof Clazz clazz) {
            if (methodName.contains("save")) {
                return "新增班级：" + displayValue(clazz.getName()) + "，教室：" + displayValue(clazz.getRoom())
                        + "，班主任：" + empName(clazz.getMasterId());
            }
            if (methodName.contains("update")) {
                return "修改班级：" + displayValue(clazz.getName()) + appendChanges(changes);
            }
        }
        return null;
    }

    private String buildStudentBusinessContent(String methodName, Object[] args, String preDeletedName, String changes) {
        if (methodName.contains("delete")) {
            return "删除学员：" + displayValue(preDeletedName);
        }
        if (methodName.contains("violationHandle") && args != null && args.length >= 3) {
            Integer studentId = args[0] instanceof Integer value ? value : null;
            Integer score = args[1] instanceof Integer value ? value : null;
            String reason = args[2] == null ? null : String.valueOf(args[2]);
            Integer courseId = args.length > 3 && args[3] instanceof Integer value ? value : null;
            return "处理学员违纪：" + studentName(studentId) + "，违纪原因：" + displayValue(reason)
                    + "，扣分：" + displayValue(score) + "分，违纪课程：" + courseName(courseId);
        }
        if (args != null && args.length > 0 && args[0] instanceof Student student) {
            if (methodName.contains("save")) {
                return "新增学员：" + displayValue(student.getName()) + "，班级：" + clazzName(student.getClazzId());
            }
            if (methodName.contains("update")) {
                return "修改学员：" + displayValue(student.getName()) + appendChanges(changes);
            }
        }
        return null;
    }

    private String buildCourseBusinessContent(String methodName, Object[] args, String preDeletedName, String changes) {
        if (methodName.contains("delete")) {
            return "删除课程：" + displayValue(preDeletedName);
        }
        if (args != null && args.length > 0 && args[0] instanceof Course course) {
            if (methodName.contains("save")) {
                return "新增课程：" + displayValue(course.getName()) + "，授课班级：" + clazzName(course.getClazzId())
                        + "，授课教师：" + empName(course.getTeacherId()) + "，上课时间："
                        + displayValue(course.getCourseDate()) + " " + displayValue(course.getStartTime()) + "至" + displayValue(course.getEndTime());
            }
            if (methodName.contains("update")) {
                return "修改课程：" + displayValue(course.getName()) + appendChanges(changes);
            }
        }
        return null;
    }

    private String buildAttendanceBusinessContent(String methodName, Object[] args) {
        if (methodName.contains("startSign")) {
            Integer courseId = argInt(args, 0);
            Integer signType = argInt(args, 1);
            return "发起签到：" + courseName(courseId) + "，签到方式：" + signTypeName(signType);
        }
        if (methodName.equals("sign") || methodName.contains("scanSign") || methodName.contains("codeSign")) {
            Map<?, ?> map = firstMap(args);
            Integer courseId = map == null ? argInt(args, 0) : mapInt(map, "courseId");
            Integer studentId = map == null ? argInt(args, 1) : mapInt(map, "studentId");
            Integer status = map == null ? argInt(args, 3) : mapInt(map, "status");
            return "学员签到：" + studentName(studentId) + "，课程：" + courseName(courseId) + "，签到结果：" + attendanceStatusName(status);
        }
        if (methodName.contains("batchSign")) {
            Map<?, ?> map = firstMap(args);
            Integer courseId = mapInt(map, "courseId");
            Object students = map == null ? null : map.get("studentIds");
            int count = students instanceof Collection<?> collection ? collection.size() : 0;
            return "批量签到：" + courseName(courseId) + "，签到人数：" + count + "人";
        }
        if (methodName.contains("endSign")) {
            return "结束签到：" + courseName(argInt(args, 0));
        }
        return null;
    }

    private String buildLeaveBusinessContent(String methodName, Object[] args) {
        if (methodName.contains("submit") && args != null && args.length > 0 && args[0] instanceof LeaveRequest leave) {
            return "提交请假申请：" + studentName(leave.getStudentId()) + "，请假时间："
                    + displayValue(leave.getStartDate()) + "至" + displayValue(leave.getEndDate())
                    + "，请假原因：" + displayValue(leave.getReason());
        }
        if (methodName.contains("approve")) {
            Map<?, ?> map = firstMap(args);
            Integer leaveId = mapInt(map, "leaveId");
            Integer action = mapInt(map, "action");
            String comment = map == null || map.get("comment") == null ? null : String.valueOf(map.get("comment"));
            return "审批请假申请：申请编号" + displayValue(leaveId) + "，审批结果：" + approvalActionName(action)
                    + "，审批意见：" + displayValue(comment);
        }
        return null;
    }

    private String appendChanges(String changes) {
        return changes == null || changes.isBlank() ? "，未发现字段变化" : "，" + changes;
    }

    private String displayValue(Object value) {
        if (value == null || String.valueOf(value).isBlank()) {
            return "空";
        }
        return String.valueOf(value);
    }

    private String deptName(Integer id) {
        if (id == null) return "空";
        try {
            Dept dept = deptMapper.getById(id);
            return dept == null ? "未知部门" : dept.getName();
        } catch (Exception e) {
            return "未知部门";
        }
    }

    private String clazzName(Integer id) {
        if (id == null) return "空";
        try {
            Clazz clazz = clazzMapper.getInfo(id);
            return clazz == null ? "未知班级" : clazz.getName();
        } catch (Exception e) {
            return "未知班级";
        }
    }

    private String empName(Integer id) {
        if (id == null) return "空";
        try {
            Emp emp = empMapper.getById(id);
            return emp == null ? "未知员工" : emp.getName();
        } catch (Exception e) {
            return "未知员工";
        }
    }

    private String studentName(Integer id) {
        if (id == null) return "空";
        try {
            Student student = studentMapper.getById(id);
            return student == null ? "未知学员" : student.getName();
        } catch (Exception e) {
            return "未知学员";
        }
    }

    private String courseName(Integer id) {
        if (id == null) return "空";
        try {
            Course course = courseMapper.getById(id);
            return course == null ? "未知课程" : course.getName();
        } catch (Exception e) {
            return "未知课程";
        }
    }

    private String roleNames(List<Integer> roleIds) {
        if (roleIds == null || roleIds.isEmpty()) return "空";
        Map<Integer, String> names = Map.of(
                1, "超级管理员",
                2, "班主任",
                3, "讲师",
                4, "学工主管",
                5, "教研主管",
                6, "咨询师"
        );
        List<String> result = roleIds.stream().map(id -> names.getOrDefault(id, "角色" + id)).toList();
        return String.join("、", result);
    }

    private String degreeName(Integer degree) {
        return switch (degree == null ? 0 : degree) {
            case 1 -> "初中";
            case 2 -> "高中";
            case 3 -> "大专";
            case 4 -> "本科";
            case 5 -> "硕士";
            case 6 -> "博士";
            default -> "空";
        };
    }

    private String jobName(Integer job) {
        return switch (job == null ? 0 : job) {
            case 1 -> "班主任";
            case 2 -> "讲师";
            case 3 -> "学工主管";
            case 4 -> "教研主管";
            case 5 -> "咨询师";
            case 6 -> "超级管理员";
            default -> "空";
        };
    }

    private String signTypeName(Integer signType) {
        return switch (signType == null ? 0 : signType) {
            case 1 -> "班主任代签";
            case 2 -> "扫码签到";
            case 3 -> "签到码签到";
            default -> "空";
        };
    }

    private String attendanceStatusName(Integer status) {
        return switch (status == null ? 1 : status) {
            case 1 -> "正常";
            case 2 -> "迟到";
            case 3 -> "早退";
            case 4 -> "缺勤";
            case 5 -> "请假";
            default -> "正常";
        };
    }

    private String approvalActionName(Integer action) {
        return switch (action == null ? 0 : action) {
            case 1 -> "通过";
            case 2 -> "驳回";
            default -> "空";
        };
    }

    private Integer argInt(Object[] args, int index) {
        return args != null && args.length > index && args[index] instanceof Integer value ? value : null;
    }

    private Map<?, ?> firstMap(Object[] args) {
        return args != null && args.length > 0 && args[0] instanceof Map<?, ?> map ? map : null;
    }

    private Integer mapInt(Map<?, ?> map, String key) {
        return map != null && map.get(key) instanceof Integer value ? value : null;
    }

    private String maskSensitive(String value) {
        if (value == null) {
            return null;
        }
        return value
                .replaceAll("(?i)(password=)[^,)}]+", "$1***")
                .replaceAll("(?i)(token=)[^,)}]+", "$1***")
                .replaceAll("(?i)(jwt=)[^,)}]+", "$1***")
                .replaceAll("(idCard=)[^,)}]+", "$1***");
    }
}
