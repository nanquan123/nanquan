package com.itheima.pojo;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.time.LocalDate;
import java.time.LocalDateTime;
import java.time.LocalTime;

@Data
@NoArgsConstructor
@AllArgsConstructor
public class Course {
    private Integer id;
    private String name;          // 课程名称
    private Integer clazzId;      // 授课班级ID
    private Integer teacherId;    // 授课教师ID
    private LocalDate courseDate; // 上课日期
    private LocalTime startTime;  // 上课时间
    private LocalTime endTime;    // 下课时间
    private String room;          // 教室
    private Integer status;       // 课程状态: 0未开始, 1进行中, 2已结束, 3已取消
    private Integer signType;     // 当前签到方式: 1班主任代签, 2扫码签到, 3签到码签到
    private String signCode;      // 当前签到码（签到码模式）
    private LocalDateTime signStartTime; // 签到开始时间
    private LocalDateTime createTime;
    private LocalDateTime updateTime;

    // 关联字段（非数据库字段）
    private String clazzName;     // 班级名称
    private String teacherName;   // 教师姓名
}
