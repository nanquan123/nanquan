package com.itheima.service;

import com.itheima.pojo.LeaveApproval;
import com.itheima.pojo.LeaveRequest;
import com.itheima.pojo.PageResult;

import java.util.List;

public interface LeaveRequestService {

    /**
     * 学员提交请假申请
     */
    void submit(LeaveRequest leaveRequest);

    /**
     * 分页查询请假列表
     */
    PageResult<LeaveRequest> page(String studentName, Integer status,
                                  Integer page, Integer pageSize);

    /**
     * 查询请假详情（含审批记录）
     */
    LeaveRequest getInfo(Integer id);

    /**
     * 审批请假（通过/驳回）
     */
    void approve(Integer leaveId, Integer approverId, String approverName,
                 Integer action, String comment);

    /**
     * 查询某学员的请假记录
     */
    List<LeaveRequest> getByStudentId(Integer studentId);

    /**
     * 查询某请假申请的审批记录
     */
    List<LeaveApproval> getApprovalHistory(Integer leaveId);
}
