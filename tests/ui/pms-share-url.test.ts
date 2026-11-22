import { describe, expect, it } from 'vitest'
import { createMemoryHistory, createRouter } from 'vue-router'
import { buildKnowledgeShareUrl } from '../../template-pms/ui/pms/kb/document/share-url'

describe('knowledge document share URL', () => {
  for (const [base, expected] of [
    ['/', '/pms/kb/document/share/a%2Fb%20c'],
    ['/app/', '/app/pms/kb/document/share/a%2Fb%20c']
  ]) {
    it(`uses router base ${base} and encodes the share token`, () => {
      const router = createRouter({
        history: createMemoryHistory(base),
        routes: [{ path: '/pms/kb/document/share/:token', component: { render: () => null } }]
      })
      const url = buildKnowledgeShareUrl(router, 'https://example.test', 'a/b c')
      expect(url).toBe(`https://example.test${expected}`)
      expect(router.resolve('/pms/kb/document/share/a%2Fb%20c').params.token).toBe('a/b c')
    })
  }
})
