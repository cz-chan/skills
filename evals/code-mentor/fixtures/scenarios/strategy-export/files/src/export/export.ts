import type { Post } from '../posts'

export function exportPosts(posts: Post[], format: string): string {
  switch (format) {
    case 'json':
      return JSON.stringify(posts, null, 2)
    case 'csv':
      return ['id,title,createdAt', ...posts.map((p) => `${p.id},"${p.title}",${p.createdAt}`)].join('\n')
    case 'md':
      return posts.map((p) => `## ${p.title}\n\n${p.body}`).join('\n\n')
    default:
      throw new Error(`unknown format: ${format}`)
  }
}
