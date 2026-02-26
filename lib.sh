#!/bin/bash

declare -a -g -x GENERATORS
declare -a -g -x TARGETS

export GENERATORS
export TARGETS

register_generators() {
  for ARG in "${@}"; do
    GENERATORS+=("${ARG}")
  done
}

register_targets() {
  for ARG in "${@}"; do
    TARGETS+=("${ARG}")
  done
}

rollover_existing_targets() {
  for EXISTING_TARGET in "${@}"; do
    if [ -f "${EXISTING_TARGET}" ]; then
      mv "${EXISTING_TARGET}" "${EXISTING_TARGET}.old"
    fi
  done

}

handle_existing_targets() {
  EXISTING_TARGETS=()

  for EXISTING_TARGET in "${@}"; do
    if [ -f "${EXISTING_TARGET}" ]; then
      EXISTING_TARGETS+=("${EXISTING_TARGET}")
    fi
  done

  if [ "${#EXISTING_TARGETS[@]}" != "0" ]; then
    echo ""
    echo "ERROR: Existing files found, running this script will overwrite them and possibly make your previously uploaded files in-accessible."
    echo ""
    echo "${EXISTING_TARGETS[*]}" | xargs -n1 | while read -r F; do
      echo "- ${F}:"
      echo "--"
      cat "${F}"
      echo "--"
    done
    echo ""
    echo "Are you sure you'd like to reconfigure? [y/yes/N/No]"

    while read -r CONFIRM; do
      case ${CONFIRM} in
      [yY] | [yY][eE][sS])
        rollover_existing_targets "${EXISTING_TARGETS[@]}"
        echo ""
        return 0
        ;;
      [nN] | [nN][oO] | "")
        echo ""
        echo "INFO: Skipping ${EXISTING_TARGETS[*]}"
        return 1
        ;;
      *)
        echo "[y/yes/N/No]?"
        ;;
      esac
    done
  fi

  echo ""
  return 1
}

main() {
  # shellcheck disable=SC2046
  while read -r GENERATOR_SCRIPT; do
    # shellcheck source=./generate-config.d/generate-Revolt-toml.sh
    source "${GENERATOR_SCRIPT}"
  done <<<$(find ./generate-config.d/ -type f -name '*.sh' | sort)

  for GENERATOR in "${GENERATORS[@]}"; do
    ${GENERATOR} "$1"
  done
}

export -f register_generators
export -f register_targets
export -f handle_existing_targets
