package com.itheima.pojo;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.time.LocalDateTime;

@Data
@NoArgsConstructor
@AllArgsConstructor
public class TodoTask {
    private Integer id;
    private String bizType;       // 业务类型: LEAVE_APPROVAL
    private Integer bizId;        // 业务ID
    private String title;         // 任务标题
    private Integer assigneeId;   // 负责人ID
    private Integer status;       // 状态: 0待处理, 1已完成
    private LocalDateTime createTime;
    private LocalDateTime updateTime;
}
