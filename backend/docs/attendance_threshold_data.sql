insert into sys_config(config_key, config_value, description)
values
    ('attendance.absent_threshold', '3', '缺勤累计多少次触发扣分'),
    ('attendance.absent_score', '1', '缺勤触发后每次扣分'),
    ('attendance.late_threshold', '3', '迟到累计多少次触发扣分'),
    ('attendance.late_score', '1', '迟到触发后每次扣分'),
    ('attendance.early_leave_threshold', '3', '早退累计多少次触发扣分'),
    ('attendance.early_leave_score', '1', '早退触发后每次扣分')
on duplicate key update
    config_value = values(config_value),
    description = values(description),
    update_time = now();
