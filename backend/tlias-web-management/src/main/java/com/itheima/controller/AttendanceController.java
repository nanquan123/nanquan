package com.itheima.controller;

import com.itheima.anno.Log;
import com.itheima.anno.RequirePermission;
import com.itheima.pojo.Attendance;
import com.itheima.pojo.Result;
import com.itheima.service.AttendanceService;
import jakarta.validation.constraints.Max;
import jakarta.validation.constraints.Min;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.validation.annotation.Validated;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.Map;

@Slf4j
@Validated
@RestController
@RequestMapping("/attendance")
public class AttendanceController {

    @Autowired
    private AttendanceService attendanceService;

    /**
     * 发起签到
     * signType: 1=班主任代签, 2=扫码签到, 3=签到码签到
     */
    @Log
    @RequirePermission("attendance:start")
    @PostMapping("/start/{courseId}")
    public Result startSign(@Min(1) @PathVariable Integer courseId,
                            @Min(1) @Max(3) @RequestParam(defaultValue = "1") Integer signType) {
        log.info("发起签到，课程ID：{}，签到方式：{}", courseId, signType);
        String signCode = attendanceService.startSign(courseId, signType);
        return Result.success(signCode);
    }

    /**
     * 学员签到（班主任代签/扫码签到/签到码签到统一入口）
     * 支持传入 status 参数：1=正常（默认）, 2=迟到, 3=早退
     */
    @Log
    @RequirePermission("attendance:sign")
    @PutMapping("/sign")
    public Result sign(@RequestBody Map<String, Object> params) {
        Integer courseId = (Integer) params.get("courseId");
        Integer studentId = (Integer) params.get("studentId");
        Integer signType = params.get("signType") != null ? (Integer) params.get("signType") : 1;
        Integer status = params.get("status") != null ? (Integer) params.get("status") : 1;
        log.info("学员签到，课程ID：{}，学员ID：{}，签到方式：{}，状态：{}", courseId, studentId, signType, status);
        attendanceService.sign(courseId, studentId, signType, status);
        return Result.success();
    }

    /**
     * 扫码签到（学生端自助签到）
     * 学生扫码后调用此接口
     */
    @Log
    @PostMapping("/scan-sign/{courseId}")
    public Result scanSign(@Min(1) @PathVariable Integer courseId,
                           @Min(1) @RequestParam Integer studentId) {
        log.info("扫码签到，课程ID：{}，学员ID：{}", courseId, studentId);
        attendanceService.scanSign(courseId, studentId);
        return Result.success();
    }

    /**
     * 签到码签到（学生端自助签到）
     * 学生输入签到码后调用此接口
     */
    @Log
    @PostMapping("/code-sign")
    public Result codeSign(@RequestBody Map<String, Object> params) {
        String code = (String) params.get("code");
        Integer studentId = (Integer) params.get("studentId");
        log.info("签到码签到，签到码：{}，学员ID：{}", code, studentId);
        attendanceService.codeSign(code, studentId);
        return Result.success();
    }

    /**
     * 班主任代签（批量签到）
     */
    @Log
    @RequirePermission("attendance:batch_sign")
    @PutMapping("/batch-sign")
    public Result batchSign(@RequestBody Map<String, Object> params) {
        Integer courseId = (Integer) params.get("courseId");
        @SuppressWarnings("unchecked")
        List<Integer> studentIds = (List<Integer>) params.get("studentIds");
        log.info("班主任代签，课程ID：{}，签到学员数：{}", courseId, studentIds == null ? 0 : studentIds.size());
        attendanceService.batchSign(courseId, studentIds);
        return Result.success();
    }

    /**
     * 结束签到
     */
    @Log
    @RequirePermission("attendance:end")
    @PutMapping("/end/{courseId}")
    public Result endSign(@Min(1) @PathVariable Integer courseId) {
        log.info("结束签到，课程ID：{}", courseId);
        attendanceService.endSign(courseId);
        return Result.success();
    }

    /**
     * 查询某课程的考勤列表
     */
    @GetMapping("/course/{courseId}")
    @RequirePermission("attendance:view")
    public Result getByCourseId(@PathVariable Integer courseId) {
        log.info("查询课程考勤列表，课程ID：{}", courseId);
        List<Attendance> list = attendanceService.getByCourseId(courseId);
        return Result.success(list);
    }

    /**
     * 查询某学员的考勤记录
     */
    @GetMapping("/student/{studentId}")
    @RequirePermission("attendance:view")
    public Result getByStudentId(@PathVariable Integer studentId) {
        log.info("查询学员考勤记录，学员ID：{}", studentId);
        List<Attendance> list = attendanceService.getByStudentId(studentId);
        return Result.success(list);
    }

    /**
     * 查询所有课程的考勤率统计（用于考勤信息统计图表）
     */
    @GetMapping("/stats/rate")
    @RequirePermission({"attendance:view", "report:attendance"})
    public Result getAttendanceRateStats() {
        log.info("查询考勤率统计");
        List<Map<String, Object>> stats = attendanceService.getAttendanceRateStatus();
        return Result.success(stats);
    }
}
