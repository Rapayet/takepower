#!/bin/bash
# Compila frontend/assets/tw-<huella>.css a partir de las paginas de frontend/.
# Hay que volver a correrlo cada vez que una pagina use una clase de Tailwind que antes no usaba
# (si no, esa clase no tendra efecto). Necesita Node.js y acceso a npm.
# Despues: cambiar en las paginas el nombre del archivo en <link rel="stylesheet" href="/assets/tw-....css">.
set -euo pipefail
cd "$(dirname "$0")"
T=$(mktemp); trap 'rm -f "$T"' EXIT
npx --yes tailwindcss@3.4.17 -c tailwind.config.js -i entrada.css -o "$T" 2>/dev/null
# La CDN (por su autoprefixer) agrega -webkit-text-decoration-color en .transition (iOS 16); se replica igual.
A='transform, filter, backdrop-filter, -webkit-backdrop-filter;'
B='transform, filter, backdrop-filter, -webkit-text-decoration-color, -webkit-backdrop-filter;'
[ "$(grep -cF "$A" "$T")" = 1 ] && sed -i "s/$A/$B/" "$T"
H=$(sha256sum < "$T" | cut -c1-12)
mkdir -p ../../frontend/assets
cp "$T" "../../frontend/assets/tw-$H.css"
echo "frontend/assets/tw-$H.css"
