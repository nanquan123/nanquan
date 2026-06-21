package com.itheima.mapper;

import com.itheima.pojo.Attendance;
import org.apache.ibatis.annotations.*;

import java.util.List;
import java.util.Map;

@Mapper
public interface AttendanceMapper {

    /**
     * 批量插入考勤记录（为班级所有学生生成初始考勤）
     */
    void insertBatch(List<Attendance> attendanceList);

    /**
     * 学员签到（更新考勤状态）
     */
    @Update("UPDATE attendance SET status = #{status}, sign_type = #{signType}, sign_time = NOW(), update_time = NOW() " +
            "WHERE course_id = #{courseId} AND student_id = #{studentId}")
    void sign(@Param("courseId") Integer courseId,
              @Param("studentId") Integer studentId,
              @Param("status") Integer status,
              @Param("signType") Integer signType);

    /**
     * 批量结束签到（将未签到学生标记为缺勤）
     */
    @Update("UPDATE attendance SET status = 4, update_time = NOW() " +
            "WHERE course_id = #{courseId} AND status = 0")
    void batchEndSign(Integer courseId);

    /**
     * 查询某课程的考勤列表
     */
    List<Attendance> getByCourseId(Integer courseId);

    /**
     * 查询某学员的考勤记录
     */
    List<Attendance> getByStudentId(@Param("studentId") Integer studentId);

    /**
     * 统计某学员的缺勤次数
     */
    @Select("SELECT COUNT(*) FROM attendance WHERE student_id = #{studentId} AND status = 4")
    Integer countAbsentByStudentId(Integer studentId);

    /**
     * 统计某学员的迟到次数
     */
    @Select("SELECT COUNT(*) FROM attendance WHERE student_id = #{studentId} AND status = 2")
    Integer countLateByStudentId(Integer studentId);

    /**
     * 统计某学员的早退次数
     */
    @Select("SELECT COUNT(*) FROM attendance WHERE student_id = #{studentId} AND status = 3")
    Integer countEarlyLeaveByStudentId(Integer studentId);

    /**
     * 根据课程ID和学生ID查询考勤
     */
    @Select("SELECT * FROM attendance WHERE course_id = #{courseId} AND student_id = #{studentId}")
    Attendance getByCourseIdAndStudentId(@Param("courseId") Integer courseId, @Param("studentId") Integer studentId);

    /**
     * 更新考勤状态为请假（审批通过后调用）
     */
    @Update("UPDATE attendance SET status = 5, update_time = NOW() " +
            "WHERE student_id = #{studentId} AND course_id IN " +
            "(SELECT id FROM course WHERE course_date BETWEEN #{startDate} AND #{endDate}) " +
            "AND status = 0")
    void updateToLeave(@Param("studentId") Integer studentId,
                       @Param("startDate") String startDate,
                       @Param("endDate") String endDate);

    /**
     * 查询所有课程的考勤率统计
     */
    List<Map<String, Object>> getAttendanceRateStatus(@Param("restrictScope") boolean restrictScope,
                                                      @Param("scopeClazzIds") List<Integer> scopeClazzIds,
                                                      @Param("scopeTeacherId") Integer scopeTeacherId);

    /**
     * 删除某课程的所有考勤记录（课程更换班级时调用）
     */
    @Delete("DELETE FROM attendance WHERE course_id = #{courseId}")
    void deleteByCourseId(Integer courseId);
}
