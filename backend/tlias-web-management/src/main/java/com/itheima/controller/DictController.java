package com.itheima.controller;

import com.itheima.anno.RequirePermission;
import com.itheima.dict.DictData;
import com.itheima.pojo.Result;
import com.itheima.service.DictService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api/dict")
public class DictController {

    @Autowired
    private DictService dictService;

    /**
     * 根据字典编码获取字典列表
     */
    @GetMapping("/list/{dictCode}")
    public Result getDictList(@PathVariable String dictCode) {
        List<DictData> list = dictService.getDictList(dictCode);
        return Result.success(list);
    }

    /**
     * 查询所有字典数据
     */
    @GetMapping("/all")
    @RequirePermission("dict:view")
    public Result getAll() {
        List<DictData> list = dictService.getAll();
        return Result.success(list);
    }

    /**
     * 新增字典数据
     */
    @PostMapping
    @RequirePermission("dict:manage")
    public Result add(@RequestBody DictData dictData) {
        dictService.add(dictData);
        return Result.success();
    }

    /**
     * 修改字典数据
     */
    @PutMapping
    @RequirePermission("dict:manage")
    public Result update(@RequestBody DictData dictData) {
        dictService.update(dictData);
        return Result.success();
    }

    /**
     * 删除字典数据
     */
    @DeleteMapping("/{id}")
    @RequirePermission("dict:manage")
    public Result delete(@PathVariable Long id) {
        dictService.delete(id);
        return Result.success();
    }
}
