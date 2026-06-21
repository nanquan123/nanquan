import request from '@/utils/request'

// 根据字典编码获取字典列表
export const getDictListApi = (dictCode) => request.get(`/api/dict/list/${dictCode}`)

// 查询所有字典数据
export const getAllDictApi = () => request.get('/api/dict/all')

// 新增字典数据
export const addDictApi = (data) => request.post('/api/dict', data)

// 修改字典数据
export const updateDictApi = (data) => request.put('/api/dict', data)

// 删除字典数据
export const deleteDictApi = (id) => request.delete(`/api/dict/${id}`)
