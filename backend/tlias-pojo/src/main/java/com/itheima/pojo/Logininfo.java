package com.itheima.pojo;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.util.List;

@Data
@NoArgsConstructor
@AllArgsConstructor
public class Logininfo {
    private Integer id;
    private String username;
    private String name;
    private Integer job;
    private List<String> roles;
    private List<String> permissions;
    private String token;
}
