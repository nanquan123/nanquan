package com.itheima.service.impl;

import com.itheima.mapper.TodoTaskMapper;
import com.itheima.pojo.TodoTask;
import com.itheima.service.TodoTaskService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class TodoTaskServiceImpl implements TodoTaskService {

    @Autowired
    private TodoTaskMapper todoTaskMapper;

    @Override
    public List<TodoTask> getPendingTasks(Integer assigneeId) {
        return todoTaskMapper.getPendingByAssigneeId(assigneeId);
    }

    @Override
    public Integer countPending(Integer assigneeId) {
        return todoTaskMapper.countPending(assigneeId);
    }
}
