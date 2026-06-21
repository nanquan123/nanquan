package com.itheima.enums;

import lombok.Getter;

@Getter
public enum AttendanceStatus {
    UNSIGNED(0),
    NORMAL(1),
    LATE(2),
    EARLY_LEAVE(3),
    ABSENT(4),
    LEAVE(5);

    private final int code;

    AttendanceStatus(int code) {
        this.code = code;
    }

    public static boolean isSignResult(Integer status) {
        return status != null && status >= NORMAL.code && status <= EARLY_LEAVE.code;
    }
}
