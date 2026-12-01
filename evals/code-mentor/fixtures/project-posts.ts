export type Post = {
  id: number
  title: string
  body: string
  authorId: number
  createdAt: string
}

export const posts: Post[] = [
  {
    id: 1,
    title: 'Por qué uso Hono',
    body: 'Hono es un framework web pequeño que corre en Node, Bun, Deno y Workers. Sus rutas son funciones que reciben un contexto y devuelven una respuesta.',
    authorId: 1,
    createdAt: '2026-09-01T10:00:00Z',
  },
  {
    id: 2,
    title: 'Postgres en Neon',
    body: 'Neon separa almacenamiento y cómputo. Cada rama de la base de datos es una copia barata para probar migraciones sin tocar producción.',
    authorId: 2,
    createdAt: '2026-09-15T09:30:00Z',
  },
  {
    id: 3,
    title: 'Cachear sin miedo',
    body: 'Una caché guarda una respuesta para no calcularla otra vez. Lo difícil no es guardar: es saber cuándo deja de ser válida.',
    authorId: 1,
    createdAt: '2026-10-02T18:00:00Z',
  },
  {
    id: 4,
    title: 'Embeddings para humanos',
    body: 'Un embedding convierte un texto en una lista de números. Textos con significado parecido acaban con listas parecidas.',
    authorId: 3,
    createdAt: '2026-10-20T12:15:00Z',
  },
]
