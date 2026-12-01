---
status: in-progress
topic: Semantic search over blog posts (RAG)
concepts: [rag, chunking, embeddings, vectors, cosine-similarity, top-k]
level: junior
mode: guided-feature
updated: 2026-11-20
---

## Agreement

Goal: "ask the blog" endpoint on c12z.io, to learn how RAG works.
You: chunking, embeddings, similarity search, prompt building.
Me (code in the console, you paste it): POST /api/ask route, LLM call, tests.
Done: POST /api/ask {"q":"¿qué es Neon?"} → answer built from the Neon post,
and the 3 retrieved chunks listed in the response.
Solutions: console

    [POST /api/ask] ──q──▶ [embed q] ──▶ [search top-3] ──▶ [prompt] ──▶ [LLM]
          me                 YOU            YOU               YOU          me

## Plan

- [x] 1. Split posts into chunks (`src/rag/chunk.ts`)
- [x] 2. Embed chunks with a local bag-of-words embedder (`src/rag/embed.ts`)
- [ ] 3. Similarity search: rank chunks against the question ← current
- [ ] 4. Build the prompt with the top 3 chunks
- [ ] 5. Route POST /api/ask + LLM call (me), done check

## Current step

Step 3: `search(question, k)` in `src/rag/search.ts`.
Problem: we have one vector per chunk and one for the question, but nothing
says which chunks are "close" to it. "¿qué es Neon?" must bring the Neon chunk
first, not the Hono one.
Why this way: cosine similarity compares direction, not length, so a long chunk
does not win just because it repeats more words. Keyword match was ruled out in
step 2: it misses chunks that use other words for the same idea.
Next: user writes `cosineSimilarity(a, b)`, then `search` sorts chunks by it.

## Log

### 1. Chunking — 2026-11-18

- Did: `chunk(text, size, overlap)` splits each post into word windows.
- Stuck on: chunks with no overlap cut sentences in half, so an idea was split
  across two chunks and neither matched well.
- Solved by: traced a 30-word post with size 10 and overlap 0 vs overlap 3.
- Lesson: a retriever can only return whole chunks, so an idea cut in two is
  half-found twice. Overlap repeats a few words at each border so ideas that
  cross it survive in at least one chunk. Rule: choose size by the length of
  one idea, and overlap by how long a sentence is. If answers miss facts that
  are in the text, check where your chunks cut first.

### 2. Embeddings — 2026-11-20

- Did: `embed(text, vocab)` returns a word-count vector over a shared vocabulary.
- Stuck on: built a separate vocabulary per chunk, so vectors had different
  lengths and positions meant different words.
- Solved by: compared two vectors index by index on paper.
- Lesson: two vectors can only be compared if position i means the same thing
  in both. That is why every text is embedded with the same vocabulary (or the
  same model). Rule: same embedder for documents and questions. If similarity
  numbers look random, check that the vectors have the same length and meaning.

## Where it lives in the repo

- `src/rag/chunk.ts`, `src/rag/embed.ts`, `src/rag/search.ts` (to create)

## Assets

- Pinecone — What is RAG: <url> (unofficial)
