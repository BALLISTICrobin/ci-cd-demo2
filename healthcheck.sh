#!/usr/bin/env bash
set -e
URL="http://localhost:9090/health"
TRIES=15
SLEEP=2
echo "Checking ${URL} ..."
count=0
while [ $count -lt $TRIES ]; do
  if curl -fsS "$URL" >/dev/null 2>&1; then
    echo "HEALTH OK"
    exit 0
  else
    echo "Not healthy yet - attempt $((count+1))/$TRIES"
    sleep $SLEEP
  fi
  count=$((count+1))
done
echo "HEALTH CHECK FAILED after $TRIES attempts"
exit 1
