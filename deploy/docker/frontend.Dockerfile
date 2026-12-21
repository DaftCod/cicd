# Контекст сборки: frontend/ ; статика уже собрана на стадии compile (react-scripts build → build/)
# Конфигурацию nginx для Kubernetes монтирует Helm-чарт (ConfigMap поверх conf.d/default.conf)
FROM nginx:1.28-alpine
ARG DIST_DIR=build
RUN rm -rf /usr/share/nginx/html/*
COPY ${DIST_DIR}/ /usr/share/nginx/html/
EXPOSE 80
