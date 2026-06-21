package com.itheima.pojo;

import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.time.LocalDate;
import java.time.LocalDateTime;

@Data
@NoArgsConstructor
@AllArgsConstructor
public class LeaveRequest {
    private Integer id;
    @NotNull(message = "不能为空")
    private Integer studentId;
    @NotBlank(message = "不能为空")
    private String reason;
    @NotNull(message = "不能为空")
    private LocalDate startDate;
    @NotNull(message = "不能为空")
    private LocalDate endDate;
    private Integer days;
    private Integer status;
    private Integer currentApproverId;
    private String rejectReason;
    private LocalDateTime createTime;
    private LocalDateTime updateTime;

    private String studentName;
    private String clazzName;
    private String currentApproverName;
}
