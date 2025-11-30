import request from '@/utils/request'

/**
 * 分页查询考试统计
 */
export const getStatisticsPage = (params) => {
  return request({
    url: '/statistics/page',
    method: 'get',
    params
  })
}

/**
 * 获取统计列表（不分页）
 */
export const getStatisticsList = (params) => {
  return request({
    url: '/statistics/list',
    method: 'get',
    params
  })
}

/**
 * 根据ID获取统计详情
 */
export const getStatisticsById = (id) => {
  return request({
    url: `/statistics/${id}`,
    method: 'get'
  })
}

/**
 * 新增统计数据
 */
export const saveStatistics = (data) => {
  return request({
    url: '/statistics',
    method: 'post',
    data
  })
}

/**
 * 更新统计数据
 */
export const updateStatistics = (data) => {
  return request({
    url: '/statistics',
    method: 'put',
    data
  })
}

/**
 * 删除统计数据
 */
export const deleteStatistics = (id) => {
  return request({
    url: `/statistics/${id}`,
    method: 'delete'
  })
}

/**
 * 按科目统计
 */
export const getStatisticsBySubject = (subject) => {
  return request({
    url: '/statistics/by-subject',
    method: 'get',
    params: { subject }
  })
}

/**
 * 按试卷统计
 */
export const getStatisticsByPaper = (paper) => {
  return request({
    url: '/statistics/by-paper',
    method: 'get',
    params: { paper }
  })
}

/**
 * 批量删除
 */
export const deleteBatchStatistics = (ids) => {
  return request({
    url: '/statistics/batch',
    method: 'delete',
    data: ids
  })
}
