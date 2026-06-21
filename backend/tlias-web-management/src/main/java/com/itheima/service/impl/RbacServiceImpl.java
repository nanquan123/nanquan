package com.itheima.service.impl;

import com.itheima.mapper.RbacMapper;
import com.itheima.pojo.Permission;
import com.itheima.pojo.Role;
import com.itheima.service.RbacService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

@Service
public class RbacServiceImpl implements RbacService {

    @Autowired
    private RbacMapper rbacMapper;

    @Override
    public List<Role> listRoles() {
        return rbacMapper.listRoles();
    }

    @Override
    public List<Permission> listPermissions() {
        return rbacMapper.listPermissions();
    }

    @Override
    public List<Role> listRolesByEmpId(Integer empId) {
        return rbacMapper.listRolesByEmpId(empId);
    }

    @Override
    public List<String> listRoleCodesByEmpId(Integer empId) {
        return rbacMapper.listRoleCodesByEmpId(empId);
    }

    @Override
    public List<String> listPermissionCodesByEmpId(Integer empId) {
        return rbacMapper.listPermissionCodesByEmpId(empId);
    }

    @Override
    public List<Permission> listPermissionsByRoleId(Integer roleId) {
        return rbacMapper.listPermissionsByRoleId(roleId);
    }

    @Override
    @Transactional
    public void assignRoles(Integer empId, List<Integer> roleIds) {
        rbacMapper.deleteEmpRoles(empId);
        if (roleIds != null && !roleIds.isEmpty()) {
            rbacMapper.insertEmpRoles(empId, roleIds);
        }
    }

    @Override
    @Transactional
    public void assignRolePermissions(Integer roleId, List<Integer> permissionIds) {
        rbacMapper.deleteRolePermissions(roleId);
        if (permissionIds != null && !permissionIds.isEmpty()) {
            rbacMapper.insertRolePermissions(roleId, permissionIds);
        }
    }
}
