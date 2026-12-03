# Application Load Balancer

## Overview and objectives
Practice EC2, ALB, target groups and document operational checks.

## Architecture
![Conceptual architecture](architecture.svg)

## Services
EC2, ALB, target groups.

## Implementation and validation
25 Nov 2026: both targets reported Healthy.

## Troubleshooting and lessons learned
Check target health, health check path, security groups, listener and HTTP response.

## Reference commands
Sanitized illustrative commands, not a complete historical terminal transcript. Review permissions, environment and placeholders before use.

```bash
aws elbv2 describe-load-balancers
aws elbv2 describe-target-health --target-group-arn "$TARGET_GROUP_ARN"
```

See [scripts](scripts/) for reference commands.

## Security
Use least privilege and do not commit secrets or live resource identifiers.

## Cleanup
Remove lab ALB and target group after dependent scaling resources.

## Evidence pending
Original screenshots and exact configuration values require review before inclusion.
