---
status: done
topic: Qué son los embeddings
concepts: [embeddings, vectors, semantic-similarity]
level: trainee
mode: explain
updated: 2026-10-12
---

## Summary

Un embedding convierte un texto en una lista de números. Practicó en consola
comparando tres frases a mano con vectores de 3 dimensiones. Pregunta final
tipo test: acertó.

## Log

### 1. Embeddings básicos — 2026-10-12

- Did: calculó a mano qué frase se parecía más a "me gusta el café" con
  vectores de juguete.
- Stuck on: pensaba que dos frases con las mismas palabras siempre tienen el
  mismo embedding, aunque el orden cambie el significado.
- Solved by: se compararon "el perro muerde al hombre" y "el hombre muerde al
  perro".
- Lesson: un embedding representa el significado, no solo las palabras. Por
  eso frases con distintas palabras pueden quedar cerca, y frases con las
  mismas palabras pueden quedar lejos. Si una búsqueda devuelve resultados con
  las palabras correctas pero el sentido equivocado, el problema es que buscas
  por palabras, no por significado.

## Assets

- OpenAI — Embeddings guide: <url> (official)
