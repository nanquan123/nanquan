package com.itheima.mapper;

import com.itheima.pojo.EmpQueryParam;
import com.itheima.pojo.OperateLog;
import com.itheima.pojo.PageResult;
import org.apache.ibatis.annotations.Insert;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Select;

import java.util.List;

@Mapper
public interface OperateLogMapper {

    Long count();

    //插入日志数据
    @Insert("insert into operate_log (operate_emp_id,operate_emp_Name ,operate_time, class_name, method_name, method_params, return_value, cost_time, operation, category, object_name, change_content) " +
            "values (#{operateEmpId},#{operateEmpName} ,#{operateTime}, #{className}, #{methodName}, #{methodParams}, #{returnValue}, #{costTime}, #{operation}, #{category}, #{objectName}, #{changeContent});")
    public void insert(OperateLog log);

    List<OperateLog> findByPage(EmpQueryParam empQueryParam);

    @Select("select * from operate_log where id = #{id}")
    OperateLog findById(Integer id);

}
