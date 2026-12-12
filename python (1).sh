#!/bin/bash

echo "Enter IP Address:"
read ip

echo "----- IP ADDRESS TRACKER -----"

curl -s "https://ipinfo.io/$ip/json" | python3 -c '
import sys, json

data = json.load(sys.stdin)

print("IP Address :", data.get("ip", "Not Available"))
print("City       :", data.get("city", "Not Available"))
print("Region     :", data.get("region", "Not Available"))
print("Country    :", data.get("country", "Not Available"))
print("Location   :", data.get("loc", "Not Available"))
print("ISP        :", data.get("org", "Not Available"))
'
