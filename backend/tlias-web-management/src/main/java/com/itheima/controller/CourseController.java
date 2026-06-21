package com.itheima.controller;

import com.itheima.anno.Log;
import com.itheima.anno.RequirePermission;
import com.itheima.pojo.Course;
import com.itheima.pojo.PageResult;
import com.itheima.pojo.Result;
import com.itheima.service.CourseService;
import jakarta.validation.constraints.Min;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.format.annotation.DateTimeFormat;
import org.springframework.validation.annotation.Validated;
import org.springframework.web.bind.annotation.*;

import java.time.LocalDate;
import java.util.List;
import java.util.Map;

@Slf4j
@Validated
@RestController
@RequestMapping("/courses")
public class CourseController {

    @Autowired
    private CourseService courseService;

    /**
     * 新增课程
     */
    @Log
    @RequirePermission("course:create")
    @PostMapping
    public Result save(@RequestBody Course course) {
        log.info("新增课程：{}", course);
        courseService.save(course);
        return Result.success();
    }

    /**
     * 条件分页查询课程列表
     */
    @GetMapping
    @RequirePermission("course:view")
    public Result page(@RequestParam(required = false) String name,
                       @RequestParam(required = false) Integer clazzId,
                       @RequestParam(required = false) @DateTimeFormat(pattern = "yyyy-MM-dd") LocalDate begin,
                       @RequestParam(required = false) @DateTimeFormat(pattern = "yyyy-MM-dd") LocalDate end,
                       @Min(1) @RequestParam(defaultValue = "1") Integer page,
                       @Min(1) @RequestParam(defaultValue = "10") Integer pageSize) {
        log.info("课程分页查询：name={}, clazzId={}, begin={}, end={}, page={}, pageSize={}",
                name, clazzId, begin, end, page, pageSize);
        PageResult<Course> pageResult = courseService.page(name, clazzId, begin, end, page, pageSize);
        return Result.success(pageResult);
    }

    /**
     * 根据ID查询课程
     */
    @GetMapping("/{id}")
    @RequirePermission("course:view")
    public Result getInfo(@PathVariable Integer id) {
        log.info("查询课程详情：{}", id);
        Course course = courseService.getInfo(id);
        return Result.success(course);
    }

    /**
     * 修改课程
     */
    @Log
    @RequirePermission("course:update")
    @PutMapping
    public Result update(@RequestBody Course course) {
        log.info("修改课程：{}", course);
        courseService.update(course);
        return Result.success();
    }

    /**
     * 删除课程
     */
    @Log
    @RequirePermission("course:delete")
    @DeleteMapping("/{id}")
    public Result delete(@PathVariable Integer id) {
        log.info("删除课程：{}", id);
        courseService.deleteById(id);
        return Result.success();
    }

    /**
     * 查询所有课程名称列表（去重，供下拉框使用）
     */
    @GetMapping("/names")
    @RequirePermission("course:view")
    public Result getAllCourseNames() {
        log.info("查询所有课程名称列表");
        List<String> names = courseService.getAllCourseNames();
        return Result.success(names);
    }
    @GetMapping("/{id}/students")
    @RequirePermission("course:view")
    public Result getStudents(@PathVariable Integer id) {
        List<Map<String, Object>> students = courseService.getStudents(id);
        return Result.success(students);
    }

    @GetMapping("/{id}/logs")
    @RequirePermission("course:view")
    public Result getChangeLogs(@PathVariable Integer id) {
        List<Map<String, Object>> logs = courseService.getChangeLogs(id);
        return Result.success(logs);
    }
}
