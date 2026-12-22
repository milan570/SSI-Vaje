#!/bin/bash

max=""

echo "Vnašaj števila (stop za konec):"

while true
do
    read num

    if [ "$num" = "stop" ]; then
        break
    fi

    if [ -z "$max" ] || [ "$num" -gt "$max" ]; then
        max=$num
    fi
done

echo "Največje število: $max"
