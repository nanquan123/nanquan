package com.itheima.pojo;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.time.LocalDateTime;

@Data
@NoArgsConstructor
@AllArgsConstructor
public class LeaveApproval {
    private Integer id;
    private Integer leaveId;       // 请假申请ID
    private Integer approverId;    // 审批人ID
    private String approverName;   // 审批人姓名
    private Integer action;        // 审批动作: 1通过, 2驳回
    private String comment;        // 审批意见
    private Integer step;          // 审批步骤: 1班主任审批, 2主管审批
    private LocalDateTime createTime;
}
