package com.itheima.service.impl;

import com.github.pagehelper.Page;
import com.github.pagehelper.PageHelper;
import com.itheima.mapper.EmpSalaryLogMapper;
import com.itheima.pojo.EmpQueryParam;
import com.itheima.pojo.EmpSalaryLog;
import com.itheima.pojo.PageResult;
import com.itheima.service.EmpSalaryLogService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class EmpSalaryLogServiceImpl implements EmpSalaryLogService {

    @Autowired
    private EmpSalaryLogMapper empSalaryLogMapper;

    @Override
    public void save(EmpSalaryLog log) {
        empSalaryLogMapper.insert(log);
    }

    @Override
    public PageResult<EmpSalaryLog> page(EmpQueryParam param) {
        PageHelper.startPage(param.getPage(), param.getPageSize());
        Page<EmpSalaryLog> p = empSalaryLogMapper.list(param);
        return new PageResult<>(p.getTotal(), p);
    }

    @Override
    public List<EmpSalaryLog> getByEmpId(Integer empId) {
        return empSalaryLogMapper.listByEmpId(empId);
    }
}
