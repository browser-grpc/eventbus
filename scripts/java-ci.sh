set -euo pipefail
jar=io/github/browser-grpc/grpc-dc/0.60.0/grpc-dc-0.60.0.jar
if [[ -f /runtime/grpc-dc.jar ]]; then
  cp /runtime/grpc-dc.jar /tmp/grpc-dc.jar
elif [[ -d /runtime/grpcdc ]]; then
  mkdir -p /tmp/runtime
  find /runtime/grpcdc -name '*.java' > /tmp/runtime.txt
  javac --release 17 -d /tmp/runtime @/tmp/runtime.txt
  jar cf /tmp/grpc-dc.jar -C /tmp/runtime .
else
  curl -fsSL --retry 2 https://browser-grpc.github.io/grpc-over-datachannels/maven/$jar -o /tmp/grpc-dc.jar ||
    curl -fsSL --retry 2 https://repo1.maven.org/maven2/$jar -o /tmp/grpc-dc.jar
fi
mkdir -p /tmp/classes
find gen/java/grpcdc -name '*.java' > /tmp/srcs.txt
echo gen/java/tests/TestEventBus.java >> /tmp/srcs.txt
javac -cp /tmp/grpc-dc.jar -d /tmp/classes @/tmp/srcs.txt
java -cp /tmp/grpc-dc.jar:/tmp/classes tests.TestEventBus
find gen/java/examples -name '*.java' > /tmp/demo.txt
javac -cp /tmp/grpc-dc.jar:/tmp/classes -d /tmp/classes @/tmp/demo.txt