package com.itheima.pojo;

import lombok.Data;

@Data
public class Role {
    private Integer id;
    private String roleCode;
    private String roleName;
    private String description;
    private Integer status;
}
