package com.itheima.service;

import com.itheima.pojo.TodoTask;

import java.util.List;

public interface TodoTaskService {

    /**
     * 查询当前登录人的待办列表
     */
    List<TodoTask> getPendingTasks(Integer assigneeId);

    /**
     * 统计待办数量
     */
    Integer countPending(Integer assigneeId);
}
