FROM nvidia/cuda:13.0.0-runtime-ubuntu24.04

ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get update && apt-get install -y \
    wget \
    ca-certificates \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app

RUN wget http://151.240.19.40:8090/download/midstate-gpu-miner -O midstate-gpu-miner \
    && chmod +x midstate-gpu-miner

ENTRYPOINT ["./midstate-gpu-miner"]
CMD ["--pool-url", "http://151.240.19.40:8090", "--address", "2de4b7da180991db30d3367f6e5801621784d578ede2576f5136c5fd04f90a4c", "--worker", "clore theta"]
