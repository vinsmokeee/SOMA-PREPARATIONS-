#!/bin/bash
# Locked loader shard: shards cover disjoint batch numbers, so no batch is ever applied twice.
S=${1:-0}; T=${2:-1}
cd /tmp/mcq
while true; do
  flock -n /tmp/mcq/.loadlock.$S python3 process.py "$S" "$T" >> /tmp/mcq/load.log 2>&1
  sleep 45
done
