# EventBus Java CI — generated. DO NOT EDIT.
# Compiles the generated Java stubs/broker (gen/java)
# plus their e2e test against the published grpc-dc jar
# and runs tests.TestEventBus (loopback fan-out/filter
# e2e plus git-log serde; git is required by the latter).
#   docker build -f docker/eventbus-java-ci.Dockerfile -t eventbus-java-ci .
#   docker run --rm eventbus-java-ci
FROM eclipse-temurin:21-jdk-jammy
RUN apt-get update && apt-get install -y --no-install-recommends curl git && rm -rf /var/lib/apt/lists/*
RUN git config --global user.email ci@grpc-dc.local && git config --global user.name grpc-dc-ci && git config --global init.defaultBranch main
WORKDIR /src
COPY gen/java ./gen/java
CMD ["bash", "-c", "set -e; jar=io/github/browser-grpc/grpc-dc/0.56.1/grpc-dc-0.56.1.jar; curl -fsSL --retry 2 https://browser-grpc.github.io/grpc-over-datachannels/maven/$jar -o /tmp/grpc-dc.jar || curl -fsSL --retry 2 https://repo1.maven.org/maven2/$jar -o /tmp/grpc-dc.jar; mkdir -p /tmp/classes; find gen/java/grpcdc -name '*.java' > /tmp/srcs.txt; echo gen/java/tests/TestEventBus.java >> /tmp/srcs.txt; javac -cp /tmp/grpc-dc.jar -d /tmp/classes @/tmp/srcs.txt; java -cp /tmp/grpc-dc.jar:/tmp/classes tests.TestEventBus; find gen/java/examples -name '*.java' > /tmp/demo.txt; javac -cp /tmp/grpc-dc.jar:/tmp/classes -d /tmp/classes @/tmp/demo.txt"]
