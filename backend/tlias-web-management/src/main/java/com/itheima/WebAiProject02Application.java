package com.itheima;

import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.boot.web.servlet.ServletComponentScan;

@ServletComponentScan//允许了在在spring boot中注册使用Servlet组件
@SpringBootApplication
public class WebAiProject02Application {

    public static void main(String[] args) {
        SpringApplication.run(WebAiProject02Application.class, args);
    }

}
