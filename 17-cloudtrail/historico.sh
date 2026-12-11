#!/usr/bin/env bash
set -euo pipefail
aws cloudtrail lookup-events --region us-west-2 \
  --start-time 2026-12-11T22:40:00Z --end-time 2026-12-11T23:00:00Z \
  --lookup-attributes AttributeKey=EventName,AttributeValue=AuthorizeSecurityGroupIngress \
  --output json --no-cli-pager | python3 -c '
import json, sys
for row in json.load(sys.stdin)["Events"]:
    event = json.loads(row["CloudTrailEvent"])
    params = event.get("requestParameters") or {}
    for rule in params.get("ipPermissions", {}).get("items", []):
        if rule.get("ipProtocol") != "tcp" or not rule.get("fromPort", -1) <= 22 <= rule.get("toPort", -1):
            continue
        if any(r.get("cidrIp") == "0.0.0.0/0" for r in rule.get("ipRanges", {}).get("items", [])):
            print(event["eventTime"], row.get("Username"), event.get("errorCode", "sem erro registrado"))
'
