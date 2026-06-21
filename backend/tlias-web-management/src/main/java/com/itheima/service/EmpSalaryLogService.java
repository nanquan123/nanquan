package com.itheima.service;

import com.itheima.pojo.EmpQueryParam;
import com.itheima.pojo.EmpSalaryLog;
import com.itheima.pojo.PageResult;

import java.util.List;

public interface EmpSalaryLogService {

    void save(EmpSalaryLog log);

    PageResult<EmpSalaryLog> page(EmpQueryParam param);

    List<EmpSalaryLog> getByEmpId(Integer empId);
}
