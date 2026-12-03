# Event bus over gRPC

A publish/subscribe event bus defined as one gRPC service,
`grpcdc.events.v1.EventBus` (see [EVENTBUS.md](EVENTBUS.md)),
with the broker and clients **generated in every language** —
browser and native — by [grpc-over-datachannels](https://github.com/browser-grpc/grpc-over-datachannels).
Publishers attach typed routing tags; subscribers declare a
containment filter; the broker assigns global sequence
numbers. A git-backed broker variant persists the log.

This repository is a generated export (version v0.51.0).


## Support

If this project saves you time, Bitcoin tips help keep it maintained — gratefully accepted at [bc1qxmuahw98un4e5j84we4yptxncsy83c4pcx3dln](bitcoin:bc1qxmuahw98un4e5j84we4yptxncsy83c4pcx3dln).

## Run the demo

```sh
docker run --rm ghcr.io/browser-grpc/eventbus-demo:latest
```

Or here, no install (stdlib only):

```sh
python3 python/examples/eventbus_demo.py
node js/examples/eventbus_demo.js
```

## Layout

- `proto/events.proto` — the schema (source of truth).
- `python/`, `js/` — complete dependency-free runtimes with
  the generated broker, clients, demos, and tests.
- `gen/<lang>/` — generated EventBus stubs, brokers, demos,
  and tests for the other fourteen languages; drop them into
  the matching runtime tree of the main repo. Two of them are
  runnable in place (below).

## Tests

```sh
docker build -f docker/eventbus-ci.Dockerfile -t eventbus-ci .
docker run --rm eventbus-ci            # Python + JavaScript suites and demos
docker build -f docker/eventbus-rust-ci.Dockerfile -t eventbus-rust-ci .
docker run --rm eventbus-rust-ci      # gen/rust cargo test + demo (vs published grpc-dc)
docker build -f docker/eventbus-java-ci.Dockerfile -t eventbus-java-ci .
docker run --rm eventbus-java-ci      # gen/java compile + tests.TestEventBus (vs published jar)
```

The remaining `gen/<lang>/` languages run their EventBus
suites in the main grpc-over-datachannels repo, where their
full runtime trees live.

GitHub Actions runs the same image on every push. Background:
[A generated event bus](https://c100k.blogspot.com/2026/10/a-generated-event-bus-publishsubscribe.html).
