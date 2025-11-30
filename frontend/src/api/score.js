import request from '@/utils/request'

export const getScorePage = (params) => {
  return request({
    url: '/score/page',
    method: 'get',
    params
  })
}

export const getScoreById = (id) => {
  return request({
    url: `/score/${id}`,
    method: 'get'
  })
}

export const saveScore = (data) => {
  return request({
    url: '/score',
    method: 'post',
    data
  })
}

export const deleteScore = (id) => {
  return request({
    url: `/score/${id}`,
    method: 'delete'
  })
}
