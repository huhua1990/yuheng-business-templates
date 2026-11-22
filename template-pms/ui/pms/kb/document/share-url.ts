import type { Router } from 'vue-router'

export function buildKnowledgeShareUrl(router: Router, origin: string, token: string): string {
  const href = router.resolve(`/pms/kb/document/share/${encodeURIComponent(token)}`).href
  return new URL(href, origin).href
}
