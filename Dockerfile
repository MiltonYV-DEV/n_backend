# stage 1
FROM rust:1.83-slim-bookworm as builder

WORKDIR /app

# intalar dependencias
RUN apt-get update && apt-get install -y pkg-config libssl-dev && rm -rf /var/lib/apt/lists/*

# copiar codigo
COPY . .


# armar
RUN cargo build --release

# STAGE 2
FROM debian:bookworm-slim

# instalar dependencias
RUN apt-get update && apt-get install -y openssl ca-certificates && rm -rf /var/lib/apt/lists/*

# copiar los binarios
COPY --from=builder /app/target/release/netflix_backend /usr/local/bin/app

# copiar video
# COPY assets ./assets

# exponer en puerto 8080
ENV PORT=8080
EXPOSE 8080

CMD ["app"]
