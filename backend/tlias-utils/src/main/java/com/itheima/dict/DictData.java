package com.itheima.dict;

import lombok.Data;

import java.time.LocalDateTime;

@Data
public class DictData {
    private Long id;
    private String dictCode;  // 字典编码：violation_reason
    private String label;     // 显示名：迟到/早退 1 次
    private String value;     // 值：1
    private Integer score;    // 分值
    private Integer sort;
    private Integer status;
    private LocalDateTime createTime;
    private LocalDateTime updateTime;
}
