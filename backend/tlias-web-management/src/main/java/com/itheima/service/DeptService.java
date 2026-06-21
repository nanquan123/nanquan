package com.itheima.service;

import com.itheima.pojo.Dept;

import java.util.List;

public interface DeptService {
    List<Dept> findAll();

    void add(Dept dept);

    void deleteById(Integer id);

    void update(Dept dept);

    Dept getById(Integer id);
}
