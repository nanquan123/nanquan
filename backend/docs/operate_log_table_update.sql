-- 操作日志表增加业务字段
-- operation: 操作类型（新增、删除、修改）
-- category: 操作对象类别（班级、学生、员工、部门）
-- object_name: 对象名称

ALTER TABLE operate_log
    ADD COLUMN operation VARCHAR(10) COMMENT '操作类型：新增、删除、修改' AFTER cost_time;

ALTER TABLE operate_log
    ADD COLUMN category VARCHAR(10) COMMENT '操作对象类别：班级、学生、员工、部门' AFTER operation;

ALTER TABLE operate_log
    ADD COLUMN object_name VARCHAR(100) COMMENT '对象名称' AFTER category;
