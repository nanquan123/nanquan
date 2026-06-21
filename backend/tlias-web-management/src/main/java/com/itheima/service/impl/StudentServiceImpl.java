package com.itheima.service.impl;

import com.github.pagehelper.Page;
import com.github.pagehelper.PageHelper;
import com.itheima.mapper.StudentMapper;
import com.itheima.pojo.ClazzCountOption;
import com.itheima.pojo.PageResult;
import com.itheima.pojo.Student;
import com.itheima.service.StudentService;
import com.itheima.service.DataScopeService;
import com.itheima.utils.CurrentHolder;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.util.CollectionUtils;

import java.time.LocalDateTime;
import java.util.List;
import java.util.Map;


@Slf4j
@Service
public class StudentServiceImpl implements StudentService {

    @Autowired
    private StudentMapper studentMapper;
    @Autowired
    private DataScopeService dataScopeService;

    @Override
    public void save(Student student) {
        student.setCreateTime(LocalDateTime.now());
        student.setUpdateTime(LocalDateTime.now());
        studentMapper.insert(student);
    }


    @Override
    public PageResult page(String name, Integer degree, Integer clazzId, Integer page, Integer pageSize) {
        boolean restrictScope = !dataScopeService.canViewAllStudents();
        List<Integer> scopeClazzIds = dataScopeService.visibleClazzIdsForStudents();

        PageHelper.startPage(page, pageSize);
        List<Student> studentList = studentMapper.list(name, degree, clazzId, restrictScope, scopeClazzIds);
        Page<Student> p = (Page<Student>) studentList;

        return new PageResult(p.getTotal(), p.getResult());
    }


    @Override
    public Student getInfo(Integer id) {
        dataScopeService.requireStudentVisible(id);
        return studentMapper.getById(id);
    }


    @Override
    public void update(Student student) {
        student.setUpdateTime(LocalDateTime.now());
        dataScopeService.requireStudentVisible(student.getId());
        studentMapper.update(student);
    }


    @Override
    public void delete(List<Integer> ids) {
        if (ids != null) {
            ids.forEach(dataScopeService::requireStudentVisible);
        }
        studentMapper.delete(ids);
    }


    @Override
    public void violationHandle(Integer id, Integer score, String reason, Integer courseId) {
        dataScopeService.requireStudentVisible(id);
        if (courseId != null) {
            dataScopeService.requireCourseVisible(courseId);
        }
        // 更新学生违纪次数和扣分
        studentMapper.updateViolation(id, score);
        // 查询学生姓名
        Student student = studentMapper.getById(id);
        // 获取当前操作人
        String operator = CurrentHolder.getCurrentNAME();
        // 插入违纪记录
        studentMapper.insertViolationLog(id, student.getName(), reason, score, operator, courseId);
    }

    @Override
    public List<Map<String, Object>> getViolationLogs(Integer studentId) {
        dataScopeService.requireStudentVisible(studentId);
        return studentMapper.getViolationLogs(studentId);
    }

    @Override
    public List<Map<String, Object>> getAvailableViolationCourses(Integer studentId) {
        dataScopeService.requireStudentVisible(studentId);
        return studentMapper.getAvailableViolationCourses(studentId);
    }



    @Override
    public List<Map> getStudentDegreeData() {
        return studentMapper.countStudentDegreeData();
    }

    @Override
    public ClazzCountOption getStudentCountData() {
        List<Map<String, Object>> countList = studentMapper.getStudentCount();
        if(!CollectionUtils.isEmpty(countList)){
            List<Object> clazzList = countList.stream().map(map -> {
                return map.get("cname");
            }).toList();

            List<Object> dataList = countList.stream().map(map -> {
                return map.get("scount");
            }).toList();

            return new ClazzCountOption(clazzList, dataList);
        }
        return null;
    }

}
