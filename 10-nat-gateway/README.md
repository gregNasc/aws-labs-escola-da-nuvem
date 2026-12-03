# NAT Gateway — private subnet egress

## Overview and objectives
Practice VPC, NAT Gateway, IGW, route tables and document operational checks.

## Architecture
![Conceptual architecture](architecture.svg)

## Services
VPC, NAT Gateway, IGW, route tables.

## Implementation and validation
2 Dec 2026: NAT Gateway lab studied; successful NAT creation and routing not independently recovered.

## Troubleshooting and lessons learned
Private route to NAT and public NAT subnet route to IGW are required for standard IPv4 internet egress.

## Reference commands
Sanitized illustrative commands, not a complete historical terminal transcript. Review permissions, environment and placeholders before use.

```bash
aws ec2 describe-nat-gateways
aws ec2 describe-route-tables
```

See [scripts](scripts/) for reference commands.

## Security
Use least privilege and do not commit secrets or live resource identifiers.

## Cleanup
Delete dedicated NAT gateway and release unused Elastic IP; NAT incurs charges.

## Evidence pending
Original screenshots and exact configuration values require review before inclusion.
