# IAM — EC2 role and S3 permissions

## Overview and objectives
Practice IAM, STS, EC2, S3 and document operational checks.

## Architecture
![Conceptual architecture](architecture.svg)

## Services
IAM, STS, EC2, S3.

## Implementation and validation
19 Nov 2026: EC2 trust document and role created; separate AttachUserPolicy attempt denied.

## Troubleshooting and lessons learned
Check identity, policy scope and lab restrictions before attributing denial to networking.

## Reference commands
Sanitized illustrative commands, not a complete historical terminal transcript. Review permissions, environment and placeholders before use.

```bash
aws sts get-caller-identity
aws iam get-role --role-name papel-formatos
```

See [scripts](scripts/) for reference commands.

## Security
Use least privilege and do not commit secrets or live resource identifiers.

## Cleanup
Detach lab policies and remove roles after dependent resources.

## Evidence pending
Original screenshots and exact configuration values require review before inclusion.
