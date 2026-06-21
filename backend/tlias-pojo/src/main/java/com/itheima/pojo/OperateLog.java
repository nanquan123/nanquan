package com.itheima.pojo;

import lombok.Data;

import java.time.LocalDateTime;

@Data
public class OperateLog {
    private Integer id; //ID
    private Integer operateEmpId; //操作人ID
    private String operateEmpName;//操作人姓名
    private LocalDateTime operateTime; //操作时间
    private String className; //操作类名
    private String methodName; //操作方法名
    private String methodParams; //操作方法参数
    private String returnValue; //操作方法返回值
    private Long costTime; //操作耗时
    private String operation; //操作类型：新增、删除、修改
    private String category; //操作对象类别：班级、学生、员工、部门
    private String objectName; //对象名称
    private String changeContent;
}
