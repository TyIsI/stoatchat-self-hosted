#!/usr/bin/env bash

set -e

cd "$(dirname "$(realpath "$0")")/" || exit 255

source lib.sh

if [ "$1" = "" ]; then
  echo ""
  echo "USAGE: $0 <hostname>"
  echo ""
  echo "hostname is the hostname you will be using for this instance"
  echo ""

  exit 255
fi

main "$1"
