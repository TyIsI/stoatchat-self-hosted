#!/usr/bin/env bash

LIVEKIT_TARGET="livekit.yml"

set -e

generate_livekit() {
  if handle_existing_targets ${LIVEKIT_TARGET}; then
    echo "INFO: Generating livekit.yml"

    {

      LIVEKIT_KEY=$(openssl rand -hex 6)
      LIVEKIT_SECRET=$(openssl rand -hex 24)

      # livekit yml
      echo "rtc:"
      echo "  use_external_ip: true"
      echo "  port_range_start: 50000"
      echo "  port_range_end: 50100"
      echo "  tcp_port: 7881"
      echo ""
      echo "redis:"
      echo "  address: redis:6379"
      echo ""
      echo "turn:"
      echo "  enabled: false"
      echo ""
      echo "keys:"
      echo "  $LIVEKIT_KEY: $LIVEKIT_SECRET"
      echo ""
      echo "webhook:"
      echo "  api_key: $LIVEKIT_KEY"
      echo "  urls:"
      echo "  - \"http://voice-ingress:8500/worldwide\""
    } >"${LIVEKIT_TARGET}"

  fi
}

register_generators generate_livekit
