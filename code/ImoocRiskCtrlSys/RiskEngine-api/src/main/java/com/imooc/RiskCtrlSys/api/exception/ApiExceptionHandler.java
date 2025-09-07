package com.imooc.RiskCtrlSys.api.exception;

import com.imooc.RiskCtrlSys.commons.exception.custom.RedisException;
import lombok.extern.slf4j.Slf4j;
import org.springframework.web.bind.annotation.ExceptionHandler;
import org.springframework.web.bind.annotation.RestControllerAdvice;

/**
 * author: Imooc
 * description: 全局的异常捕抓 (Api)
 * date: 2023
 */


@RestControllerAdvice
@Slf4j
public class ApiExceptionHandler {

    @ExceptionHandler(value = RedisException.class)
    public void RedisExceptionHandler(RedisException e) {

        //错误处理
        log.error(e.getMessage());
    }
}
