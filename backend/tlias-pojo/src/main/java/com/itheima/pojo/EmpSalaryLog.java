package com.itheima.pojo;

import lombok.Data;

import java.time.LocalDateTime;

/**
 * 员工薪资变更日志
 */
@Data
public class EmpSalaryLog {
    private Integer id; //ID
    private Integer empId; //员工ID
    private Integer oldSalary; //变更前薪资
    private Integer newSalary; //变更后薪资
    private LocalDateTime changeTime; //变更时间
    private Integer operatorId; //操作人ID
    private String operatorName; //操作人姓名
    private String empName; //员工姓名（非数据库字段，用于展示）
}
