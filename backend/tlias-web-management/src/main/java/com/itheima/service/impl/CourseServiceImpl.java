package com.itheima.service.impl;

import com.github.pagehelper.PageHelper;
import com.github.pagehelper.PageInfo;
import com.itheima.mapper.CourseMapper;
import com.itheima.mapper.StudentMapper;
import com.itheima.mapper.AttendanceMapper;
import com.itheima.pojo.Attendance;
import com.itheima.pojo.Course;
import com.itheima.pojo.PageResult;
import com.itheima.service.CourseService;
import com.itheima.service.DataScopeService;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.LocalDate;
import java.time.LocalDateTime;
import java.time.LocalTime;
import java.util.List;
import java.util.Map;
import java.util.stream.Collectors;

@Slf4j
@Service
public class CourseServiceImpl implements CourseService {

    @Autowired
    private CourseMapper courseMapper;

    @Autowired
    private StudentMapper studentMapper;

    @Autowired
    private AttendanceMapper attendanceMapper;
    @Autowired
    private DataScopeService dataScopeService;

    @Override
    @Transactional
    public void save(Course course) {
        // 1. 新增课程
        course.setStatus(0); // 默认未开始
        courseMapper.insert(course);

        // 2. 为该班级所有学生生成初始考勤记录
        List<Integer> studentIds = studentMapper.getStudentIdsByClazzId(course.getClazzId());
        if (studentIds != null && !studentIds.isEmpty()) {
            List<Attendance> attendanceList = studentIds.stream().map(studentId -> {
                Attendance attendance = new Attendance();
                attendance.setCourseId(course.getId());
                attendance.setStudentId(studentId);
                return attendance;
            }).collect(Collectors.toList());
            attendanceMapper.insertBatch(attendanceList);
            log.info("为课程{}生成了{}条考勤记录", course.getId(), attendanceList.size());
        }
    }

    @Override
    public PageResult<Course> page(String name, Integer clazzId, LocalDate begin, LocalDate end,
                                   Integer page, Integer pageSize) {
        boolean restrictScope = !dataScopeService.canViewAllCourses();
        List<Integer> scopeClazzIds = dataScopeService.visibleClazzIdsForCourses();
        Integer scopeTeacherId = dataScopeService.currentTeacherIdForCourses();

        PageHelper.startPage(page, pageSize);
        List<Course> courseList = courseMapper.list(name, clazzId, begin, end,
                restrictScope, scopeClazzIds, scopeTeacherId);
        // 动态计算课程状态
        LocalDateTime now = LocalDateTime.now();
        for (Course course : courseList) {
            if (course.getStatus() != null && course.getStatus() == 3) {
                continue; // 已取消的不变
            }
            LocalDateTime courseStart = LocalDateTime.of(course.getCourseDate(), course.getStartTime());
            LocalDateTime courseEnd = LocalDateTime.of(course.getCourseDate(), course.getEndTime());
            if (now.isBefore(courseStart)) {
                course.setStatus(0); // 未开始
            } else if (now.isAfter(courseEnd)) {
                course.setStatus(2); // 已结束
            } else {
                course.setStatus(1); // 进行中
            }
        }
        PageInfo<Course> pageInfo = new PageInfo<>(courseList);
        return new PageResult<>(pageInfo.getTotal(), pageInfo.getList());
    }

    @Override
    public Course getInfo(Integer id) {
        dataScopeService.requireCourseVisible(id);
        return courseMapper.getById(id);
    }

    @Override
    @Transactional
    public void update(Course course) {
        // 1. 查询原课程信息
        dataScopeService.requireCourseVisible(course.getId());
        Course oldCourse = courseMapper.getById(course.getId());
        if (oldCourse == null) {
            throw new com.itheima.exception.BusinessException(com.itheima.enums.ErrorCode.NOT_FOUND, "课程不存在");
        }
        LocalDateTime courseStart = LocalDateTime.of(oldCourse.getCourseDate(), oldCourse.getStartTime());
        if (!LocalDateTime.now().isBefore(courseStart)) {
            throw new com.itheima.exception.BusinessException(com.itheima.enums.ErrorCode.CONFLICT, "课程已开始，不能再修改");
        }
        Integer oldClazzId = oldCourse != null ? oldCourse.getClazzId() : null;
        Integer newClazzId = course.getClazzId();

        // 2. 更新课程信息
        courseMapper.update(course);

        // 3. 如果班级发生了变化，同步更新考勤记录
        if (newClazzId != null && !newClazzId.equals(oldClazzId)) {
            // 3.1 删除原班级学生的考勤记录
            attendanceMapper.deleteByCourseId(course.getId());
            log.info("课程{}班级变更，已删除原班级考勤记录", course.getId());

            // 3.2 为新班级所有学生生成初始考勤记录
            List<Integer> studentIds = studentMapper.getStudentIdsByClazzId(newClazzId);
            if (studentIds != null && !studentIds.isEmpty()) {
                List<Attendance> attendanceList = studentIds.stream().map(studentId -> {
                    Attendance attendance = new Attendance();
                    attendance.setCourseId(course.getId());
                    attendance.setStudentId(studentId);
                    return attendance;
                }).collect(Collectors.toList());
                attendanceMapper.insertBatch(attendanceList);
                log.info("课程{}班级变更，为新班级生成了{}条考勤记录", course.getId(), attendanceList.size());
            }
        }
    }

    @Override
    public void deleteById(Integer id) {
        dataScopeService.requireCourseVisible(id);
        courseMapper.deleteById(id);
    }

    @Override
    public List<String> getAllCourseNames() {
        return courseMapper.getAllCourseNames();
    }

    @Override
    public List<Map<String, Object>> getStudents(Integer courseId) {
        dataScopeService.requireCourseVisible(courseId);
        return courseMapper.getStudentsByCourseId(courseId);
    }

    @Override
    public List<Map<String, Object>> getChangeLogs(Integer courseId) {
        dataScopeService.requireCourseVisible(courseId);
        return courseMapper.getChangeLogsByCourseId(courseId);
    }
}
