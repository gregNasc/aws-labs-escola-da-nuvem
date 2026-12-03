# VPC — network troubleshooting

## Overview and objectives
Practice VPC, EC2, DNS, route tables and document operational checks.

## Architecture
![Conceptual architecture](architecture.svg)

## Services
VPC, EC2, DNS, route tables.

## Implementation and validation
3 Dec 2026: ping to 8.8.8.8 returned 3/3; amazon.com returned 0/3; HTTP result not recovered.

## Troubleshooting and lessons learned
ICMP may be filtered; test DNS and HTTP separately.

## Reference commands
Sanitized illustrative commands, not a complete historical terminal transcript. Review permissions, environment and placeholders before use.

```bash
ping -c 3 8.8.8.8
ping -c 3 amazon.com
getent hosts amazon.com
curl -I --connect-timeout 10 https://amazon.com
```

See [scripts](scripts/) for reference commands.

## Security
Use least privilege and do not commit secrets or live resource identifiers.

## Cleanup
Delete only dedicated network resources after dependent workloads.

## Evidence pending
Original screenshots and exact configuration values require review before inclusion.
