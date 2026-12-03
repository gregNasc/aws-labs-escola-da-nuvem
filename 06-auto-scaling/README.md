# EC2 Auto Scaling

## Overview and objectives
Practice EC2, Auto Scaling, ALB and document operational checks.

## Architecture
![Conceptual architecture](architecture.svg)

## Services
EC2, Auto Scaling, ALB.

## Implementation and validation
25 Nov 2026: two healthy targets reported; exact scaling settings not recovered.

## Troubleshooting and lessons learned
Healthy targets confirm registration and health checks, not a specific scaling event.

## Reference commands
Sanitized illustrative commands, not a complete historical terminal transcript. Review permissions, environment and placeholders before use.

```bash
aws autoscaling describe-auto-scaling-groups
aws autoscaling describe-scaling-activities
```

See [scripts](scripts/) for reference commands.

## Security
Use least privilege and do not commit secrets or live resource identifiers.

## Cleanup
Delete dedicated Auto Scaling group before dependent launch templates and ALB.

## Evidence pending
Original screenshots and exact configuration values require review before inclusion.
