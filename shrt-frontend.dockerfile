FROM rust:1.101 as builder
RUN rustup target add wasm32-unknown-unknown && \
     cargo install trunk --locked
WORKDIR /usr/src/shrt
COPY . .
WORKDIR /usr/src/shrt/shrt-frontend
ENV SHRT_API_URL=/api
RUN trunk build --release

FROM nginx:1.31
COPY --from=builder /usr/src/shrt/shrt-frontend/dist /usr/share/nginx/html
