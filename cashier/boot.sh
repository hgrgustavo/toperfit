#!/usr/bin/env bash
set -euo pipefail

COMPOSE_FILE="../purchasing/compose.yml"

cleanup() {
	echo "stopping purchasing containers..."
	podman compose -f "$COMPOSE_FILE" down
}
trap cleanup EXIT

if [ -z "$(podman ps -q)" ]; then
	echo "booting API purchasing..."
	podman compose -f "$COMPOSE_FILE" up -d
fi

echo "booting flutter..."

flutter run
