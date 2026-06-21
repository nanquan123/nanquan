package com.itheima.mapper;

import com.itheima.pojo.Permission;
import com.itheima.pojo.Role;
import org.apache.ibatis.annotations.*;

import java.util.List;

@Mapper
public interface RbacMapper {

    @Select("select id, role_code roleCode, role_name roleName, description, status from role where status = 1 order by id")
    List<Role> listRoles();

    @Select("select id, permission_code permissionCode, permission_name permissionName, module, description, status from permission where status = 1 order by id")
    List<Permission> listPermissions();

    @Select("select p.id, p.permission_code permissionCode, p.permission_name permissionName, p.module, p.description, p.status " +
            "from permission p join role_permission rp on p.id = rp.permission_id " +
            "where rp.role_id = #{roleId} and p.status = 1 order by p.id")
    List<Permission> listPermissionsByRoleId(Integer roleId);

    @Select("select r.id, r.role_code roleCode, r.role_name roleName, r.description, r.status " +
            "from role r join emp_role er on r.id = er.role_id where er.emp_id = #{empId} and r.status = 1")
    List<Role> listRolesByEmpId(Integer empId);

    @Select("select r.role_code from role r join emp_role er on r.id = er.role_id where er.emp_id = #{empId} and r.status = 1")
    List<String> listRoleCodesByEmpId(Integer empId);

    @Select("select distinct p.permission_code from permission p " +
            "join role_permission rp on p.id = rp.permission_id " +
            "join emp_role er on rp.role_id = er.role_id " +
            "where er.emp_id = #{empId} and p.status = 1")
    List<String> listPermissionCodesByEmpId(Integer empId);

    @Select("select id from role where role_code = #{roleCode} and status = 1 limit 1")
    Integer getRoleIdByCode(String roleCode);

    @Select({
            "<script>",
            "select role_code from role where id in",
            "<foreach collection='roleIds' item='roleId' separator=',' open='(' close=')'>",
            "#{roleId}",
            "</foreach>",
            "</script>"
    })
    List<String> listRoleCodesByIds(@Param("roleIds") List<Integer> roleIds);

    @Delete("delete from role_permission where role_id = #{roleId}")
    void deleteRolePermissions(Integer roleId);

    @Insert("<script>" +
            "insert into role_permission(role_id, permission_id) values " +
            "<foreach collection='permissionIds' item='permissionId' separator=','>" +
            "(#{roleId}, #{permissionId})" +
            "</foreach>" +
            "</script>")
    void insertRolePermissions(@Param("roleId") Integer roleId, @Param("permissionIds") List<Integer> permissionIds);

    @Delete("delete from emp_role where emp_id = #{empId}")
    void deleteEmpRoles(Integer empId);

    @Insert("<script>" +
            "insert into emp_role(emp_id, role_id) values " +
            "<foreach collection='roleIds' item='roleId' separator=','>" +
            "(#{empId}, #{roleId})" +
            "</foreach>" +
            "</script>")
    void insertEmpRoles(@Param("empId") Integer empId, @Param("roleIds") List<Integer> roleIds);
}
