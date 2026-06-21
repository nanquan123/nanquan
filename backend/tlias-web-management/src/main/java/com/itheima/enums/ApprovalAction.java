package com.itheima.enums;

import lombok.Getter;

@Getter
public enum ApprovalAction {
    APPROVE(1),
    REJECT(2);

    private final int code;

    ApprovalAction(int code) {
        this.code = code;
    }

    public static boolean isValid(Integer action) {
        return action != null && (action == APPROVE.code || action == REJECT.code);
    }
}
