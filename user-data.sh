#!/bin/bash

set -euxo pipefail

dnf install -y nginx

printf '<h1>Terraform AWS practice</h1><p>Server: %s</p>\n' \
  "$(hostname)" > /usr/share/nginx/html/index.html

  systemctl enable --now nginx
