package com.itheima.controller;

import com.itheima.pojo.Result;
import com.itheima.service.RbacService;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.Map;

@Slf4j
@RestController
@RequestMapping("/rbac")
public class RbacController {

    @Autowired
    private RbacService rbacService;

    @GetMapping("/roles")
    public Result listRoles() {
        return Result.success(rbacService.listRoles());
    }

    @GetMapping("/permissions")
    public Result listPermissions() {
        return Result.success(rbacService.listPermissions());
    }

    @GetMapping("/emps/{empId}/roles")
    public Result listEmpRoles(@PathVariable Integer empId) {
        return Result.success(rbacService.listRolesByEmpId(empId));
    }

    @PutMapping("/emps/{empId}/roles")
    public Result assignEmpRoles(@PathVariable Integer empId, @RequestBody Map<String, List<Integer>> body) {
        rbacService.assignRoles(empId, body.get("roleIds"));
        return Result.success();
    }

    @GetMapping("/roles/{roleId}/permissions")
    public Result listRolePermissions(@PathVariable Integer roleId) {
        return Result.success(rbacService.listPermissionsByRoleId(roleId));
    }

    @PutMapping("/roles/{roleId}/permissions")
    public Result assignRolePermissions(@PathVariable Integer roleId, @RequestBody Map<String, List<Integer>> body) {
        rbacService.assignRolePermissions(roleId, body.get("permissionIds"));
        return Result.success();
    }
}
