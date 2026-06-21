package com.itheima.service.impl;

import com.github.pagehelper.PageHelper;
import com.github.pagehelper.PageInfo;
import com.itheima.enums.ApprovalAction;
import com.itheima.enums.ErrorCode;
import com.itheima.enums.LeaveStatus;
import com.itheima.exception.BusinessException;
import com.itheima.mapper.AttendanceMapper;
import com.itheima.mapper.EmpMapper;
import com.itheima.mapper.LeaveApprovalMapper;
import com.itheima.mapper.LeaveRequestMapper;
import com.itheima.mapper.StudentMapper;
import com.itheima.mapper.TodoTaskMapper;
import com.itheima.pojo.Emp;
import com.itheima.pojo.LeaveApproval;
import com.itheima.pojo.LeaveRequest;
import com.itheima.pojo.PageResult;
import com.itheima.pojo.Student;
import com.itheima.pojo.TodoTask;
import com.itheima.service.LeaveRequestService;
import com.itheima.service.RbacService;
import com.itheima.service.SysConfigService;
import com.itheima.utils.CurrentHolder;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.util.StringUtils;

import java.time.temporal.ChronoUnit;
import java.util.List;

@Slf4j
@Service
public class LeaveRequestServiceImpl implements LeaveRequestService {

    @Autowired
    private LeaveRequestMapper leaveRequestMapper;
    @Autowired
    private LeaveApprovalMapper leaveApprovalMapper;
    @Autowired
    private TodoTaskMapper todoTaskMapper;
    @Autowired
    private StudentMapper studentMapper;
    @Autowired
    private AttendanceMapper attendanceMapper;
    @Autowired
    private EmpMapper empMapper;
    @Autowired
    private SysConfigService sysConfigService;
    @Autowired
    private RbacService rbacService;

    @Override
    @Transactional
    public void submit(LeaveRequest leaveRequest) {
        validateSubmit(leaveRequest);
        Student student = requireStudent(leaveRequest.getStudentId());

        Integer exists = leaveRequestMapper.countOverlappingActive(
                leaveRequest.getStudentId(), leaveRequest.getStartDate(), leaveRequest.getEndDate());
        if (exists != null && exists > 0) {
            throw new BusinessException(ErrorCode.CONFLICT, "该学生在所选日期内已有有效请假申请");
        }

        long days = ChronoUnit.DAYS.between(leaveRequest.getStartDate(), leaveRequest.getEndDate()) + 1;
        leaveRequest.setDays((int) days);

        Integer approverId = studentMapper.getClazzMasterId(student.getClazzId());
        if (approverId == null) {
            throw new BusinessException(ErrorCode.CONFLICT, "该班级未配置班主任，无法提交请假");
        }

        leaveRequest.setStatus(LeaveStatus.HEAD_TEACHER_PENDING.getCode());
        leaveRequest.setCurrentApproverId(approverId);
        leaveRequestMapper.insert(leaveRequest);

        createTodo(leaveRequest.getId(), approverId,
                "请假审批：" + student.getName() + "，共" + leaveRequest.getDays() + "天");
    }

    @Override
    public PageResult<LeaveRequest> page(String studentName, Integer status, Integer page, Integer pageSize) {
        PageHelper.startPage(page, pageSize);
        List<LeaveRequest> list = leaveRequestMapper.list(studentName, status);
        PageInfo<LeaveRequest> pageInfo = new PageInfo<>(list);
        return new PageResult<>(pageInfo.getTotal(), pageInfo.getList());
    }

    @Override
    public LeaveRequest getInfo(Integer id) {
        LeaveRequest leaveRequest = leaveRequestMapper.getById(id);
        if (leaveRequest == null) {
            throw new BusinessException(ErrorCode.NOT_FOUND, "请假申请不存在");
        }
        return leaveRequest;
    }

    @Override
    @Transactional
    public void approve(Integer leaveId, Integer approverId, String approverName, Integer action, String comment) {
        if (!ApprovalAction.isValid(action)) {
            throw new BusinessException(ErrorCode.BAD_REQUEST, "审批动作不正确");
        }
        LeaveRequest leaveRequest = requireLeaveRequest(leaveId);
        if (!LeaveStatus.isPending(leaveRequest.getStatus())) {
            throw new BusinessException(ErrorCode.CONFLICT, "该请假申请已处理，不能重复审批");
        }
        Integer actualApproverId = CurrentHolder.getCurrentId() != null ? CurrentHolder.getCurrentId() : approverId;
        if (actualApproverId == null || !actualApproverId.equals(leaveRequest.getCurrentApproverId())) {
            throw new BusinessException(ErrorCode.FORBIDDEN, "只有当前审批人可以处理该申请");
        }

        validateApproverRole(leaveRequest, actualApproverId);
        String actualApproverName = StringUtils.hasText(CurrentHolder.getCurrentNAME())
                ? CurrentHolder.getCurrentNAME() : approverName;
        saveApproval(leaveRequest, actualApproverId, actualApproverName, action, comment);

        if (ApprovalAction.REJECT.getCode() == action) {
            reject(leaveRequest, comment);
            return;
        }

        approveNext(leaveRequest, actualApproverId);
    }

    @Override
    public List<LeaveRequest> getByStudentId(Integer studentId) {
        return leaveRequestMapper.getByStudentId(studentId);
    }

    @Override
    public List<LeaveApproval> getApprovalHistory(Integer leaveId) {
        return leaveApprovalMapper.getByLeaveId(leaveId);
    }

    private void validateSubmit(LeaveRequest leaveRequest) {
        if (leaveRequest == null) {
            throw new BusinessException(ErrorCode.BAD_REQUEST, "请求内容不能为空");
        }
        if (leaveRequest.getStudentId() == null) {
            throw new BusinessException(ErrorCode.BAD_REQUEST, "学生ID不能为空");
        }
        if (!StringUtils.hasText(leaveRequest.getReason())) {
            throw new BusinessException(ErrorCode.BAD_REQUEST, "请假原因不能为空");
        }
        if (leaveRequest.getStartDate() == null || leaveRequest.getEndDate() == null) {
            throw new BusinessException(ErrorCode.BAD_REQUEST, "请假起止日期不能为空");
        }
        if (leaveRequest.getEndDate().isBefore(leaveRequest.getStartDate())) {
            throw new BusinessException(ErrorCode.BAD_REQUEST, "结束日期不能早于开始日期");
        }
    }

    private LeaveRequest requireLeaveRequest(Integer leaveId) {
        if (leaveId == null) {
            throw new BusinessException(ErrorCode.BAD_REQUEST, "请假申请ID不能为空");
        }
        LeaveRequest leaveRequest = leaveRequestMapper.getById(leaveId);
        if (leaveRequest == null) {
            throw new BusinessException(ErrorCode.NOT_FOUND, "请假申请不存在");
        }
        return leaveRequest;
    }

    private Student requireStudent(Integer studentId) {
        Student student = studentMapper.getById(studentId);
        if (student == null) {
            throw new BusinessException(ErrorCode.NOT_FOUND, "学生不存在");
        }
        return student;
    }

    private void validateApproverRole(LeaveRequest leaveRequest, Integer approverId) {
        if (LeaveStatus.HEAD_TEACHER_PENDING.getCode() == leaveRequest.getStatus()) {
            Student student = requireStudent(leaveRequest.getStudentId());
            Integer masterId = studentMapper.getClazzMasterId(student.getClazzId());
            if (!approverId.equals(masterId)) {
                throw new BusinessException(ErrorCode.FORBIDDEN, "审批人不是该学生所在班级的班主任");
            }
        } else if (LeaveStatus.MANAGER_PENDING.getCode() == leaveRequest.getStatus()) {
            Emp approver = empMapper.getById(approverId);
            if (approver == null || !rbacService.listPermissionCodesByEmpId(approverId).contains("leave:approve_manager")) {
                throw new BusinessException(ErrorCode.FORBIDDEN, "审批人没有请假审批权限");
            }
        }
    }

    private void saveApproval(LeaveRequest leaveRequest, Integer approverId, String approverName,
                              Integer action, String comment) {
        LeaveApproval approval = new LeaveApproval();
        approval.setLeaveId(leaveRequest.getId());
        approval.setApproverId(approverId);
        approval.setApproverName(StringUtils.hasText(approverName) ? approverName : "unknown");
        approval.setAction(action);
        approval.setComment(comment);
        approval.setStep(LeaveStatus.HEAD_TEACHER_PENDING.getCode() == leaveRequest.getStatus() ? 1 : 2);
        leaveApprovalMapper.insert(approval);
    }

    private void reject(LeaveRequest leaveRequest, String comment) {
        leaveRequest.setStatus(LeaveStatus.REJECTED.getCode());
        leaveRequest.setRejectReason(comment);
        leaveRequestMapper.updateStatus(leaveRequest);
        completeTodoTask(leaveRequest.getId());
    }

    private void approveNext(LeaveRequest leaveRequest, Integer approverId) {
        int shortLeaveMaxDays = sysConfigService.getInt("leave.short_leave_max_days", 3);
        if (leaveRequest.getDays() <= shortLeaveMaxDays ||
                LeaveStatus.MANAGER_PENDING.getCode() == leaveRequest.getStatus()) {
            leaveRequest.setStatus(LeaveStatus.APPROVED.getCode());
            leaveRequest.setCurrentApproverId(null);
            leaveRequestMapper.updateStatus(leaveRequest);
            completeTodoTask(leaveRequest.getId());
            updateAttendanceToLeave(leaveRequest);
            return;
        }

        Integer managerId = resolveManagerId(approverId);
        leaveRequest.setStatus(LeaveStatus.MANAGER_PENDING.getCode());
        leaveRequest.setCurrentApproverId(managerId);
        leaveRequestMapper.updateStatus(leaveRequest);
        completeTodoTask(leaveRequest.getId());
        createTodo(leaveRequest.getId(), managerId,
                "主管复审：请假" + leaveRequest.getDays() + "天");
    }

    private Integer resolveManagerId(Integer headTeacherId) {
        Emp headTeacher = empMapper.getById(headTeacherId);
        Integer managerId = null;
        if (headTeacher != null && headTeacher.getDeptId() != null) {
            managerId = empMapper.getStudentManagerByDeptId(headTeacher.getDeptId());
        }
        if (managerId == null) {
            managerId = empMapper.getAnyStudentManager();
        }
        if (managerId == null) {
            throw new BusinessException(ErrorCode.CONFLICT, "未配置可审批的主管");
        }
        return managerId;
    }

    private void createTodo(Integer leaveId, Integer assigneeId, String title) {
        TodoTask existing = todoTaskMapper.getByBiz("LEAVE_APPROVAL", leaveId);
        if (existing != null) {
            throw new BusinessException(ErrorCode.CONFLICT, "该请假申请已有待处理任务，请勿重复提交");
        }
        TodoTask task = new TodoTask();
        task.setBizType("LEAVE_APPROVAL");
        task.setBizId(leaveId);
        task.setTitle(title);
        task.setAssigneeId(assigneeId);
        task.setStatus(0);
        todoTaskMapper.insert(task);
    }

    private void completeTodoTask(Integer leaveId) {
        TodoTask task = todoTaskMapper.getByBiz("LEAVE_APPROVAL", leaveId);
        if (task != null) {
            todoTaskMapper.complete(task.getId());
        }
    }

    private void updateAttendanceToLeave(LeaveRequest leaveRequest) {
        attendanceMapper.updateToLeave(
                leaveRequest.getStudentId(),
                leaveRequest.getStartDate().toString(),
                leaveRequest.getEndDate().toString()
        );
    }
}
