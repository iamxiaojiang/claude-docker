#!/bin/bash

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"

docker build "${SCRIPT_DIR}/docker" --no-cache -t claude 