#!/bin/bash

if [ -n "$UPSTREAM_REPO" ]; then
  echo "Cloning Custom Repo from $UPSTREAM_REPO"
  rm -rf ./DQTheFileDonorBot
  git clone "$UPSTREAM_REPO" ./DQTheFileDonorBot
  cd ./DQTheFileDonorBot || exit 1
else
  echo "Using local workspace repository..."
fi

pip3 install -U -r requirements.txt

# Start a lightweight HTTP health-check server on PORT (default 8000) if not already listening
PORT_TO_USE="${PORT:-8000}"
python3 -c "
import socket, threading
from http.server import HTTPServer, BaseHTTPRequestHandler

class HealthHandler(BaseHTTPRequestHandler):
    def do_GET(self):
        self.send_response(200)
        self.end_headers()
        self.wfile.write(b'OK')
    def log_message(self, format, *args):
        pass

s = socket.socket()
if s.connect_ex(('127.0.0.1', $PORT_TO_USE)) != 0:
    s.close()
    HTTPServer(('0.0.0.0', $PORT_TO_USE), HealthHandler).serve_forever()
" &

echo "Starting DQ-The-File-Donor...."
python3 bot.py
