# Route 53 — DNS and routing

## Overview and objectives
Practice Route 53, DNS, health checks and document operational checks.

## Architecture
![Conceptual architecture](architecture.svg)

## Services
Route 53, DNS, health checks.

## Implementation and validation
27 Nov 2026: two resolvers returned different addresses; access and email receipt later confirmed.

## Troubleshooting and lessons learned
Compare resolvers; DNS answers alone do not prove HTTP availability.

## Reference commands
Sanitized illustrative commands, not a complete historical terminal transcript. Review permissions, environment and placeholders before use.

```bash
nslookup YOUR_LAB_DOMAIN
nslookup YOUR_LAB_DOMAIN 8.8.8.8
curl -I --connect-timeout 10 https://YOUR_LAB_DOMAIN
```

See [scripts](scripts/) for reference commands.

## Security
Use least privilege and do not commit secrets or live resource identifiers.

## Cleanup
Remove dedicated records and health checks; retain shared zones.

## Evidence pending
Original screenshots and exact configuration values require review before inclusion.
