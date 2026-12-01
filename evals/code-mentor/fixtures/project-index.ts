import { Hono } from 'hono'
import { posts } from './posts'

const app = new Hono()

app.get('/', (c) => c.text('c12z blog'))

app.get('/api/posts', (c) => c.json(posts))

app.get('/api/posts/:id', (c) => {
  const post = posts.find((p) => p.id === Number(c.req.param('id')))
  return post ? c.json(post) : c.notFound()
})

export default app
