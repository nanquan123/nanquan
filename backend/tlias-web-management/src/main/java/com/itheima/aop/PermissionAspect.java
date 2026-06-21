package com.itheima.aop;

import com.itheima.anno.RequirePermission;
import com.itheima.enums.ErrorCode;
import com.itheima.exception.BusinessException;
import com.itheima.utils.CurrentHolder;
import org.aspectj.lang.annotation.Aspect;
import org.aspectj.lang.annotation.Before;
import org.springframework.stereotype.Component;

import java.util.Set;

@Aspect
@Component
public class PermissionAspect {

    @Before("@annotation(requirePermission)")
    public void checkPermission(RequirePermission requirePermission) {
        String[] required = requirePermission.value();
        if (required == null || required.length == 0) {
            return;
        }
        Set<String> owned = CurrentHolder.getCurrentPermissions();
        for (String permission : required) {
            if (owned.contains(permission)) {
                return;
            }
        }
        throw new BusinessException(ErrorCode.FORBIDDEN, "No permission");
    }
}
