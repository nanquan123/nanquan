package com.itheima.service.impl;

import com.itheima.dict.DictData;
import com.itheima.mapper.DictDataMapper;
import com.itheima.mapper.EmpMapper;
import com.itheima.pojo.Emp;
import com.itheima.service.DictService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.ArrayList;
import java.util.List;

@Service
public class DictServiceImpl implements DictService {

    @Autowired
    private DictDataMapper dictDataMapper;

    @Autowired
    private EmpMapper empMapper;

    @Override
    public List<DictData> getDictList(String dictCode) {
        // 如果是班主任字典，动态从emp表查询（job=1）
        if ("teacher".equals(dictCode)) {
            List<Emp> teachers = empMapper.listTeachers();
            List<DictData> list = new ArrayList<>();
            for (Emp teacher : teachers) {
                DictData dict = new DictData();
                dict.setDictCode("teacher");
                dict.setLabel(teacher.getName());
                dict.setValue(String.valueOf(teacher.getId()));
                dict.setSort(teacher.getId());
                list.add(dict);
            }
            return list;
        }
        // 其他字典从dict_data表查询
        return dictDataMapper.selectDictDataByCode(dictCode);
    }

    @Override
    public List<DictData> getAll() {
        return dictDataMapper.selectAll();
    }

    @Override
    public void add(DictData dictData) {
        dictDataMapper.insert(dictData);
    }

    @Override
    public void update(DictData dictData) {
        dictDataMapper.update(dictData);
    }

    @Override
    public void delete(Long id) {
        dictDataMapper.deleteById(id);
    }
}
