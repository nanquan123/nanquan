package com.itheima.service;

import com.itheima.pojo.Emp;
import com.itheima.pojo.EmpQueryParam;
import com.itheima.pojo.Logininfo;
import com.itheima.pojo.PageResult;

import java.util.List;

public interface EmpService {
    PageResult page(EmpQueryParam empQueryParam);

    void save(Emp emp);

    void delete(List<Integer> ids);

    Emp getInfo(Integer id);

    void update(Emp emp);

    Logininfo login(Emp emp);

    List<Emp> listTeachers();

    List<Emp> listCourseTeachers();
}
