#!/usr/bin/env bash

DOT_ENV_DOT_WEB_TARGET=".env.web"

set -e

generate_dot_env_dot_web() {
  if handle_existing_targets ${DOT_ENV_DOT_WEB_TARGET}; then
    echo "INFO: Generating .env.web"

    # set hostname for Caddy and vite variables
    {
      echo "REVOLT_PUBLIC_URL=https://$1/api"
      echo "VITE_API_URL=https://$1/api"
      echo "VITE_WS_URL=wss://$1/ws"
      echo "VITE_MEDIA_URL=https://$1/autumn"
      echo "VITE_PROXY_URL=https://$1/january"
    } >"${DOT_ENV_DOT_WEB_TARGET}"

  fi
}

register_generators generate_dot_env_dot_web
