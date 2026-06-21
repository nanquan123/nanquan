package com.itheima.filter;

import com.itheima.utils.JwtUtils;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebFilter;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import lombok.extern.slf4j.Slf4j;

import java.io.IOException;
@Slf4j
//@WebFilter(urlPatterns = "/*")
public class TokenFilter implements Filter {
    // 初始化方法，拦截到请求前执行，只执行一次
    @Override
    public void init(FilterConfig filterConfig) throws ServletException {
        Filter.super.init(filterConfig);
    }
    //拦截到请求后，执行此方法，可以多次执行
    @Override
    public void doFilter(ServletRequest servletRequest, ServletResponse servletResponse, FilterChain filterChain) throws IOException, ServletException {
        HttpServletRequest request=(HttpServletRequest) servletRequest;
        HttpServletResponse response=(HttpServletResponse) servletResponse;
        String path=request.getRequestURI();
        //登录接口不需要token验证，放行
        if (path.contains("login")){
            filterChain.doFilter(request,response);
            return;
        }
        //获取请求头中的token
        String token=request.getHeader("token");
        if (token !=null){
            try {
                JwtUtils.parseJWT(token);
            } catch (Exception e) {
                log.info("token验证失败,响应401");
                response.setStatus(401);
                return;
            }
            log.info("token验证成功");
            filterChain.doFilter(request,response);
        }else{
            log.info("token验证失败,响应401");
            response.setStatus(401);
        }
    }
    // 销毁方法，拦截到请求后执行，只执行一次
    @Override
    public void destroy() {
        Filter.super.destroy();
    }
}
