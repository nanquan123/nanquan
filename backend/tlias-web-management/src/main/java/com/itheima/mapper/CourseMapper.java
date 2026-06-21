package com.itheima.mapper;

import com.itheima.pojo.Course;
import org.apache.ibatis.annotations.*;

import java.time.LocalDate;
import java.util.List;
import java.util.Map;

@Mapper
public interface CourseMapper {

    /**
     * 新增课程
     */
    @Insert("INSERT INTO course(name, clazz_id, teacher_id, course_date, start_time, end_time, room, status) " +
            "VALUES(#{name}, #{clazzId}, #{teacherId}, #{courseDate}, #{startTime}, #{endTime}, #{room}, #{status})")
    @Options(useGeneratedKeys = true, keyProperty = "id")
    void insert(Course course);

    /**
     * 条件分页查询课程列表
     */
    List<Course> list(@Param("name") String name,
                      @Param("clazzId") Integer clazzId,
                      @Param("begin") LocalDate begin,
                      @Param("end") LocalDate end,
                      @Param("restrictScope") boolean restrictScope,
                      @Param("scopeClazzIds") List<Integer> scopeClazzIds,
                      @Param("scopeTeacherId") Integer scopeTeacherId);

    /**
     * 根据ID查询课程
     */
    @Select("SELECT c.*, cl.name AS clazzName, e.name AS teacherName " +
            "FROM course c " +
            "LEFT JOIN clazz cl ON c.clazz_id = cl.id " +
            "LEFT JOIN emp e ON c.teacher_id = e.id " +
            "WHERE c.id = #{id}")
    Course getById(Integer id);

    /**
     * 更新课程
     */
    void update(Course course);

    /**
     * 删除课程
     */
    @Delete("DELETE FROM course WHERE id = #{id}")
    void deleteById(Integer id);

    /**
     * 查询某班级某天的课程
     */
    @Select("SELECT * FROM course WHERE clazz_id = #{clazzId} AND course_date = #{date} AND status != 3")
    List<Course> getByClazzIdAndDate(@Param("clazzId") Integer clazzId, @Param("date") LocalDate date);

    /**
     * 更新课程的签到状态（发起签到时调用）
     */
    @Update("UPDATE course SET sign_type = #{signType}, sign_code = #{signCode}, sign_start_time = NOW(), update_time = NOW() WHERE id = #{id}")
    void updateSignStatus(@Param("id") Integer id, @Param("signType") Integer signType, @Param("signCode") String signCode);

    /**
     * 清除课程的签到状态（结束签到时调用）
     */
    @Update("UPDATE course SET sign_type = NULL, sign_code = NULL, sign_start_time = NULL, update_time = NOW() WHERE id = #{id}")
    void clearSignStatus(Integer id);

    /**
     * 根据签到码查询课程
     */
    @Select("SELECT * FROM course WHERE sign_code = #{code} AND sign_type = 3 AND sign_start_time IS NOT NULL")
    Course getBySignCode(String code);

    /**
     * 查询所有课程名称列表（去重）
     */
    @Select("SELECT DISTINCT name FROM course WHERE status != 3 ORDER BY name")
    List<String> getAllCourseNames();

    @Select("select s.id, s.name, s.no, s.gender, s.phone from student s join course c on c.clazz_id = s.clazz_id where c.id = #{courseId} order by s.id")
    List<Map<String, Object>> getStudentsByCourseId(Integer courseId);

    @Select("select operate_emp_name operatorName, operate_time operateTime, change_content changeContent, method_params methodParams " +
            "from operate_log " +
            "where class_name like '%CourseController%' " +
            "and method_name = 'update' " +
            "and change_content is not null " +
            "and change_content not like 'Course(%' " +
            "and (" +
            "object_name = cast(#{courseId} as char) " +
            "or object_name = (select name from course where id = #{courseId}) " +
            "or change_content like concat('修改课程：', (select name from course where id = #{courseId}), '%')" +
            ") " +
            "order by operate_time desc")
    List<Map<String, Object>> getChangeLogsByCourseId(Integer courseId);
}
