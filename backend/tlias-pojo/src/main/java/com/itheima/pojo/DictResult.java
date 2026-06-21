package com.itheima.pojo;

public class DictResult<T> {
    private int code;
    private String msg;
    private T data;

    public static <T> DictResult<T> success(T data) {
        DictResult<T> r = new DictResult<>();
        r.setCode(200);
        r.setMsg("success");
        r.setData(data);
        return r;
    }

    public static <T> DictResult<T> error(int code, String msg) {
        DictResult<T> r = new DictResult<>();
        r.setCode(code);
        r.setMsg(msg);
        r.setData(null);
        return r;
    }

    public int getCode() {
        return code;
    }

    public void setCode(int code) {
        this.code = code;
    }

    public String getMsg() {
        return msg;
    }

    public void setMsg(String msg) {
        this.msg = msg;
    }

    public T getData() {
        return data;
    }

    public void setData(T data) {
        this.data = data;
    }
}
