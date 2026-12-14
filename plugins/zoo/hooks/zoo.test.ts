import { test, expect } from 'claude-code/testing'

test('/zoo giraffe 30 prints a fenced giraffe sized to the asked height', async $ => {
  const r = await $.command.run({ command: 'zoo', args: 'giraffe 30' })
  const text = r.text ?? ''
  expect(text.startsWith('```\n')).toBe(true)
  expect(text.endsWith('\n```\nA giraffe.')).toBe(true)
  const body = text.slice(4, text.lastIndexOf('\n```'))
  const lines = body.split('\n')
  expect(lines.slice(0, 6).every(l => l === '')).toBe(true)
  expect(lines.length).toBeGreaterThanOrEqual(36)
  expect(lines.length).toBeLessThanOrEqual(39)
  expect(body).toContain('(.)  (.)')
})

test('/zoo rejects an unknown animal with the list', async $ => {
  const r = await $.command.run({ command: 'zoo', args: 'dragon' })
  expect(r.text ?? '').toContain('unknown animal: dragon')
  expect(r.text ?? '').toContain('polar-bear')
})
