package com.itheima.exception;

import com.itheima.enums.ErrorCode;
import com.itheima.pojo.Result;
import jakarta.validation.ConstraintViolationException;
import lombok.extern.slf4j.Slf4j;
import org.springframework.dao.DuplicateKeyException;
import org.springframework.http.converter.HttpMessageNotReadableException;
import org.springframework.validation.BindException;
import org.springframework.web.bind.MethodArgumentNotValidException;
import org.springframework.web.bind.annotation.ExceptionHandler;
import org.springframework.web.bind.annotation.RestControllerAdvice;

import java.util.stream.Collectors;

@Slf4j
@RestControllerAdvice
public class GlobalExceptionHandler {

    @ExceptionHandler(BusinessException.class)
    public Result businessError(BusinessException e) {
        log.warn("Business exception: {}", e.getMessage());
        return Result.error(e.getErrorCode().getCode(), e.getMessage());
    }

    @ExceptionHandler(DuplicateKeyException.class)
    public Result duplicateKeyError(DuplicateKeyException e) {
        log.warn("Duplicate key: {}", e.getMessage());
        return Result.error(ErrorCode.CONFLICT.getCode(), "数据已存在，请检查唯一字段");
    }

    @ExceptionHandler(MethodArgumentNotValidException.class)
    public Result validError(MethodArgumentNotValidException e) {
        String message = e.getBindingResult().getFieldErrors().stream()
                .map(error -> error.getField() + error.getDefaultMessage())
                .collect(Collectors.joining("; "));
        return Result.error(ErrorCode.BAD_REQUEST.getCode(), message);
    }

    @ExceptionHandler(BindException.class)
    public Result bindError(BindException e) {
        String message = e.getFieldErrors().stream()
                .map(error -> error.getField() + error.getDefaultMessage())
                .collect(Collectors.joining("; "));
        return Result.error(ErrorCode.BAD_REQUEST.getCode(), message);
    }

    @ExceptionHandler({ConstraintViolationException.class, HttpMessageNotReadableException.class})
    public Result requestError(Exception e) {
        log.warn("Request parameter error: {}", e.getMessage());
        return Result.error(ErrorCode.BAD_REQUEST.getCode(), "请求参数错误，请检查后重试");
    }

    @ExceptionHandler(Exception.class)
    public Result systemError(Exception e) {
        log.error("System error: {}", e.getMessage(), e);
        return Result.error(ErrorCode.INTERNAL_ERROR.getCode(), "服务器内部错误，请联系管理员");
    }
}
