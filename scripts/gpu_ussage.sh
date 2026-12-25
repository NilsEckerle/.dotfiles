#!/usr/bin/env bash

if gpu_usage=$(nvidia-smi --query-gpu=utilization.gpu --format=csv,noheader,nounits 2>/dev/null | head -n 1) && [ -n "$gpu_usage" ]; then
    :
else
    output=$(radeontop -b 3 -d - -l 1 | tail -n 1)
    gpu_usage=$(echo "$output" | grep -oP 'gpu \K[0-9]+')
fi

echo "${gpu_usage}"
