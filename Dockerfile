FROM python:3.10-slim-bookworm

RUN apt-get update && apt-get install -y --no-install-recommends git && rm -rf /var/lib/apt/lists/*
COPY requirements.txt /requirements.txt

RUN pip3 install --no-cache-dir -U pip && pip3 install --no-cache-dir -U -r requirements.txt
RUN mkdir /DQ-The-File-Donor
WORKDIR /DQ-The-File-Donor
COPY start.sh /start.sh
CMD ["/bin/bash", "/start.sh"]
