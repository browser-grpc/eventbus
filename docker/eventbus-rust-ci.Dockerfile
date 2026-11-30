# EventBus Rust CI — generated. DO NOT EDIT.
# Runs the generated Rust stubs/broker e2e tests
# (gen/rust/tests/eventbus.rs) against the published
# grpc-dc crate.
#   docker build -f docker/eventbus-rust-ci.Dockerfile -t eventbus-rust-ci .
#   docker run --rm eventbus-rust-ci
FROM rust:1-bookworm
WORKDIR /src
COPY gen/rust ./gen/rust
CMD ["bash", "-c", "cd gen/rust && cargo test && cargo run --example eventbus_demo"]
