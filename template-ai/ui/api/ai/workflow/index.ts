import request from '@/config/axios'

export interface AiWorkflowPageReqVO extends PageParam {
  name?: string
  code?: string
  status?: number
  createTime?: [string, string]
}

export interface AiWorkflowSaveReqVO {
  id?: number
  code: string
  name: string
  remark?: string
  graph: string
  status: number
}

export interface AiWorkflowRespVO extends AiWorkflowSaveReqVO {
  id: number
  createTime: string
}

export interface AiWorkflowTestReqVO {
  id?: number
  graph?: string
  params: Record<string, unknown>
}

export const getWorkflowPage = async (params: AiWorkflowPageReqVO) => {
  return await request.get({ url: '/ai/workflow/page', params })
}

export const getWorkflow = async (id: number | string) => {
  return await request.get({ url: '/ai/workflow/get?id=' + id })
}

export const createWorkflow = async (data: AiWorkflowSaveReqVO) => {
  return await request.post({ url: '/ai/workflow/create', data })
}

export const updateWorkflow = async (data: AiWorkflowSaveReqVO) => {
  return await request.put({ url: '/ai/workflow/update', data })
}

export const deleteWorkflow = async (id: number) => {
  return await request.delete({ url: '/ai/workflow/delete?id=' + id })
}

export const testWorkflow = async (data: AiWorkflowTestReqVO) => {
  return await request.post({ url: '/ai/workflow/test', data })
}
