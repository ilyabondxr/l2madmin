FROM python:3.13-alpine
WORKDIR /app
COPY index.html /app/index.html
RUN adduser -D -u 10001 app
USER app
EXPOSE 8080
CMD ["sh", "-c", "exec python -m http.server ${PORT:-8080} --bind 0.0.0.0 --directory /app"]
