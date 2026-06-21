package com.itheima.enums;

import lombok.Getter;

@Getter
public enum SignType {
    TEACHER_BATCH(1),
    QR_CODE(2),
    SIGN_CODE(3);

    private final int code;

    SignType(int code) {
        this.code = code;
    }

    public static boolean isValid(Integer signType) {
        return signType != null && signType >= TEACHER_BATCH.code && signType <= SIGN_CODE.code;
    }
}
