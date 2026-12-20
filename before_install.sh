#!/bin/bash
# Remove the old website files before CodeDeploy copies the new build
mkdir -p /usr/share/nginx/html
rm -rf /usr/share/nginx/html/*
