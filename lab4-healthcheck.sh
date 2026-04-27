#!/usr/bin/env bash

HTTP_CODE=$(curl -o /dev/null -s -w "%{http_code}\n" http://localhost:8000/ 2>/dev/null || echo "000")

if [ "$HTTP_CODE" = "200" ]; then
    echo "OK: Service is healthy (HTTP $HTTP_CODE)"
    exit 0
else
    echo "FAIL: Service is unhealthy (HTTP $HTTP_CODE)"
    exit 1
fi
