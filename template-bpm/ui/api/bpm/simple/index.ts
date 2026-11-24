import request from '@/config/axios'

export const updateBpmSimpleModel = async (data: Record<string, unknown>) => {
  return await request.post({
    url: '/bpm/model/simple/update',
    data: data
  })
}

export const getBpmSimpleModel = async (id: number | string) => {
  return await request.get({
    url: '/bpm/model/simple/get?id=' + id
  })
}
