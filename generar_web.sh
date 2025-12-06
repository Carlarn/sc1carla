#!/bin/bash

# Leemos el fichero config.txt
# Asignamos la línea 1 a FONDO, la 2 a TITULO, la 3 a TEXTO
COLOR_FONDO=$(sed -n '1p' config.txt)
COLOR_TITULO=$(sed -n '2p' config.txt)
COLOR_TEXTO=$(sed -n '3p' config.txt)

# Generamos el index.html con la nueva imagen
cat > index.html <<EOF
<!DOCTYPE html>
<html>
<head>
<title>Web desde Fichero</title>
<style>
  body { background-color: $COLOR_FONDO; }
  h1 { color: $COLOR_TITULO; }
  p { color: $COLOR_TEXTO; }
</style>
</head>
<body>
  <h1>Bienvenido a mi Web v2</h1>
  <p>Esta pagina ha leido los colores de un fichero.</p>
  <br>
  <img src="foto.jpg" alt="Imagen aleatoria">
</body>
</html>
EOF

echo "Web regenerada leyendo config.txt y añadiendo imagen."
