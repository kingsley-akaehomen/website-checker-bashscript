#!/bin/bash

URL="https://google.com"

STATUS=$(curl -sL -o /dev/null -w "%{http_code}" "$URL")

if [ "$STATUS" -eq 200 ]; then
    echo "Website is ONLINE. Status: $STATUS"
else
    echo "WARNING: Website may be DOWN. Status: $STATUS"
fi