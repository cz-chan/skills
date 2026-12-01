// Splits a text into windows of `size` words that share `overlap` words.
export function chunk(text: string, size = 40, overlap = 8): string[] {
  const words = text.split(/\s+/).filter(Boolean)
  const chunks: string[] = []
  for (let start = 0; start < words.length; start += size - overlap) {
    chunks.push(words.slice(start, start + size).join(' '))
    if (start + size >= words.length) break
  }
  return chunks
}
