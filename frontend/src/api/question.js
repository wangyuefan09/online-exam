import request from '@/utils/request'

export const getQuestionPage = (params) => {
  return request({
    url: '/question/page',
    method: 'get',
    params
  })
}

export const saveQuestion = (data) => {
  return request({
    url: '/question',
    method: 'post',
    data
  })
}

export const updateQuestion = (data) => {
  return request({
    url: '/question',
    method: 'put',
    data
  })
}

export const deleteQuestion = (id) => {
  return request({
    url: `/question/${id}`,
    method: 'delete'
  })
}
