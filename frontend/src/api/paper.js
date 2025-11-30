import request from '@/utils/request'

export const getPaperPage = (params) => {
  return request({
    url: '/paper/page',
    method: 'get',
    params
  })
}

export const getPaperById = (id) => {
  return request({
    url: `/paper/${id}`,
    method: 'get'
  })
}

export const savePaper = (data) => {
  return request({
    url: '/paper',
    method: 'post',
    data
  })
}

export const updatePaper = (data) => {
  return request({
    url: '/paper',
    method: 'put',
    data
  })
}

export const deletePaper = (id) => {
  return request({
    url: `/paper/${id}`,
    method: 'delete'
  })
}

export const updatePaperStatus = (id, status) => {
  return request({
    url: `/paper/${id}/status`,
    method: 'put',
    params: { status }
  })
}
