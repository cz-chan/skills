import type { Post } from '../posts'

export interface ExportFormat {
  contentType: string
  render(posts: Post[]): string
}
