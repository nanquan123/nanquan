package com.itheima.dict;

import lombok.Data;

@Data
public class DictType {
    private Long id;
    private String dictCode;
    private String dictName;
    private Integer status;
}