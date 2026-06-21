package com.itheima.controller;

import com.itheima.anno.Log;
import com.itheima.anno.RequirePermission;
import com.itheima.pojo.LeaveApproval;
import com.itheima.pojo.LeaveRequest;
import com.itheima.pojo.PageResult;
import com.itheima.pojo.Result;
import com.itheima.service.LeaveRequestService;
import jakarta.validation.Valid;
import jakarta.validation.constraints.Min;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.validation.annotation.Validated;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.Map;

@Slf4j
@Validated
@RestController
@RequestMapping("/leave-requests")
public class LeaveRequestController {

    @Autowired
    private LeaveRequestService leaveRequestService;

    /**
     * 学员提交请假申请
     */
    @Log
    @RequirePermission("leave:submit")
    @PostMapping
    public Result submit(@Valid @RequestBody LeaveRequest leaveRequest) {
        log.info("提交请假申请：{}", leaveRequest);
        leaveRequestService.submit(leaveRequest);
        return Result.success();
    }

    /**
     * 分页查询请假列表
     */
    @GetMapping
    @RequirePermission("leave:view")
    public Result page(@RequestParam(required = false) String studentName,
                       @RequestParam(required = false) Integer status,
                       @Min(1) @RequestParam(defaultValue = "1") Integer page,
                       @Min(1) @RequestParam(defaultValue = "10") Integer pageSize) {
        log.info("请假列表查询：studentName={}, status={}", studentName, status);
        PageResult<LeaveRequest> pageResult = leaveRequestService.page(studentName, status, page, pageSize);
        return Result.success(pageResult);
    }

    /**
     * 查询请假详情
     */
    @GetMapping("/{id}")
    @RequirePermission("leave:view")
    public Result getInfo(@PathVariable Integer id) {
        log.info("查询请假详情：{}", id);
        LeaveRequest leaveRequest = leaveRequestService.getInfo(id);
        return Result.success(leaveRequest);
    }

    /**
     * 审批请假
     */
    @Log
    @RequirePermission({"leave:approve_head", "leave:approve_manager"})
    @PutMapping("/approve")
    public Result approve(@RequestBody Map<String, Object> params) {
        Integer leaveId = toInteger(params.get("leaveId"));
        Integer approverId = toInteger(params.get("approverId"));
        String approverName = (String) params.get("approverName");
        Integer action = toInteger(params.get("action"));
        String comment = (String) params.get("comment");
        log.info("审批请假：leaveId={}, approverId={}, action={}", leaveId, approverId, action);
        leaveRequestService.approve(leaveId, approverId, approverName, action, comment);
        return Result.success();
    }

    private Integer toInteger(Object value) {
        if (value == null) {
            return null;
        }
        if (value instanceof Number number) {
            return number.intValue();
        }
        return Integer.valueOf(value.toString());
    }

    /**
     * 查询某学员的请假记录
     */
    @GetMapping("/student/{studentId}")
    @RequirePermission({"leave:view", "student:view"})
    public Result getByStudentId(@PathVariable Integer studentId) {
        log.info("查询学员请假记录：{}", studentId);
        List<LeaveRequest> list = leaveRequestService.getByStudentId(studentId);
        return Result.success(list);
    }

    /**
     * 查询审批历史
     */
    @GetMapping("/{id}/approvals")
    @RequirePermission("leave:view")
    public Result getApprovalHistory(@PathVariable Integer id) {
        log.info("查询审批历史，请假ID：{}", id);
        List<LeaveApproval> list = leaveRequestService.getApprovalHistory(id);
        return Result.success(list);
    }
}
