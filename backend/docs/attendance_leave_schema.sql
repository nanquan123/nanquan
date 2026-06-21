-- ============================================================
-- 学员考勤与请假管理系统 - 数据库表结构
-- 功能模块：考勤签到 + 请假审批 + 待办通知
-- 关联现有表：student, clazz, emp, student_violation_log
-- ============================================================

-- 1. 课程表
-- 描述：记录每个班级的课程安排，用于考勤签到
CREATE TABLE IF NOT EXISTS course (
  id INT PRIMARY KEY AUTO_INCREMENT,
  name VARCHAR(100) NOT NULL COMMENT '课程名称',
  clazz_id INT NOT NULL COMMENT '授课班级ID',
  teacher_id INT NOT NULL COMMENT '授课教师ID(emp表)',
  course_date DATE NOT NULL COMMENT '上课日期',
  start_time TIME NOT NULL COMMENT '上课时间',
  end_time TIME NOT NULL COMMENT '下课时间',
  room VARCHAR(50) COMMENT '教室',
  status TINYINT DEFAULT 0 COMMENT '课程状态: 0未开始, 1进行中, 2已结束, 3已取消',
  create_time DATETIME DEFAULT NOW(),
  update_time DATETIME DEFAULT NOW(),
  INDEX idx_clazz_id (clazz_id),
  INDEX idx_course_date (course_date),
  INDEX idx_teacher_id (teacher_id)
) COMMENT '课程表';

-- 2. 考勤记录表
-- 描述：记录每个学员每节课的考勤情况
CREATE TABLE IF NOT EXISTS attendance (
  id INT PRIMARY KEY AUTO_INCREMENT,
  course_id INT NOT NULL COMMENT '课程ID',
  student_id INT NOT NULL COMMENT '学员ID',
  sign_type TINYINT DEFAULT 1 COMMENT '签到方式: 1班主任代签, 2扫码签到, 3签到码签到',
  status TINYINT NOT NULL DEFAULT 0 COMMENT '考勤状态: 0未签到, 1正常, 2迟到, 3早退, 4缺勤, 5请假(已审批)',
  sign_time DATETIME COMMENT '签到时间',
  create_time DATETIME DEFAULT NOW(),
  update_time DATETIME DEFAULT NOW(),
  UNIQUE KEY uk_course_student (course_id, student_id),
  INDEX idx_student_id (student_id),
  INDEX idx_status (status)
) COMMENT '考勤记录表';

-- 3. 请假申请表
-- 描述：学员请假申请，支持多级审批流程
CREATE TABLE IF NOT EXISTS leave_request (
  id INT PRIMARY KEY AUTO_INCREMENT,
  student_id INT NOT NULL COMMENT '学员ID',
  reason VARCHAR(500) NOT NULL COMMENT '请假原因',
  start_date DATE NOT NULL COMMENT '请假开始日期',
  end_date DATE NOT NULL COMMENT '请假结束日期',
  days INT NOT NULL COMMENT '请假天数',
  status TINYINT DEFAULT 0 COMMENT '审批状态: 0待班主任审批, 1待主管审批, 2已通过, 3已驳回',
  current_approver_id INT COMMENT '当前待审批人ID(emp表)',
  reject_reason VARCHAR(500) COMMENT '驳回原因',
  create_time DATETIME DEFAULT NOW(),
  update_time DATETIME DEFAULT NOW(),
  INDEX idx_student_id (student_id),
  INDEX idx_status (status),
  INDEX idx_approver (current_approver_id)
) COMMENT '请假申请表';

-- 4. 审批记录表
-- 描述：记录请假审批的每一步操作历史
CREATE TABLE IF NOT EXISTS leave_approval (
  id INT PRIMARY KEY AUTO_INCREMENT,
  leave_id INT NOT NULL COMMENT '请假申请ID',
  approver_id INT NOT NULL COMMENT '审批人ID(emp表)',
  approver_name VARCHAR(50) NOT NULL COMMENT '审批人姓名',
  action TINYINT NOT NULL COMMENT '审批动作: 1通过, 2驳回',
  comment VARCHAR(500) COMMENT '审批意见',
  step TINYINT NOT NULL COMMENT '审批步骤: 1班主任审批, 2主管审批',
  create_time DATETIME DEFAULT NOW(),
  INDEX idx_leave_id (leave_id)
) COMMENT '审批记录表';

-- 5. 待办任务表
-- 描述：系统内待办事项，用于首页展示通知
CREATE TABLE IF NOT EXISTS todo_task (
  id INT PRIMARY KEY AUTO_INCREMENT,
  biz_type VARCHAR(50) NOT NULL COMMENT '业务类型: LEAVE_APPROVAL(请假审批)',
  biz_id INT NOT NULL COMMENT '业务ID(如leave_request.id)',
  title VARCHAR(200) NOT NULL COMMENT '任务标题',
  assignee_id INT NOT NULL COMMENT '负责人ID(emp表)',
  status TINYINT DEFAULT 0 COMMENT '状态: 0待处理, 1已完成',
  create_time DATETIME DEFAULT NOW(),
  update_time DATETIME DEFAULT NOW(),
  INDEX idx_assignee (assignee_id),
  INDEX idx_status (status)
) COMMENT '待办任务表';
