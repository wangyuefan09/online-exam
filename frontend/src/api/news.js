import request from '@/utils/request'

export const getNewsList = (params) => {
  return request({
    url: '/news/list',
    method: 'get',
    params
  })
}

export const getNewsPage = (params) => {
  return request({
    url: '/news/page',
    method: 'get',
    params
  })
}

export const getNewsById = (id) => {
  return request({
    url: `/news/${id}`,
    method: 'get'
  })
}

export const saveNews = (data) => {
  return request({
    url: '/news',
    method: 'post',
    data
  })
}

export const updateNews = (data) => {
  return request({
    url: '/news',
    method: 'put',
    data
  })
}

export const deleteNews = (id) => {
  return request({
    url: `/news/${id}`,
    method: 'delete'
  })
}
