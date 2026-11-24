import request from '@/config/axios'

export interface ProcessDefinitionPageParams extends PageParam {
  [key: string]: unknown
  name?: string
  key?: string | null | (string | null)[]
  category?: string
  suspensionState?: number
}

export const getProcessDefinition = async (id?: string, key?: string) => {
  return await request.get({
    url: '/bpm/process-definition/get',
    params: { id, key }
  })
}

export const getProcessDefinitionPage = async (params: ProcessDefinitionPageParams) => {
  return await request.get({
    url: '/bpm/process-definition/page',
    params
  })
}

export const getProcessDefinitionList = async (params: ProcessDefinitionPageParams) => {
  return await request.get({
    url: '/bpm/process-definition/list',
    params
  })
}

export const getSimpleProcessDefinitionList = async () => {
  return await request.get({
    url: '/bpm/process-definition/simple-list'
  })
}
