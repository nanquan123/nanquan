package com.itheima.pojo;

import lombok.Data;

@Data
public class Permission {
    private Integer id;
    private String permissionCode;
    private String permissionName;
    private String module;
    private String description;
    private Integer status;
}
