#!/bin/bash
n="$1"
mode="$2"
first_id=$(aerospace list-monitors --json | python3 -c "import json,sys;print(json.load(sys.stdin)[0]['monitor-id'])")
focused_id=$(aerospace list-monitors --focused --json | python3 -c "import json,sys;print(json.load(sys.stdin)[0]['monitor-id'])")
if [ "$focused_id" = "$first_id" ]; then
  ws="$n"
else
  ws=$((n + 10))
fi
if [ "$mode" = "move" ]; then
  aerospace move-node-to-workspace "$ws"
else
  aerospace workspace "$ws"
fi
