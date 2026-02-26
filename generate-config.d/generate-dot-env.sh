#!/usr/bin/env bash

DOT_ENV_TARGET=".env"

set -e

generate_dot_env() {
  if handle_existing_targets ${DOT_ENV_TARGET}; then
    echo "INFO: Generating .env.caddy"

    # set hostname for Caddy and vite variables
    {
      echo "STOAT_HOST=$1"
    } >"${DOT_ENV_TARGET}"

  fi
}

register_generators generate_dot_env
