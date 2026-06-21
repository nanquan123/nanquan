package com.itheima.mapper;

import com.github.pagehelper.Page;
import com.itheima.pojo.EmpQueryParam;
import com.itheima.pojo.EmpSalaryLog;
import org.apache.ibatis.annotations.Delete;
import org.apache.ibatis.annotations.Insert;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;

import java.util.List;

@Mapper
public interface EmpSalaryLogMapper {

    @Insert("insert into emp_salary_log(emp_id, old_salary, new_salary, change_time, operator_id, operator_name) " +
            "values(#{empId}, #{oldSalary}, #{newSalary}, #{changeTime}, #{operatorId}, #{operatorName})")
    void insert(EmpSalaryLog log);

    List<EmpSalaryLog> listByEmpId(Integer empId);

    Page<EmpSalaryLog> list(EmpQueryParam param);

    @Delete({
            "<script>",
            "delete from emp_salary_log where emp_id in",
            "<foreach collection='ids' item='id' separator=',' open='(' close=')'>",
            "#{id}",
            "</foreach>",
            "</script>"
    })
    void deleteByEmpIds(@Param("ids") List<Integer> ids);
}
