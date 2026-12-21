FROM nginx:1.29-alpine
ARG DIST_DIR=dist
RUN rm -rf /usr/share/nginx/html/*
COPY ${DIST_DIR}/ /usr/share/nginx/html/
EXPOSE 80
