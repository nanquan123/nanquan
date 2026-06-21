package com.itheima.mapper;

import com.itheima.pojo.TodoTask;
import org.apache.ibatis.annotations.*;

import java.util.List;

@Mapper
public interface TodoTaskMapper {

    /**
     * 新增待办任务
     */
    @Insert("INSERT INTO todo_task(biz_type, biz_id, title, assignee_id, status) " +
            "VALUES(#{bizType}, #{bizId}, #{title}, #{assigneeId}, #{status})")
    void insert(TodoTask todoTask);

    /**
     * 查询某负责人的待办列表
     */
    @Select("SELECT * FROM todo_task WHERE assignee_id = #{assigneeId} AND status = 0 ORDER BY create_time DESC")
    List<TodoTask> getPendingByAssigneeId(Integer assigneeId);

    /**
     * 统计待办数量
     */
    @Select("SELECT COUNT(*) FROM todo_task WHERE assignee_id = #{assigneeId} AND status = 0")
    Integer countPending(Integer assigneeId);

    /**
     * 完成任务
     */
    @Update("UPDATE todo_task SET status = 1, update_time = NOW() WHERE id = #{id}")
    void complete(Integer id);

    /**
     * 根据业务类型和业务ID查询待办
     */
    @Select("SELECT * FROM todo_task WHERE biz_type = #{bizType} AND biz_id = #{bizId} AND status = 0")
    TodoTask getByBiz(@Param("bizType") String bizType, @Param("bizId") Integer bizId);
}
