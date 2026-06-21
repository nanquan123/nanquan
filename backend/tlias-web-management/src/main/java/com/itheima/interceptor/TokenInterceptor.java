package com.itheima.interceptor;

import com.itheima.utils.CurrentHolder;
import com.itheima.utils.JwtUtils;
import io.jsonwebtoken.Claims;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Component;
import org.springframework.web.servlet.HandlerInterceptor;
import org.springframework.web.servlet.ModelAndView;

import java.util.HashSet;
import java.util.List;

@Slf4j
@Component
public class TokenInterceptor implements HandlerInterceptor {

    @Override
    public boolean preHandle(HttpServletRequest request, HttpServletResponse response, Object handler) {
        String token = request.getHeader("token");
        if (token == null || token.isBlank()) {
            response.setStatus(401);
            return false;
        }

        try {
            Claims claims = JwtUtils.parseJWT(token);
            CurrentHolder.setCurrentId(Integer.valueOf(claims.get("id").toString()));
            CurrentHolder.setCurrentName(String.valueOf(claims.get("name")));

            Object job = claims.get("job");
            if (job != null) {
                CurrentHolder.setCurrentJob(Integer.valueOf(job.toString()));
            }
            Object roles = claims.get("roles");
            if (roles instanceof List<?>) {
                CurrentHolder.setCurrentRoles(new HashSet<>(((List<?>) roles).stream().map(String::valueOf).toList()));
            }
            Object permissions = claims.get("permissions");
            if (permissions instanceof List<?>) {
                CurrentHolder.setCurrentPermissions(new HashSet<>(((List<?>) permissions).stream().map(String::valueOf).toList()));
            }
            return true;
        } catch (Exception e) {
            log.info("Token validation failed", e);
            response.setStatus(401);
            return false;
        }
    }

    @Override
    public void postHandle(HttpServletRequest request, HttpServletResponse response, Object handler, ModelAndView modelAndView) {
        CurrentHolder.remove();
        CurrentHolder.remove1();
        CurrentHolder.removeJob();
        CurrentHolder.removeRoles();
        CurrentHolder.removePermissions();
    }
}
