#!/bin/bash
# Fix file permissions and restart Nginx so the new build is served
chmod -R 755 /usr/share/nginx/html
systemctl enable nginx
systemctl restart nginx
