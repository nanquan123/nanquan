package com.itheima.mapper;

import com.itheima.pojo.LeaveApproval;
import org.apache.ibatis.annotations.Insert;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Select;

import java.util.List;

@Mapper
public interface LeaveApprovalMapper {

    /**
     * 新增审批记录
     */
    @Insert("INSERT INTO leave_approval(leave_id, approver_id, approver_name, action, comment, step) " +
            "VALUES(#{leaveId}, #{approverId}, #{approverName}, #{action}, #{comment}, #{step})")
    void insert(LeaveApproval leaveApproval);

    /**
     * 查询某请假申请的审批记录
     */
    @Select("SELECT * FROM leave_approval WHERE leave_id = #{leaveId} ORDER BY step ASC")
    List<LeaveApproval> getByLeaveId(Integer leaveId);
}
