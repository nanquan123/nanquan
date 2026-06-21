package com.itheima.service;

import com.itheima.dict.DictData;

import java.util.List;

public interface DictService {
    List<DictData> getDictList(String dictCode);

    List<DictData> getAll();

    void add(DictData dictData);

    void update(DictData dictData);

    void delete(Long id);
}
