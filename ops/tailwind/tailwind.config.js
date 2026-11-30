// Tailwind 3.4.17 con la configuracion por defecto (la misma que usaba cdn.tailwindcss.com).
// Busca clases en las paginas del sitio, incluido el JavaScript que llevan dentro.
module.exports = {
  content: [__dirname + '/../../frontend/*-index.html'],
  theme: { extend: {} },
  plugins: [],
};
