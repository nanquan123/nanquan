package com.itheima.controller;

import com.itheima.anno.Log;
import com.itheima.anno.RequirePermission;
import com.itheima.pojo.PageResult;
import com.itheima.pojo.Result;
import com.itheima.pojo.Student;
import com.itheima.service.StudentService;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.Map;


@Slf4j
@RestController
@RequestMapping("/students")
public class StudentController {

    @Autowired
    private StudentService studentService;

    /**
     * 添加学生
     */
    @Log
    @RequirePermission("student:create")
    @PostMapping
    public Result save(@RequestBody Student student){
        studentService.save(student);
        return Result.success();
    }

    /**
     * 条件分页查询
     */
    @GetMapping
    @RequirePermission("student:view")
    public Result page(String name ,
                       Integer degree,
                       Integer clazzId,
                       @RequestParam(defaultValue = "1") Integer page ,
                       @RequestParam(defaultValue = "10") Integer pageSize){
        PageResult pageResult = studentService.page(name,degree,clazzId,page,pageSize);
        return Result.success(pageResult);
    }

    /**
     * 根据ID查询学生信息
     */
    @GetMapping("/{id}")
    @RequirePermission("student:view")
    public Result getInfo(@PathVariable Integer id){
        Student student = studentService.getInfo(id);
        return Result.success(student);
    }

    /**
     * 修改学生信息
     */
    @Log
    @RequirePermission("student:update")
    @PutMapping
    public Result update(@RequestBody Student student){
        studentService.update(student);
        return Result.success();
    }

    /**
     * 删除学生信息
     */
    @Log
    @RequirePermission("student:delete")
    @DeleteMapping("/{ids}")
    public Result delete(@PathVariable List<Integer> ids){
        studentService.delete(ids);
        return Result.success();
    }

    /**
     * 违纪处理
     */
    @Log
    @PutMapping("/violation/{id}/{score}")
    @RequirePermission("student:violation:handle")
    public Result violationHandle(@PathVariable Integer id , @PathVariable Integer score, String reason, Integer courseId){
        studentService.violationHandle(id, score, reason, courseId);
        return Result.success();
    }

    /**
     * 查询学员违纪历史记录
     */
    @GetMapping("/{id}/violations")
    @RequirePermission("student:violation:view")
    public Result getViolationLogs(@PathVariable Integer id){
        List<Map<String, Object>> logs = studentService.getViolationLogs(id);
        return Result.success(logs);
    }

    @GetMapping("/{id}/violation-courses")
    @RequirePermission("student:violation:view")
    public Result getAvailableViolationCourses(@PathVariable Integer id){
        return Result.success(studentService.getAvailableViolationCourses(id));
    }

    /**
     * 公开接口：学生端搜索学员（无需登录）
     */
    @GetMapping("/public/search")
    public Result publicSearch(String name,
                               @RequestParam(defaultValue = "1") Integer page,
                               @RequestParam(defaultValue = "50") Integer pageSize) {
        log.info("公开接口-学生搜索：name={}", name);
        PageResult pageResult = studentService.page(name, null, null, page, pageSize);
        return Result.success(pageResult);
    }

}

