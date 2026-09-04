FROM docker.io/library/postgres:16.15

RUN apt-get update && \
    apt-get install -y --no-install-recommends postgresql-16-cron && \
    apt-get clean && rm -rf /var/lib/apt/lists/*