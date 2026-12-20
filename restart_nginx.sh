#!/bin/bash
# Copy the new React build to the Nginx folder (if it is here) and restart Nginx
DIR="$(cd "$(dirname "$0")" && pwd)"
if [ -d "$DIR/build" ]; then
  mkdir -p /usr/share/nginx/html
  rm -rf /usr/share/nginx/html/*
  cp -r "$DIR/build/." /usr/share/nginx/html/
fi
chmod -R 755 /usr/share/nginx/html
systemctl enable nginx
systemctl restart nginx
