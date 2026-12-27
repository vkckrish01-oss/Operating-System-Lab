#!/usr/bin/env bash
set -eu
echo "Parent shell PID: $$"
sleep 2 &
child=$!
echo "Child PID: $child"
ps -o pid,ppid,stat,comm -p "$child"
wait "$child"
echo "Child finished"
