FROM ubuntu 

WORKDIR /app

COPY . . 

RUN apt update

RUN apt install -y python3 python3-pip python3-venv
RUN apt update && apt install -y redis-server
# Create and activate virtual environment
RUN python3 -m venv /opt/venv
ENV PATH="/opt/venv/bin:$PATH"

# Install Python dependencies inside venv
RUN pip install --no-cache-dir tornado redis

ENV ENVIRONMENT=DEV
ENV HOST=localhost
ENV PORT=8000
ENV REDIS_HOST=localhost
ENV REDIS_PORT=6379
ENV REDIS_DB=0


CMD redis-server --daemonize yes && python3 hello.py

