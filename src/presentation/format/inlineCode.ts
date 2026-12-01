/** Trozos de un texto con `código` en línea; los impares son código. Sin markdown completo. */
export const inlineCodeOf = (text: string) => text.split("`");

/** Texto plano sin backticks, para sitios que no admiten HTML (p. ej. <meta>). */
export const stripInlineCode = (text: string) => text.replaceAll("`", "");
