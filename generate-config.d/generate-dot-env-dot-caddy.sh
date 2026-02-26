#!/usr/bin/env bash

DOT_ENV_DOT_CADDY_TARGET=".env.caddy"

set -e

generate_dot_env_dot_caddy() {
  if handle_existing_targets ${DOT_ENV_DOT_CADDY_TARGET}; then
    echo "INFO: Generating .env.caddy"

    # set hostname for Caddy and vite variables
    {
      echo "STOAT_HOST=$1"
    } >"${DOT_ENV_DOT_CADDY_TARGET}"

  fi
}

register_generators generate_dot_env_dot_caddy
