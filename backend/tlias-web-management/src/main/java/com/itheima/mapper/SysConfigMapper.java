package com.itheima.mapper;

import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Select;

@Mapper
public interface SysConfigMapper {

    @Select("select config_value from sys_config where config_key = #{key} and status = 1 limit 1")
    String getValue(String key);
}
