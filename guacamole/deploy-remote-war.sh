#!/bin/sh
# Legacy wrapper — use entrypoint.sh (dump on stop, restore on start).
exec /config/entrypoint.sh
