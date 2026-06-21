import request from '@/utils/request'

export const listRolesApi = () => request.get('/rbac/roles')

export const listPermissionsApi = () => request.get('/rbac/permissions')

export const listEmpRolesApi = (empId) => request.get(`/rbac/emps/${empId}/roles`)

export const assignEmpRolesApi = (empId, roleIds) => request.put(`/rbac/emps/${empId}/roles`, { roleIds })

export const listRolePermissionsApi = (roleId) => request.get(`/rbac/roles/${roleId}/permissions`)

export const assignRolePermissionsApi = (roleId, permissionIds) =>
  request.put(`/rbac/roles/${roleId}/permissions`, { permissionIds })
