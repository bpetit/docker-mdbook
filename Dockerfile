# syntax=docker/dockerfile:1
FROM rust:1.91.1-slim-bookworm AS builder

RUN rm -f /etc/apt/apt.conf.d/docker-clean
RUN echo 'Binary::apt::APT::Keep-Downloaded-Packages "true";' > /etc/apt/apt.conf.d/keep-cache
    
RUN cargo install mdbook

FROM debian:bookworm-slim

COPY --from=builder /usr/local/cargo/bin/mdbook /usr/bin/mdbook
