package com.itheima.service;

import com.itheima.pojo.Permission;
import com.itheima.pojo.Role;

import java.util.List;

public interface RbacService {

    List<Role> listRoles();

    List<Permission> listPermissions();

    List<Role> listRolesByEmpId(Integer empId);

    List<String> listRoleCodesByEmpId(Integer empId);

    List<String> listPermissionCodesByEmpId(Integer empId);

    List<Permission> listPermissionsByRoleId(Integer roleId);

    void assignRoles(Integer empId, List<Integer> roleIds);

    void assignRolePermissions(Integer roleId, List<Integer> permissionIds);
}
