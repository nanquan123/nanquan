alter table course
    add column sign_type tinyint null comment 'Current sign mode: 1 teacher batch, 2 QR code, 3 sign code' after status,
    add column sign_code varchar(6) null comment 'Current sign code' after sign_type,
    add column sign_start_time datetime null comment 'Sign start time' after sign_code;
