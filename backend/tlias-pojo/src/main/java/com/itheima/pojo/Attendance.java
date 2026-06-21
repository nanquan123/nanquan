package com.itheima.pojo;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.time.LocalDateTime;

@Data
@NoArgsConstructor
@AllArgsConstructor
public class Attendance {
    private Integer id;
    private Integer courseId;    // 课程ID
    private Integer studentId;   // 学员ID
    private Integer signType;    // 签到方式: 1班主任代签, 2扫码签到, 3签到码签到
    private Integer status;      // 考勤状态: 0未签到, 1正常, 2迟到, 3早退, 4缺勤, 5请假(已审批)
    private LocalDateTime signTime; // 签到时间
    private LocalDateTime createTime;
    private LocalDateTime updateTime;

    // 关联字段（非数据库字段）
    private String studentName;  // 学员姓名
    private String courseName;   // 课程名称
}
