package com.itheima.mapper;

import com.itheima.pojo.LeaveRequest;
import org.apache.ibatis.annotations.*;

import java.util.List;

@Mapper
public interface LeaveRequestMapper {

    /**
     * 新增请假申请
     */
    @Insert("INSERT INTO leave_request(student_id, reason, start_date, end_date, days, status, current_approver_id) " +
            "VALUES(#{studentId}, #{reason}, #{startDate}, #{endDate}, #{days}, #{status}, #{currentApproverId})")
    @Options(useGeneratedKeys = true, keyProperty = "id")
    void insert(LeaveRequest leaveRequest);

    /**
     * 分页查询请假列表
     */
    List<LeaveRequest> list(@Param("studentName") String studentName,
                            @Param("status") Integer status);

    /**
     * 根据ID查询
     */
    @Select("SELECT lr.*, s.name AS studentName, cl.name AS clazzName, e.name AS currentApproverName " +
            "FROM leave_request lr " +
            "LEFT JOIN student s ON lr.student_id = s.id " +
            "LEFT JOIN clazz cl ON s.clazz_id = cl.id " +
            "LEFT JOIN emp e ON lr.current_approver_id = e.id " +
            "WHERE lr.id = #{id}")
    LeaveRequest getById(Integer id);

    /**
     * 更新审批状态
     */
    @Update("UPDATE leave_request SET status = #{status}, " +
            "current_approver_id = #{currentApproverId}, " +
            "reject_reason = #{rejectReason}, update_time = NOW() WHERE id = #{id}")
    void updateStatus(LeaveRequest leaveRequest);

    /**
     * 查询某学员的请假记录
     */
    @Select("SELECT * FROM leave_request WHERE student_id = #{studentId} ORDER BY create_time DESC")
    List<LeaveRequest> getByStudentId(Integer studentId);

    /**
     * 查询待审批列表（按审批人）
     */
    @Select("SELECT * FROM leave_request WHERE current_approver_id = #{approverId} AND status IN (0, 1) ORDER BY create_time DESC")
    List<LeaveRequest> getPendingByApproverId(Integer approverId);

    @Select("SELECT COUNT(*) FROM leave_request WHERE student_id = #{studentId} " +
            "AND status IN (0, 1, 2) AND NOT (end_date < #{startDate} OR start_date > #{endDate})")
    Integer countOverlappingActive(@Param("studentId") Integer studentId,
                                   @Param("startDate") java.time.LocalDate startDate,
                                   @Param("endDate") java.time.LocalDate endDate);
}
