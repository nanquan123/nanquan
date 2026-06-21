package com.itheima.service;

import java.util.List;

public interface DataScopeService {

    boolean canViewAllCourses();

    boolean canViewAllClazzes();

    boolean canViewAllStudents();

    List<Integer> visibleClazzIdsForCourses();

    List<Integer> visibleClazzIdsForStudents();

    Integer currentTeacherIdForCourses();

    void requireCourseVisible(Integer courseId);

    void requireStudentVisible(Integer studentId);
}
