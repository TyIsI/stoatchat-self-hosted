#!/usr/bin/env bash

REVOLT_TOML_TARGET="Revolt.toml"

set -e

generate_revolt_toml() {
  if handle_existing_targets ${REVOLT_TOML_TARGET}; then
    echo "INFO: Generating livekit.yml"

    {
      # hostnames
      echo "[hosts]"
      echo "app = \"https://$1\""
      echo "api = \"https://$1/api\""
      echo "events = \"wss://$1/ws\""
      echo "autumn = \"https://$1/autumn\""
      echo "january = \"https://$1/january\""

      # livekit hostname
      echo ""
      echo "[hosts.livekit]"
      echo "worldwide = \"wss://$1/livekit\""

      # VAPID keys
      echo ""
      echo "[pushd.vapid]"
      openssl ecparam -name prime256v1 -genkey -noout -out vapid_private.pem
      echo "private_key = \"$(base64 -i vapid_private.pem | tr -d '\n' | tr -d '=')\""
      echo "public_key = \"$(openssl ec -in vapid_private.pem -outform DER | tail --bytes 65 | base64 | tr '/+' '_-' | tr -d '\n' | tr -d '=')\""
      rm vapid_private.pem

      # encryption key for files
      echo ""
      echo "[files]"
      echo "encryption_key = \"$(openssl rand -base64 32)\""

      LIVEKIT_KEY=$(yq -r '.keys | keys[0]' livekit.yml)
      LIVEKIT_SECRET=$(yq -r '.keys | to_entries[0].value' livekit.yml)

      # livekit config
      echo ""
      echo "[api.livekit.nodes.worldwide]"
      echo "url = \"http://livekit:7880\""
      echo "lat = 0.0"
      echo "lon = 0.0"
      echo "key = \"${LIVEKIT_KEY}\""
      echo "secret = \"${LIVEKIT_SECRET}\""
    } >"${REVOLT_TOML_TARGET}"

  fi
}

register_generators generate_revolt_toml
