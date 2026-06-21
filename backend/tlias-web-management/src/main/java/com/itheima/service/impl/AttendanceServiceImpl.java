package com.itheima.service.impl;

import com.itheima.enums.AttendanceStatus;
import com.itheima.enums.ErrorCode;
import com.itheima.enums.SignType;
import com.itheima.exception.BusinessException;
import com.itheima.mapper.AttendanceMapper;
import com.itheima.mapper.CourseMapper;
import com.itheima.mapper.StudentMapper;
import com.itheima.pojo.Attendance;
import com.itheima.pojo.Course;
import com.itheima.pojo.Student;
import com.itheima.service.AttendanceService;
import com.itheima.service.DataScopeService;
import com.itheima.service.PermissionService;
import com.itheima.service.SysConfigService;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.LocalDateTime;
import java.time.temporal.ChronoUnit;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.Random;

@Slf4j
@Service
public class AttendanceServiceImpl implements AttendanceService {

    @Autowired
    private AttendanceMapper attendanceMapper;
    @Autowired
    private CourseMapper courseMapper;
    @Autowired
    private StudentMapper studentMapper;
    @Autowired
    private SysConfigService sysConfigService;
    @Autowired
    private PermissionService permissionService;
    @Autowired
    private DataScopeService dataScopeService;

    @Override
    @Transactional
    public String startSign(Integer courseId, Integer signType) {
        permissionService.requirePermission("attendance:start");
        dataScopeService.requireCourseVisible(courseId);
        Course course = requireCourse(courseId);
        LocalDateTime courseStart = LocalDateTime.of(course.getCourseDate(), course.getStartTime());
        if (!LocalDateTime.now().isBefore(courseStart)) {
            throw new BusinessException(ErrorCode.CONFLICT, "课程已开始，不能再发起签到");
        }
        if (!SignType.isValid(signType)) {
            throw new BusinessException(ErrorCode.BAD_REQUEST, "签到方式不正确");
        }

        String code = null;
        if (SignType.SIGN_CODE.getCode() == signType) {
            code = String.format("%06d", new Random().nextInt(1_000_000));
        }

        courseMapper.updateSignStatus(course.getId(), signType, code);
        return code;
    }

    @Override
    @Transactional
    public void sign(Integer courseId, Integer studentId, Integer signType, Integer status) {
        Course course = requireCourse(courseId);
        dataScopeService.requireCourseVisible(courseId);
        requireSignStarted(course);
        if (Integer.valueOf(SignType.TEACHER_BATCH.getCode()).equals(course.getSignType())
                && !LocalDateTime.now().isBefore(LocalDateTime.of(course.getCourseDate(), course.getStartTime()))) {
            throw new BusinessException(ErrorCode.CONFLICT, "课程已开始，不能再班主任代签");
        }
        validateSignType(course, signType);
        Student student = requireStudentInCourse(studentId, course);

        Integer finalStatus = AttendanceStatus.isSignResult(status) ? status : AttendanceStatus.NORMAL.getCode();
        Attendance attendance = requireAttendance(courseId, student.getId());
        if (!Integer.valueOf(AttendanceStatus.UNSIGNED.getCode()).equals(attendance.getStatus())) {
            throw new BusinessException(ErrorCode.CONFLICT, "该学生已签到或考勤已结束");
        }

        attendanceMapper.sign(courseId, studentId, finalStatus, signType);
    }

    @Override
    @Transactional
    public void scanSign(Integer courseId, Integer studentId) {
        Course course = requireCourse(courseId);
        requireSignStarted(course);
        if (!Integer.valueOf(SignType.QR_CODE.getCode()).equals(course.getSignType())) {
            throw new BusinessException(ErrorCode.CONFLICT, "当前课程不是扫码签到模式");
        }
        sign(courseId, studentId, SignType.QR_CODE.getCode(), AttendanceStatus.NORMAL.getCode());
    }

    @Override
    @Transactional
    public void codeSign(String code, Integer studentId) {
        if (code == null || code.trim().isEmpty()) {
            throw new BusinessException(ErrorCode.BAD_REQUEST, "请输入签到码");
        }
        Course course = courseMapper.getBySignCode(code);
        if (course == null) {
            throw new BusinessException(ErrorCode.NOT_FOUND, "签到码无效或已过期");
        }
        requireSignStarted(course);

        int expireMinutes = sysConfigService.getInt("attendance.sign_code_expire_minutes", 10);
        long minutes = ChronoUnit.MINUTES.between(course.getSignStartTime(), LocalDateTime.now());
        if (minutes > expireMinutes) {
            throw new BusinessException(ErrorCode.CONFLICT, "签到码已过期");
        }

        sign(course.getId(), studentId, SignType.SIGN_CODE.getCode(), AttendanceStatus.NORMAL.getCode());
    }

    @Override
    @Transactional
    public void batchSign(Integer courseId, List<Integer> studentIds) {
        permissionService.requirePermission("attendance:batch_sign");
        dataScopeService.requireCourseVisible(courseId);
        if (studentIds == null || studentIds.isEmpty()) {
            throw new BusinessException(ErrorCode.BAD_REQUEST, "请选择要签到的学生");
        }
        Course course = requireCourse(courseId);
        requireSignStarted(course);

        for (Integer studentId : studentIds) {
            Student student = requireStudentInCourse(studentId, course);
            Attendance attendance = requireAttendance(courseId, student.getId());
            if (Integer.valueOf(AttendanceStatus.UNSIGNED.getCode()).equals(attendance.getStatus())) {
                attendanceMapper.sign(courseId, studentId, AttendanceStatus.NORMAL.getCode(), SignType.TEACHER_BATCH.getCode());
            }
        }
    }

    @Override
    @Transactional
    public void endSign(Integer courseId) {
        permissionService.requirePermission("attendance:end");
        dataScopeService.requireCourseVisible(courseId);
        requireCourse(courseId);
        courseMapper.clearSignStatus(courseId);
        attendanceMapper.batchEndSign(courseId);

        Map<String, Integer> thresholdConfig = loadThresholdConfig();
        List<Attendance> attendanceList = attendanceMapper.getByCourseId(courseId);
        for (Attendance attendance : attendanceList) {
            Integer studentId = attendance.getStudentId();
            String studentName = attendance.getStudentName();

            if (Integer.valueOf(AttendanceStatus.ABSENT.getCode()).equals(attendance.getStatus())) {
                checkAndPunish(studentId, studentName, "absent",
                        attendanceMapper.countAbsentByStudentId(studentId),
                        thresholdConfig.get("absent_threshold"),
                        thresholdConfig.get("absent_score"));
            }
            if (Integer.valueOf(AttendanceStatus.LATE.getCode()).equals(attendance.getStatus())) {
                checkAndPunish(studentId, studentName, "late",
                        attendanceMapper.countLateByStudentId(studentId),
                        thresholdConfig.get("late_threshold"),
                        thresholdConfig.get("late_score"));
            }
            if (Integer.valueOf(AttendanceStatus.EARLY_LEAVE.getCode()).equals(attendance.getStatus())) {
                checkAndPunish(studentId, studentName, "early_leave",
                        attendanceMapper.countEarlyLeaveByStudentId(studentId),
                        thresholdConfig.get("early_leave_threshold"),
                        thresholdConfig.get("early_leave_score"));
            }
        }
    }

    private void checkAndPunish(Integer studentId, String studentName, String type, Integer count,
                                Integer threshold, Integer score) {
        if (count == null || count <= 0) {
            return;
        }
        int actualThreshold = threshold == null || threshold <= 0 ? 3 : threshold;
        int actualScore = score == null || score <= 0 ? 1 : score;
        if (count % actualThreshold == 0) {
            String reason = type + " reached " + count + " times";
            studentMapper.insertViolationLog(studentId, studentName, reason, actualScore, "system", null);
            studentMapper.updateViolation(studentId, actualScore);
            log.info("Auto violation. studentId={}, type={}, count={}, score={}", studentId, type, count, actualScore);
        }
    }

    private Map<String, Integer> loadThresholdConfig() {
        Map<String, Integer> config = new HashMap<>();
        config.put("absent_threshold", sysConfigService.getInt("attendance.absent_threshold", 3));
        config.put("absent_score", sysConfigService.getInt("attendance.absent_score", 1));
        config.put("late_threshold", sysConfigService.getInt("attendance.late_threshold", 3));
        config.put("late_score", sysConfigService.getInt("attendance.late_score", 1));
        config.put("early_leave_threshold", sysConfigService.getInt("attendance.early_leave_threshold", 3));
        config.put("early_leave_score", sysConfigService.getInt("attendance.early_leave_score", 1));
        return config;
    }

    @Override
    @Transactional
    public List<Attendance> getByCourseId(Integer courseId) {
        Course course = requireCourse(courseId);
        dataScopeService.requireCourseVisible(courseId);
        LocalDateTime now = LocalDateTime.now();
        LocalDateTime courseStart = LocalDateTime.of(course.getCourseDate(), course.getStartTime());
        LocalDateTime courseEnd = LocalDateTime.of(course.getCourseDate(), course.getEndTime());

        if (!now.isBefore(courseStart)) {
            courseMapper.clearSignStatus(courseId);
            attendanceMapper.batchEndSign(courseId);
        }
        return attendanceMapper.getByCourseId(courseId);
    }

    @Override
    public List<Attendance> getByStudentId(Integer studentId) {
        dataScopeService.requireStudentVisible(studentId);
        return attendanceMapper.getByStudentId(studentId);
    }

    @Override
    public List<Map<String, Object>> getAttendanceRateStatus() {
        boolean restrictScope = !dataScopeService.canViewAllCourses();
        return attendanceMapper.getAttendanceRateStatus(restrictScope,
                dataScopeService.visibleClazzIdsForCourses(), dataScopeService.currentTeacherIdForCourses());
    }

    private Course requireCourse(Integer courseId) {
        if (courseId == null) {
            throw new BusinessException(ErrorCode.BAD_REQUEST, "课程ID不能为空");
        }
        Course course = courseMapper.getById(courseId);
        if (course == null) {
            throw new BusinessException(ErrorCode.NOT_FOUND, "课程不存在");
        }
        return course;
    }

    private void requireSignStarted(Course course) {
        if (course.getSignStartTime() == null) {
            throw new BusinessException(ErrorCode.CONFLICT, "该课程尚未开始签到");
        }
    }

    private void validateSignType(Course course, Integer signType) {
        if (!SignType.isValid(signType)) {
            throw new BusinessException(ErrorCode.BAD_REQUEST, "签到方式不正确");
        }
        if (!Integer.valueOf(SignType.TEACHER_BATCH.getCode()).equals(signType) && !signType.equals(course.getSignType())) {
            throw new BusinessException(ErrorCode.CONFLICT, "签到方式与当前课程签到模式不匹配");
        }
    }

    private Student requireStudentInCourse(Integer studentId, Course course) {
        if (studentId == null) {
            throw new BusinessException(ErrorCode.BAD_REQUEST, "学生ID不能为空");
        }
        Student student = studentMapper.getById(studentId);
        if (student == null) {
            throw new BusinessException(ErrorCode.NOT_FOUND, "学生不存在");
        }
        if (!student.getClazzId().equals(course.getClazzId())) {
            throw new BusinessException(ErrorCode.FORBIDDEN, "该学生不属于本课程班级，无法签到");
        }
        return student;
    }

    private Attendance requireAttendance(Integer courseId, Integer studentId) {
        Attendance attendance = attendanceMapper.getByCourseIdAndStudentId(courseId, studentId);
        if (attendance == null) {
            throw new BusinessException(ErrorCode.NOT_FOUND, "考勤记录不存在");
        }
        return attendance;
    }
}
