package com.itheima.controller;

import com.itheima.anno.RequirePermission;
import com.itheima.pojo.EmpQueryParam;
import com.itheima.pojo.OperateLog;
import com.itheima.pojo.PageResult;
import com.itheima.pojo.Result;
import com.itheima.service.OperateLogService;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RestController;

@Slf4j
@RestController
public class LogController {
    @Autowired
    private OperateLogService operateLogService;

    @GetMapping("/log/page")
    @RequirePermission("log:view")
    public Result log(EmpQueryParam empQueryParam){
        log.info("日志查询");
        PageResult<OperateLog> operateLogs = operateLogService.log(empQueryParam);
        return Result.success(operateLogs);
    }
}
