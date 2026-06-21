import { hasAnyPermission } from '@/utils/auth'

export default {
  mounted(el, binding) {
    const value = binding.value
    const permissions = Array.isArray(value) ? value : [value]
    if (!hasAnyPermission(permissions)) {
      el.parentNode && el.parentNode.removeChild(el)
    }
  }
}
