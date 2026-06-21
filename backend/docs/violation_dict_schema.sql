-- 字典数据表
CREATE TABLE IF NOT EXISTS dict_data (
  id INT PRIMARY KEY AUTO_INCREMENT,
  dict_code VARCHAR(50) NOT NULL COMMENT '字典编码',
  dict_label VARCHAR(100) NOT NULL COMMENT '字典标签（显示文字）',
  dict_value INT NOT NULL COMMENT '字典值（对应分值）',
  sort_order INT DEFAULT 0 COMMENT '排序',
  create_time DATETIME DEFAULT NOW(),
  update_time DATETIME DEFAULT NOW(),
  INDEX idx_dict_code (dict_code)
);

-- 插入默认违纪原因字典数据
INSERT INTO dict_data (dict_code, dict_label, dict_value, sort_order) VALUES
('violation_reason', '迟到/早退 1 次', 1, 1),
('violation_reason', '旷课 1 次', 3, 2),
('violation_reason', '课堂纪律差', 1, 3),
('violation_reason', '考试作弊', 5, 4);

-- 学生违纪记录表
CREATE TABLE IF NOT EXISTS student_violation_log (
  id INT PRIMARY KEY AUTO_INCREMENT,
  student_id INT NOT NULL COMMENT '学生ID',
  student_name VARCHAR(50) NOT NULL COMMENT '学生姓名',
  reason VARCHAR(200) NOT NULL COMMENT '违纪原因',
  score INT NOT NULL COMMENT '扣分值',
  create_time DATETIME DEFAULT NOW(),
  INDEX idx_student_id (student_id)
);
