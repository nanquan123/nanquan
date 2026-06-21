package com.itheima.service.impl;

import com.itheima.enums.ErrorCode;
import com.itheima.exception.BusinessException;
import com.itheima.mapper.ClazzMapper;
import com.itheima.mapper.CourseMapper;
import com.itheima.mapper.StudentMapper;
import com.itheima.pojo.Course;
import com.itheima.pojo.Student;
import com.itheima.service.DataScopeService;
import com.itheima.utils.CurrentHolder;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.Set;

@Service
public class DataScopeServiceImpl implements DataScopeService {

    @Autowired
    private ClazzMapper clazzMapper;
    @Autowired
    private CourseMapper courseMapper;
    @Autowired
    private StudentMapper studentMapper;

    @Override
    public boolean canViewAllCourses() {
        return isSuperAdmin() || hasAnyRole("STUDENT_MANAGER", "TEACHING_MANAGER");
    }

    @Override
    public boolean canViewAllClazzes() {
        return isSuperAdmin() || hasAnyRole("STUDENT_MANAGER", "TEACHING_MANAGER", "CONSULTANT");
    }

    @Override
    public boolean canViewAllStudents() {
        return isSuperAdmin() || hasAnyRole("STUDENT_MANAGER", "TEACHING_MANAGER", "CONSULTANT");
    }

    @Override
    public List<Integer> visibleClazzIdsForCourses() {
        return visibleClazzIdsForStudents();
    }

    @Override
    public List<Integer> visibleClazzIdsForStudents() {
        Integer empId = CurrentHolder.getCurrentId();
        if (empId == null) {
            return List.of();
        }
        return clazzMapper.listIdsByMasterId(empId);
    }

    @Override
    public Integer currentTeacherIdForCourses() {
        Set<String> roles = CurrentHolder.getCurrentRoles();
        if (roles.contains("TEACHER") || roles.contains("HEAD_TEACHER")) {
            return CurrentHolder.getCurrentId();
        }
        return null;
    }

    @Override
    public void requireCourseVisible(Integer courseId) {
        if (canViewAllCourses()) {
            return;
        }
        Course course = courseMapper.getById(courseId);
        if (course == null) {
            throw new BusinessException(ErrorCode.NOT_FOUND, "课程不存在");
        }
        Integer teacherId = currentTeacherIdForCourses();
        if (teacherId != null && teacherId.equals(course.getTeacherId())) {
            return;
        }
        if (visibleClazzIdsForCourses().contains(course.getClazzId())) {
            return;
        }
        throw new BusinessException(ErrorCode.FORBIDDEN, "没有权限访问该课程");
    }

    @Override
    public void requireStudentVisible(Integer studentId) {
        if (canViewAllStudents()) {
            return;
        }
        Student student = studentMapper.getById(studentId);
        if (student == null) {
            throw new BusinessException(ErrorCode.NOT_FOUND, "学生不存在");
        }
        if (visibleClazzIdsForStudents().contains(student.getClazzId())) {
            return;
        }
        throw new BusinessException(ErrorCode.FORBIDDEN, "没有权限访问该学员");
    }

    private boolean isSuperAdmin() {
        return CurrentHolder.getCurrentRoles().contains("SUPER_ADMIN");
    }

    private boolean hasAnyRole(String... roleCodes) {
        Set<String> roles = CurrentHolder.getCurrentRoles();
        for (String roleCode : roleCodes) {
            if (roles.contains(roleCode)) {
                return true;
            }
        }
        return false;
    }
}
