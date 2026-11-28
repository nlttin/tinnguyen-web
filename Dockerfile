FROM nginx:1.27-alpine

COPY nginx/default.conf.tmpl /etc/nginx/conf.d/default.conf.tmpl
COPY site /usr/share/nginx/html

RUN sed "s/__PORT__/8080/g" /etc/nginx/conf.d/default.conf.tmpl > /etc/nginx/conf.d/default.conf \
    && nginx -t

ENV PORT=8080
EXPOSE 8080

CMD ["/bin/sh", "-c", "sed \"s/__PORT__/${PORT:-8080}/g\" /etc/nginx/conf.d/default.conf.tmpl > /etc/nginx/conf.d/default.conf && exec nginx -g 'daemon off;'"]
