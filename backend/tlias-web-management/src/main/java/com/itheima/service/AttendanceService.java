package com.itheima.service;

import com.itheima.pojo.Attendance;

import java.util.List;
import java.util.Map;

public interface AttendanceService {

    /**
     * 发起签到（为某课程生成签到二维码/签到码，初始化考勤记录）
     */
    String startSign(Integer courseId, Integer signType);

    /**
     * 学员签到（班主任代签/扫码签到/签到码签到统一入口）
     * @param status 考勤状态: 1正常(默认), 2迟到, 3早退
     */
    void sign(Integer courseId, Integer studentId, Integer signType, Integer status);

    /**
     * 扫码签到（学生端自助签到）
     */
    void scanSign(Integer courseId, Integer studentId);

    /**
     * 签到码签到（学生端自助签到）
     */
    void codeSign(String code, Integer studentId);

    /**
     * 班主任代签（批量签到）
     */
    void batchSign(Integer courseId, List<Integer> studentIds);

    /**
     * 结束签到（未签到学生自动标记为缺勤，并检查违纪扣分）
     */
    void endSign(Integer courseId);

    /**
     * 查询某课程的考勤列表
     */
    List<Attendance> getByCourseId(Integer courseId);

    /**
     * 查询某学员的考勤记录
     */
    List<Attendance> getByStudentId(Integer studentId);

    /**
     * 查询所有课程的考勤率统计
     */
    List<Map<String, Object>> getAttendanceRateStatus();
}
