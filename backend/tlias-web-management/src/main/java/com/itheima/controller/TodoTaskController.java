package com.itheima.controller;

import com.itheima.anno.RequirePermission;
import com.itheima.pojo.Result;
import com.itheima.pojo.TodoTask;
import com.itheima.service.TodoTaskService;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.Map;

@Slf4j
@RestController
@RequestMapping("/tasks")
public class TodoTaskController {

    @Autowired
    private TodoTaskService todoTaskService;

    /**
     * 查询当前登录人的待办列表
     */
    @GetMapping("/pending/{assigneeId}")
    @RequirePermission("task:view")
    public Result getPendingTasks(@PathVariable Integer assigneeId) {
        log.info("查询待办列表，负责人ID：{}", assigneeId);
        List<TodoTask> list = todoTaskService.getPendingTasks(assigneeId);
        return Result.success(list);
    }

    /**
     * 统计待办数量
     */
    @GetMapping("/count/{assigneeId}")
    @RequirePermission("task:view")
    public Result countPending(@PathVariable Integer assigneeId) {
        log.info("统计待办数量，负责人ID：{}", assigneeId);
        Integer count = todoTaskService.countPending(assigneeId);
        return Result.success(Map.of("count", count));
    }
}
