FROM rust:1
WORKDIR /app
# Keep build artifacts inside the container, not the mounted source dir
ENV CARGO_TARGET_DIR=/tmp/target
CMD ["cargo", "run", "--release", "--quiet"]
