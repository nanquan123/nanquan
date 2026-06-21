package com.itheima.controller;

import com.itheima.anno.RequirePermission;
import com.itheima.pojo.EmpQueryParam;
import com.itheima.pojo.EmpSalaryLog;
import com.itheima.pojo.PageResult;
import com.itheima.pojo.Result;
import com.itheima.service.EmpSalaryLogService;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@Slf4j
@RestController
@RequestMapping("/salary-log")
public class EmpSalaryLogController {

    @Autowired
    private EmpSalaryLogService empSalaryLogService;

    /**
     * 分页查询所有薪资变更日志
     */
    @GetMapping("/page")
    @RequirePermission("emp:salary:view")
    public Result page(EmpQueryParam empQueryParam) {
        log.info("薪资日志分页查询：{}", empQueryParam);
        PageResult<EmpSalaryLog> pageResult = empSalaryLogService.page(empQueryParam);
        return Result.success(pageResult);
    }

    /**
     * 查询指定员工的薪资变更历史
     */
    @GetMapping("/{empId}")
    @RequirePermission("emp:salary:view")
    public Result getByEmpId(@PathVariable Integer empId) {
        log.info("查询员工薪资变更历史，员工ID：{}", empId);
        List<EmpSalaryLog> list = empSalaryLogService.getByEmpId(empId);
        return Result.success(list);
    }
}
