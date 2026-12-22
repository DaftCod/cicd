FROM nginx:1.28-alpine
ARG DIST_DIR=build
RUN rm -rf /usr/share/nginx/html/*
COPY ${DIST_DIR}/ /usr/share/nginx/html/
EXPOSE 80
