package com.itheima.service.impl;

import com.itheima.enums.ErrorCode;
import com.itheima.exception.BusinessException;
import com.itheima.service.PermissionService;
import com.itheima.utils.CurrentHolder;
import org.springframework.stereotype.Service;

import java.util.Set;

@Service
public class PermissionServiceImpl implements PermissionService {

    @Override
    public void requirePermission(String permission) {
        Set<String> permissions = CurrentHolder.getCurrentPermissions();
        if (permissions.contains(permission)) {
            return;
        }
        throw new BusinessException(ErrorCode.FORBIDDEN, "No permission");
    }
}
