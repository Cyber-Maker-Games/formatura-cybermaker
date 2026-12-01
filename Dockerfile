# Formatura Cyber Maker: capa + 4 jogos, tudo estático. No Coolify: Build Pack "Dockerfile", porta 80.
FROM nginx:1.27-alpine
COPY nginx.conf /etc/nginx/conf.d/default.conf
COPY site/ /usr/share/nginx/html/
