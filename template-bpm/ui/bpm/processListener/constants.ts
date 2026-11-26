/** Execution listener event options supported by Flowable. */
export const BPM_PROCESS_LISTENER_EXECUTION_EVENT_OPTIONS = [
  { label: '开始', value: 'start' },
  { label: '结束', value: 'end' }
]

/** Task listener event options supported by Flowable. */
export const BPM_PROCESS_LISTENER_TASK_EVENT_OPTIONS = [
  { label: '创建', value: 'create' },
  { label: '指派', value: 'assignment' },
  { label: '完成', value: 'complete' },
  { label: '删除', value: 'delete' },
  { label: '更新', value: 'update' },
  { label: '超时', value: 'timeout' }
]
