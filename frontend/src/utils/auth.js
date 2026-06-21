export const getLoginUser = () => {
  const userText = localStorage.getItem('loginUser')
  if (!userText) return null
  try {
    return JSON.parse(userText)
  } catch (error) {
    localStorage.removeItem('loginUser')
    return null
  }
}

export const getPermissions = () => {
  const user = getLoginUser()
  return Array.isArray(user?.permissions) ? user.permissions : []
}

export const getRoles = () => {
  const user = getLoginUser()
  return Array.isArray(user?.roles) ? user.roles : []
}

export const hasPermission = (permission) => {
  if (!permission) return true
  return getPermissions().includes(permission)
}

export const hasAnyPermission = (permissions) => {
  if (!permissions || permissions.length === 0) return true
  const ownedPermissions = getPermissions()
  return permissions.some((permission) => ownedPermissions.includes(permission))
}

export const hasAllPermissions = (permissions) => {
  if (!permissions || permissions.length === 0) return true
  const ownedPermissions = getPermissions()
  return permissions.every((permission) => ownedPermissions.includes(permission))
}
