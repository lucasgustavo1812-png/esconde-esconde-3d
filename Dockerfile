# Servidor do Esconde-Esconde 3D na nuvem (Render, plano grátis).
# nginx = site do jogo (pasta web) + repassa /ws pro jogo online (Godot sem tela, porta 9080).
FROM nginx:stable
RUN apt-get update && apt-get install -y --no-install-recommends curl unzip ca-certificates gettext-base \
 && rm -rf /var/lib/apt/lists/*
RUN curl -L -o /tmp/godot.zip https://github.com/godotengine/godot/releases/download/4.8-stable/Godot_v4.8-stable_linux.x86_64.zip \
 && unzip /tmp/godot.zip -d /opt/godot && mv /opt/godot/Godot_v4.8-stable_linux.x86_64 /opt/godot/godot \
 && chmod +x /opt/godot/godot && rm /tmp/godot.zip
COPY web /usr/share/nginx/html
RUN cd /usr/share/nginx/html && gunzip index.wasm.gz && cat index.pck.part1 index.pck.part2 > index.pck && rm index.pck.part1 index.pck.part2
COPY nginx.conf.template /etc/nginx/jogo.conf.template
COPY start.sh /start.sh
RUN chmod +x /start.sh && rm -f /etc/nginx/conf.d/default.conf
ENV PORT=10000
EXPOSE 10000
CMD ["/start.sh"]