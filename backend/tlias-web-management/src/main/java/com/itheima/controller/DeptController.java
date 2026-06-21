package com.itheima.controller;

import com.itheima.anno.Log;
import com.itheima.anno.RequirePermission;
import com.itheima.pojo.Dept;
import com.itheima.pojo.Result;
import com.itheima.service.DeptService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.List;
@RequestMapping("/depts")
@RestController
public class DeptController {
    @Autowired
    private DeptService deptService;
    /**
     * 添加部门信息
     */
    @Log
    @RequirePermission("dept:create")
    @PostMapping
    // @RequestBody 将请求体中的JSON数据封装为Dept对象
    public Result add(@RequestBody Dept dept) {
        System.out.println("添加部门信息");
        deptService.add(dept);
        return Result.success();
    }
    /**
     * 删除部门信息
     */
    @Log
    @RequirePermission("dept:delete")
    @DeleteMapping
    //当参数名称和请求参数名称一致时，@RequestParam可以省略
    public Result delete(Integer id) {
        System.out.println("删除部门信息id为"+id);
        deptService.deleteById(id);
        return Result.success();
    }
    /**
     * 修改部门信息
     */
    @GetMapping("/{id}")
    @RequirePermission("dept:view")
    //@PathVariable将路径变量的值映射为方法参数
    public Result getById(@PathVariable Integer id) {
        System.out.println("查询部门信息id为"+id);
        Dept dept=deptService.getById(id);
        return Result.success(dept);
    }
    @Log
    @RequirePermission("dept:update")
    @PutMapping
    public Result update(@RequestBody Dept dept) {
        System.out.println("修改部门信息");
        deptService.update(dept);
        return Result.success();
    }
    /**
     * 查询所有部门信息
     */
    @GetMapping
    @RequirePermission("dept:view")
    public Result list() {
        System.out.println("查询所有表格信息");
        List<Dept> deptList=deptService.findAll();
        return Result.success(deptList);
    }
}
