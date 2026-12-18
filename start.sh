#!/bin/sh
# Liga o jogo online (Godot) e o site (nginx) na porta que o Render manda ($PORT).
envsubst '${PORT}' < /etc/nginx/jogo.conf.template > /etc/nginx/conf.d/jogo.conf
/opt/godot/godot --headless --main-pack /usr/share/nginx/html/index.pck -- --server --cloud &
exec nginx -g 'daemon off;'