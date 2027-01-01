# EventBus Java CI — generated. DO NOT EDIT.
# Compiles the generated Java stubs/broker (gen/java)
# against a mounted runtime or the published grpc-dc jar
# and runs tests.TestEventBus (loopback fan-out/filter
# e2e plus git-log serde; git is required by the latter).
#   docker build -f docker/eventbus-java-ci.Dockerfile -t eventbus-java-ci .
#   docker run --rm eventbus-java-ci
FROM eclipse-temurin:21-jdk-jammy
RUN apt-get update && apt-get install -y --no-install-recommends curl git && rm -rf /var/lib/apt/lists/*
RUN git config --global user.email ci@grpc-dc.local && git config --global user.name grpc-dc-ci && git config --global init.defaultBranch main
WORKDIR /src
COPY gen/java ./gen/java
COPY scripts/java-ci.sh ./scripts/java-ci.sh
CMD ["bash", "scripts/java-ci.sh"]
