package com.itheima.service;

import com.itheima.pojo.Course;
import com.itheima.pojo.PageResult;

import java.time.LocalDate;
import java.util.List;
import java.util.Map;

public interface CourseService {

    /**
     * 新增课程
     */
    void save(Course course);

    /**
     * 条件分页查询
     */
    PageResult<Course> page(String name, Integer clazzId, LocalDate begin, LocalDate end,
                            Integer page, Integer pageSize);

    /**
     * 根据ID查询
     */
    Course getInfo(Integer id);

    /**
     * 修改课程
     */
    void update(Course course);

    /**
     * 删除课程
     */
    void deleteById(Integer id);

    /**
     * 查询所有课程名称列表（去重）
     */
    List<String> getAllCourseNames();

    List<Map<String, Object>> getStudents(Integer courseId);

    List<Map<String, Object>> getChangeLogs(Integer courseId);
}
