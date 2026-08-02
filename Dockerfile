FROM nginx:1.27-alpine

EXPOSE 8043

COPY runtime/nginx.client.conf /etc/nginx/conf.d/default.conf
COPY runtime/site/ /usr/share/nginx/html/
