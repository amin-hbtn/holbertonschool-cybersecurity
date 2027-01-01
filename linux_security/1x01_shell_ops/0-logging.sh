#!/bin/bash
{ echo "Starting Task"; echo "Doing Work"; echo "Error: Work Failed" >&2; } >> "${1:-/dev/stdout}" 2>&1
