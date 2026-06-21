package com.itheima.service;

import com.itheima.pojo.EmpQueryParam;
import com.itheima.pojo.OperateLog;
import com.itheima.pojo.PageResult;

import java.util.List;

public interface OperationLogService {
    PageResult<OperateLog> log(EmpQueryParam empQueryParam);
}
