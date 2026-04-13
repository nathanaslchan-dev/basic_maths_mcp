#!/bin/sh

SERVER_PATH="./calculator_server.py"

if [ -x "./venv/bin/python" ]; then
	PYTHON_BIN="./venv/bin/python"
else
	echo "No virtual environment found. Run ./setup_venv.sh first." >&2
	exit 1
fi

exec "$PYTHON_BIN" "$SERVER_PATH" "$@"
