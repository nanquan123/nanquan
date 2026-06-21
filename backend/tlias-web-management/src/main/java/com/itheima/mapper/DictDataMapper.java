package com.itheima.mapper;

import com.itheima.dict.DictData;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;
import java.util.List;

@Mapper
public interface DictDataMapper {
    // 根据字典编码查询字典列表
    List<DictData> selectDictDataByCode(@Param("dictCode") String dictCode);

    // 查询所有字典数据
    List<DictData> selectAll();

    // 新增字典数据
    void insert(DictData dictData);

    // 修改字典数据
    void update(DictData dictData);

    // 删除字典数据
    void deleteById(@Param("id") Long id);
}
