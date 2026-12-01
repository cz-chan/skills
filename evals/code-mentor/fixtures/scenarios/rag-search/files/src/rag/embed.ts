// Bag-of-words embedder: one position per vocabulary word, value = count.
export function tokens(text: string): string[] {
  return text.toLowerCase().match(/[a-záéíóúñü]+/g) ?? []
}

export function buildVocab(texts: string[]): string[] {
  return [...new Set(texts.flatMap(tokens))].sort()
}

export function embed(text: string, vocab: string[]): number[] {
  const counts = new Map<string, number>()
  for (const t of tokens(text)) counts.set(t, (counts.get(t) ?? 0) + 1)
  return vocab.map((w) => counts.get(w) ?? 0)
}
