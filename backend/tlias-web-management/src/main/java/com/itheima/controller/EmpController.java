package com.itheima.controller;

import com.itheima.anno.Log;
import com.itheima.anno.RequirePermission;
import com.itheima.pojo.Emp;
import com.itheima.pojo.EmpQueryParam;
import com.itheima.pojo.PageResult;
import com.itheima.pojo.Result;
import com.itheima.service.EmpService;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RequestMapping("/emps")
@Slf4j
@RestController
public class EmpController {
    @Autowired
    private EmpService empService;
    @GetMapping
    @RequirePermission("emp:view")
    public Result page(EmpQueryParam empQueryParam){
        log.info("分页查询");
        return Result.success(empService.page(empQueryParam));
    }
    @Log
    @RequirePermission("emp:create")
    @PostMapping
    public Result save(@RequestBody Emp emp){
        log.info("保存员工信息：{}",emp);
        empService.save(emp);
        return Result.success();
    }
    @Log
    @RequirePermission("emp:delete")
    @DeleteMapping
    public Result delete(@RequestParam List<Integer> ids){
        empService.delete(ids);
        return Result.success();
    }
    /**
     * 修改员工——查询回显
     */
    @GetMapping("/{id}")
    @RequirePermission("emp:view")
    public Result getInfo(@PathVariable Integer id){
        //根据ID查询员工信息
        Emp emp=empService.getInfo(id);
        return Result.success(emp);
    }
    @Log
    @RequirePermission("emp:update")
    @PutMapping
    public Result update(@RequestBody Emp emp){
        log.info("更新员工信息：{}",emp);
        empService.update(emp);
        return Result.success();
    }

    /**
     * 查询所有班主任列表（供班级管理下拉选择）
     */
    @GetMapping("/teachers")
    @RequirePermission({"emp:view", "clazz:create", "clazz:update", "course:create", "course:update"})
    public Result listTeachers() {
        List<Emp> list = empService.listTeachers();
        return Result.success(list);
    }

    @GetMapping("/course-teachers")
    @RequirePermission({"emp:view", "course:create", "course:update"})
    public Result listCourseTeachers() {
        List<Emp> list = empService.listCourseTeachers();
        return Result.success(list);
    }
}
