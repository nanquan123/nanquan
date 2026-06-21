package com.itheima.mapper;

import com.github.pagehelper.Page;
import com.itheima.pojo.Emp;
import com.itheima.pojo.EmpQueryParam;
import com.itheima.pojo.Logininfo;
import org.apache.ibatis.annotations.*;

import java.util.List;
import java.util.Map;

@Mapper
public interface EmpMapper {
    Page<Emp> list(EmpQueryParam empQueryParam);

    @Options(useGeneratedKeys = true, keyProperty = "id")
    @Insert("insert into emp(username,password,name,gender,phone,job,salary,image,entry_date,dept_id,create_time,update_time) values(#{username},#{password},#{name},#{gender},#{phone},#{job},#{salary},#{image},#{entryDate},#{deptId},#{createTime},#{updateTime})")
    void insert(Emp emp);

    void deleteEmp(List<Integer> ids);

    Emp getById(Integer id);

    void updataById(Emp emp);

    @MapKey("pos")
    List<Map<String, Object>> countEmpJobData();

    @MapKey("name")
    List<Map<String, Object>> countEmpGenderData();

    Logininfo selectByUsernameAndPassword(Emp emp);

    @Select("select * from emp where username = #{username}")
    Emp getByUsername(String username);

    @Update("update emp set password = #{password}, update_time = now() where id = #{id}")
    void updatePassword(@Param("id") Integer id, @Param("password") String password);

    @Update("update emp set job = #{job}, update_time = now() where id = #{id}")
    void updatePrimaryJob(@Param("id") Integer id, @Param("job") Integer job);

    @Delete({
            "<script>",
            "delete from emp_role where emp_id in",
            "<foreach collection='ids' item='id' separator=',' open='(' close=')'>",
            "#{id}",
            "</foreach>",
            "</script>"
    })
    void deleteRolesByEmpIds(@Param("ids") List<Integer> ids);

    @Select({
            "<script>",
            "select count(*) from clazz where master_id in",
            "<foreach collection='ids' item='id' separator=',' open='(' close=')'>",
            "#{id}",
            "</foreach>",
            "</script>"
    })
    Integer countClazzByMasterIds(@Param("ids") List<Integer> ids);

    @Select({
            "<script>",
            "select count(*) from course where teacher_id in",
            "<foreach collection='ids' item='id' separator=',' open='(' close=')'>",
            "#{id}",
            "</foreach>",
            "</script>"
    })
    Integer countCourseByTeacherIds(@Param("ids") List<Integer> ids);

    @Select({
            "<script>",
            "select count(*) from leave_request where current_approver_id in",
            "<foreach collection='ids' item='id' separator=',' open='(' close=')'>",
            "#{id}",
            "</foreach>",
            "and status in (0, 1)",
            "</script>"
    })
    Integer countPendingLeaveByApproverIds(@Param("ids") List<Integer> ids);

    @Select("select distinct e.id, e.name from emp e " +
            "join emp_role er on er.emp_id = e.id " +
            "join role r on r.id = er.role_id " +
            "where r.role_code = 'HEAD_TEACHER' and r.status = 1")
    List<Emp> listTeachers();

    @Select("select distinct e.id, e.name from emp e " +
            "join emp_role er on er.emp_id = e.id " +
            "join role r on r.id = er.role_id " +
            "where r.role_code in ('TEACHER', 'HEAD_TEACHER') and r.status = 1")
    List<Emp> listCourseTeachers();

    @Select("select e.id from emp e " +
            "join emp_role er on er.emp_id = e.id " +
            "join role r on r.id = er.role_id " +
            "where e.dept_id = #{deptId} and r.role_code = 'STUDENT_MANAGER' and r.status = 1 limit 1")
    Integer getStudentManagerByDeptId(Integer deptId);

    @Select("select e.id from emp e " +
            "join emp_role er on er.emp_id = e.id " +
            "join role r on r.id = er.role_id " +
            "where r.role_code = 'STUDENT_MANAGER' and r.status = 1 limit 1")
    Integer getAnyStudentManager();
}
