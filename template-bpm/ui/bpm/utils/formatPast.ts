export function formatPast2(ms: number): string {
  const day = Math.floor(ms / 86_400_000)
  const hour = Math.floor(ms / 3_600_000 - day * 24)
  const minute = Math.floor(ms / 60_000 - day * 24 * 60 - hour * 60)
  const second = Math.floor(ms / 1_000 - day * 24 * 60 * 60 - hour * 60 * 60 - minute * 60)
  if (day > 0) return `${day} 天${hour} 小时 ${minute} 分钟`
  if (hour > 0) return `${hour} 小时 ${minute} 分钟`
  if (minute > 0) return `${minute} 分钟`
  return `${Math.max(second, 0)} 秒`
}
