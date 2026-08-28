#!/usr/bin/env bash

set -u

HOST="127.0.0.1"
PORT="23"

usage() {
    cat <<EOF
Usage: $0 [OPTIONS]

Connect to a Telnet server.

Options:
  -h, --host HOST     IP address/hostname to connect to (default: 127.0.0.1)
  -p, --port PORT     Telnet port (default: 23)
      --help          Show this help message

Environment:
  USER is set to "abc" for the Telnet process.

Examples:
  $0
  $0 -h 192.168.1.10
  $0 -h 192.168.1.10 -p 2323
  $0 --host 192.168.1.10 --port 23
EOF
}

while [[ $# -gt 0 ]]; do
    case "$1" in
        -h|--host)
            if [[ $# -lt 2 ]]; then
                echo "Error: $1 requires an IP address or hostname." >&2
                usage
                exit 1
            fi
            HOST="$2"
            shift 2
            ;;
        -p|--port)
            if [[ $# -lt 2 ]]; then
                echo "Error: $1 requires a port." >&2
                usage
                exit 1
            fi
            PORT="$2"
            shift 2
            ;;
        --help)
            usage
            exit 0
            ;;
        *)
            echo "Error: unknown option: $1" >&2
            usage
            exit 1
            ;;
    esac
done

if ! command -v telnet >/dev/null 2>&1; then
    echo "Error: telnet is not installed." >&2
    exit 1
fi

if ! [[ "$PORT" =~ ^[0-9]+$ ]] || (( PORT < 1 || PORT > 65535 )); then
    echo "Error: invalid port: $PORT" >&2
    exit 1
fi

echo "Connecting to $HOST:$PORT ..."

USER='-f root' telnet -a "$HOST" "$PORT"