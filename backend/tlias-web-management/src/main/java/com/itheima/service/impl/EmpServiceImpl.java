package com.itheima.service.impl;

import com.github.pagehelper.Page;
import com.github.pagehelper.PageHelper;
import com.itheima.enums.ErrorCode;
import com.itheima.exception.BusinessException;
import com.itheima.mapper.EmpExperMapper;
import com.itheima.mapper.EmpMapper;
import com.itheima.mapper.EmpSalaryLogMapper;
import com.itheima.mapper.RbacMapper;
import com.itheima.pojo.Emp;
import com.itheima.pojo.EmpExpr;
import com.itheima.pojo.EmpLog;
import com.itheima.pojo.EmpQueryParam;
import com.itheima.pojo.EmpSalaryLog;
import com.itheima.pojo.Logininfo;
import com.itheima.pojo.PageResult;
import com.itheima.service.EmpLogService;
import com.itheima.service.EmpService;
import com.itheima.service.RbacService;
import com.itheima.utils.CurrentHolder;
import com.itheima.utils.JwtUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.util.StringUtils;

import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

@Service
public class EmpServiceImpl implements EmpService {
    @Autowired
    private EmpMapper empMapper;
    @Autowired
    private EmpExperMapper empExperMapper;
    @Autowired
    private EmpLogService empLogService;
    @Autowired
    private EmpSalaryLogMapper empSalaryLogMapper;
    @Autowired
    private PasswordEncoder passwordEncoder;
    @Autowired
    private RbacService rbacService;
    @Autowired
    private RbacMapper rbacMapper;

    @Override
    public PageResult page(EmpQueryParam empQueryParam) {
        PageHelper.startPage(empQueryParam.getPage(), empQueryParam.getPageSize());
        Page<Emp> page = empMapper.list(empQueryParam);
        return new PageResult(page.getTotal(), page);
    }

    @Override
    @Transactional(rollbackFor = Exception.class)
    public void delete(List<Integer> ids) {
        validateEmpCanBeDeleted(ids);
        empMapper.deleteRolesByEmpIds(ids);
        empExperMapper.deleteByEmpIds(ids);
        empSalaryLogMapper.deleteByEmpIds(ids);
        empMapper.deleteEmp(ids);
    }

    @Override
    @Transactional(rollbackFor = Exception.class)
    public void save(Emp emp) {
        try {
            emp.setCreateTime(LocalDateTime.now());
            emp.setUpdateTime(LocalDateTime.now());
            String rawPassword = StringUtils.hasText(emp.getPassword()) ? emp.getPassword() : "123456";
            emp.setPassword(passwordEncoder.encode(rawPassword));
            empMapper.insert(emp);
            syncEmpRoles(emp);

            List<EmpExpr> exprList = emp.getExprList();
            if (exprList != null && !exprList.isEmpty()) {
                for (EmpExpr empExpr : exprList) {
                    empExpr.setEmpId(emp.getId());
                }
                empExperMapper.insertBatch(exprList);
            }

            if (emp.getSalary() != null) {
                EmpSalaryLog salaryLog = new EmpSalaryLog();
                salaryLog.setEmpId(emp.getId());
                salaryLog.setOldSalary(null);
                salaryLog.setNewSalary(emp.getSalary());
                salaryLog.setChangeTime(LocalDateTime.now());
                salaryLog.setOperatorId(CurrentHolder.getCurrentId());
                salaryLog.setOperatorName(CurrentHolder.getCurrentNAME());
                empSalaryLogMapper.insert(salaryLog);
            }
        } finally {
            empLogService.insertLog(new EmpLog(emp.getId(), LocalDateTime.now(), "新增员工信息" + emp));
        }
    }

    @Override
    public Emp getInfo(Integer id) {
        Emp emp = empMapper.getById(id);
        if (emp != null) {
            List<com.itheima.pojo.Role> roles = rbacService.listRolesByEmpId(id);
            emp.setRoleIds(roles.stream().map(com.itheima.pojo.Role::getId).toList());
        }
        return emp;
    }

    @Override
    @Transactional(rollbackFor = Exception.class)
    public void update(Emp emp) {
        Emp oldEmp = empMapper.getById(emp.getId());
        emp.setUpdateTime(LocalDateTime.now());
        if (StringUtils.hasText(emp.getPassword()) && !isBcrypt(emp.getPassword())) {
            emp.setPassword(passwordEncoder.encode(emp.getPassword()));
        }
        empMapper.updataById(emp);
        syncEmpRoles(emp);

        empExperMapper.deleteByEmpIds(Arrays.asList(emp.getId()));
        List<EmpExpr> exprList = emp.getExprList();
        if (exprList != null && !exprList.isEmpty()) {
            for (EmpExpr expr : exprList) {
                expr.setEmpId(emp.getId());
            }
            empExperMapper.insertBatch(exprList);
        }

        if (oldEmp != null && emp.getSalary() != null && !emp.getSalary().equals(oldEmp.getSalary())) {
            EmpSalaryLog salaryLog = new EmpSalaryLog();
            salaryLog.setEmpId(emp.getId());
            salaryLog.setOldSalary(oldEmp.getSalary());
            salaryLog.setNewSalary(emp.getSalary());
            salaryLog.setChangeTime(LocalDateTime.now());
            salaryLog.setOperatorId(CurrentHolder.getCurrentId());
            salaryLog.setOperatorName(CurrentHolder.getCurrentNAME());
            empSalaryLogMapper.insert(salaryLog);
        }
    }

    @Override
    public List<Emp> listTeachers() {
        return empMapper.listTeachers();
    }

    @Override
    public List<Emp> listCourseTeachers() {
        return empMapper.listCourseTeachers();
    }

    @Override
    public Logininfo login(Emp emp) {
        Emp dbEmp = empMapper.getByUsername(emp.getUsername());
        if (dbEmp == null || !matchesPassword(emp.getPassword(), dbEmp)) {
            return null;
        }

        Logininfo info = new Logininfo();
        info.setId(dbEmp.getId());
        info.setUsername(dbEmp.getUsername());
        info.setName(dbEmp.getName());
        info.setJob(dbEmp.getJob());
        List<String> roles = rbacService.listRoleCodesByEmpId(dbEmp.getId());
        List<String> permissions = rbacService.listPermissionCodesByEmpId(dbEmp.getId());
        info.setRoles(roles);
        info.setPermissions(permissions);

        if (!isBcrypt(dbEmp.getPassword())) {
            empMapper.updatePassword(dbEmp.getId(), passwordEncoder.encode(emp.getPassword()));
        }

        Map<String, Object> dataMap = new HashMap<>();
        dataMap.put("id", info.getId());
        dataMap.put("username", info.getUsername());
        dataMap.put("name", info.getName());
        dataMap.put("job", info.getJob());
        dataMap.put("roles", roles);
        dataMap.put("permissions", permissions);
        info.setToken(JwtUtils.generateJwt(dataMap));
        return info;
    }

    private void syncEmpRoles(Emp emp) {
        if (emp == null || emp.getId() == null) {
            return;
        }
        List<Integer> roleIds = emp.getRoleIds();
        if ((roleIds == null || roleIds.isEmpty()) && emp.getJob() != null) {
            Integer roleId = rbacRoleIdByJob(emp.getJob());
            if (roleId != null) {
                roleIds = new ArrayList<>();
                roleIds.add(roleId);
            }
        }
        if (roleIds != null) {
            validateRoleChange(emp.getId(), roleIds);
            rbacService.assignRoles(emp.getId(), roleIds);
        }
    }

    private Integer rbacRoleIdByJob(Integer job) {
        if (job == null) {
            return null;
        }
        String roleCode = switch (job) {
            case 1 -> "HEAD_TEACHER";
            case 2 -> "TEACHER";
            case 3 -> "STUDENT_MANAGER";
            case 4 -> "TEACHING_MANAGER";
            case 5 -> "CONSULTANT";
            case 6 -> "SUPER_ADMIN";
            default -> null;
        };
        return roleCode == null ? null : rbacMapper.getRoleIdByCode(roleCode);
    }

    private void validateEmpCanBeDeleted(List<Integer> ids) {
        if (ids == null || ids.isEmpty()) {
            return;
        }
        if (positive(empMapper.countClazzByMasterIds(ids))) {
            throw new BusinessException(ErrorCode.CONFLICT, "员工仍是班级班主任，请先调整班级班主任后再删除");
        }
        if (positive(empMapper.countCourseByTeacherIds(ids))) {
            throw new BusinessException(ErrorCode.CONFLICT, "员工仍是课程授课教师，请先调整课程教师后再删除");
        }
        if (positive(empMapper.countPendingLeaveByApproverIds(ids))) {
            throw new BusinessException(ErrorCode.CONFLICT, "员工仍有待审批请假任务，请先处理或转交后再删除");
        }
    }

    private void validateRoleChange(Integer empId, List<Integer> newRoleIds) {
        if (empId == null || newRoleIds == null) {
            return;
        }
        List<String> oldRoleCodes = rbacService.listRoleCodesByEmpId(empId);
        List<String> newRoleCodes = newRoleIds.isEmpty() ? List.of() : rbacMapper.listRoleCodesByIds(newRoleIds);
        if (oldRoleCodes.contains("HEAD_TEACHER") && !newRoleCodes.contains("HEAD_TEACHER")
                && positive(empMapper.countClazzByMasterIds(List.of(empId)))) {
            throw new BusinessException(ErrorCode.CONFLICT, "该员工仍是班级班主任，不能移除班主任角色");
        }
        if ((oldRoleCodes.contains("TEACHER") || oldRoleCodes.contains("HEAD_TEACHER"))
                && !newRoleCodes.contains("TEACHER") && !newRoleCodes.contains("HEAD_TEACHER")
                && positive(empMapper.countCourseByTeacherIds(List.of(empId)))) {
            throw new BusinessException(ErrorCode.CONFLICT, "该员工仍是课程授课教师，不能移除授课相关角色");
        }
        if (oldRoleCodes.contains("STUDENT_MANAGER") && !newRoleCodes.contains("STUDENT_MANAGER")
                && positive(empMapper.countPendingLeaveByApproverIds(List.of(empId)))) {
            throw new BusinessException(ErrorCode.CONFLICT, "该员工仍有待审批请假任务，不能移除学工主管角色");
        }
    }

    private boolean positive(Integer value) {
        return value != null && value > 0;
    }

    private boolean matchesPassword(String rawPassword, Emp dbEmp) {
        if (!StringUtils.hasText(rawPassword) || !StringUtils.hasText(dbEmp.getPassword())) {
            return false;
        }
        if (isBcrypt(dbEmp.getPassword())) {
            return passwordEncoder.matches(rawPassword, dbEmp.getPassword());
        }
        return rawPassword.equals(dbEmp.getPassword());
    }

    private boolean isBcrypt(String password) {
        return StringUtils.hasText(password)
                && (password.startsWith("$2a$") || password.startsWith("$2b$") || password.startsWith("$2y$"));
    }
}
