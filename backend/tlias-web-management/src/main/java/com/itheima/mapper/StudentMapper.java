package com.itheima.mapper;

import com.itheima.pojo.Student;
import org.apache.ibatis.annotations.*;

import java.util.List;
import java.util.Map;

@Mapper
public interface StudentMapper {

    /**
     * 添加学生
     */
    @Insert("insert into student(name, no, gender, phone,id_card, is_college, address, degree, graduation_date,clazz_id, create_time, update_time) VALUES " +
            "(#{name},#{no},#{gender},#{phone},#{idCard},#{isCollege},#{address},#{degree},#{graduationDate},#{clazzId},#{createTime},#{updateTime})")
    void insert(Student student);

    /**
     * 动态条件查询
     */
    List<Student> list(@Param("name") String name,
                       @Param("degree") Integer degree,
                       @Param("clazzId") Integer clazzId,
                       @Param("restrictScope") boolean restrictScope,
                       @Param("scopeClazzIds") List<Integer> scopeClazzIds);

    /**
     * 根据ID查询学生信息
     */
    @Select("select * from student where id = #{id}")
    Student getById(Integer id);

    /**
     * 修改学生信息
     */
    void update(Student student);

    /**
     * 批量删除学生信息
     */
    void delete(List<Integer> ids);

    /**
     * 违纪处理
     */
    @Update("update student set violation_count = violation_count + 1 , violation_score = violation_score + #{score} , update_time = now() where id = #{id}")
    void updateViolation(@Param("id") Integer id, @Param("score") Integer score);

    /**
     * 插入违纪记录
     */
    @Insert("insert into student_violation_log (student_id, student_name, reason, score, operator, course_id, create_time) values (#{studentId}, #{studentName}, #{reason}, #{score}, #{operator}, #{courseId}, now())")
    void insertViolationLog(@Param("studentId") Integer studentId, @Param("studentName") String studentName, @Param("reason") String reason, @Param("score") Integer score, @Param("operator") String operator, @Param("courseId") Integer courseId);

    /**
     * 查询学员违纪历史记录
     */
    @Select("select l.id, l.student_id studentId, l.student_name studentName, l.reason, l.score, l.operator, l.course_id courseId, c.name courseName, l.create_time createTime from student_violation_log l left join course c on c.id = l.course_id where l.student_id = #{studentId} order by l.create_time desc")
    List<Map<String, Object>> getViolationLogs(@Param("studentId") Integer studentId);

    @Select("select c.id, concat(c.name, '（', c.course_date, ' ', c.start_time, '）') name from student s join course c on c.clazz_id = s.clazz_id where s.id = #{studentId} and c.status <> 3 order by c.course_date desc, c.start_time desc")
    List<Map<String, Object>> getAvailableViolationCourses(@Param("studentId") Integer studentId);


    /**
     * 统计班级人数
     */
    @Select("select c.name cname , count(s.id) scount from clazz c  left join student s on s.clazz_id = c.id group by c.name order by count(s.id) desc ")
    List<Map<String,Object>> getStudentCount();

    /**
     * 统计学员学历
     */
    @MapKey("name")
    List<Map> countStudentDegreeData();

    @Select("select count(*) from student where clazz_id = #{id}")
    Integer countByClazzId(Integer id);

    /**
     * 批量插入
     */
    void insertBatch(List<Student> studentList);

    /**
     * 根据班级ID查询所有学员ID
     */
    @Select("select id from student where clazz_id = #{clazzId}")
    List<Integer> getStudentIdsByClazzId(Integer clazzId);

    /**
     * 查询班级的班主任ID
     */
    @Select("select master_id from clazz where id = #{clazzId}")
    Integer getClazzMasterId(Integer clazzId);

    /**
     * 查询员工所在部门的主管ID
     * 通过emp表的dept_id关联dept表，查询部门负责人
     */
    @Select("select d.manager_id from emp e left join dept d on e.dept_id = d.id where e.id = #{empId}")
    Integer getDeptManagerId(Integer empId);
}
