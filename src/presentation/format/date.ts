const absolute = new Intl.DateTimeFormat("en-US", { dateStyle: "medium", timeZone: "UTC" });

/** Único formato de fecha del sitio: "nov 6, 2026". Absoluta: en un sitio estático una fecha relativa quedaría congelada al hacer el build. */
export const formatDate = (date: Date) => absolute.format(date).toLowerCase();
