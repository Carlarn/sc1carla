#!/bin/bash

# Preguntamos los colores al usuario
read -p "Introduce el color de fondo (body) en inglés (ej. red, blue): " COLOR_FONDO
read -p "Introduce el color del título (h1) en inglés: " COLOR_TITULO
read -p "Introduce el color del texto (p) en inglés: " COLOR_TEXTO

# Generamos el index.html
cat > index.html <<EOF
<!DOCTYPE html>
<html>
<head>
<title>Mi Web Dockerizada</title>
<style>
  body { background-color: $COLOR_FONDO; }
  h1 { color: $COLOR_TITULO; }
  p { color: $COLOR_TEXTO; }
</style>
</head>
<body>
  <h1>Bienvenido a mi Web</h1>
  <p>Esta es una pagina generada automaticamente.</p>
</body>
</html>
EOF

echo "Archivo index.html generado correctamente."
