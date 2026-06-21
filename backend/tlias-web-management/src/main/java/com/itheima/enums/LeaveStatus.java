package com.itheima.enums;

import lombok.Getter;

@Getter
public enum LeaveStatus {
    HEAD_TEACHER_PENDING(0),
    MANAGER_PENDING(1),
    APPROVED(2),
    REJECTED(3);

    private final int code;

    LeaveStatus(int code) {
        this.code = code;
    }

    public static boolean isPending(Integer status) {
        return status != null && (status == HEAD_TEACHER_PENDING.code || status == MANAGER_PENDING.code);
    }
}
