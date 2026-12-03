# CloudFormation — declarative infrastructure

## Overview and objectives
Practice CloudFormation, S3 and document operational checks.

## Architecture
![Conceptual architecture](architecture.svg)

## Services
CloudFormation, S3.

## Implementation and validation
Historical guidance records a stack update after template corrections; final resource ID not recovered.

## Troubleshooting and lessons learned
Validate syntax and resource properties; inspect stack events.

## Reference commands
Sanitized illustrative commands, not a complete historical terminal transcript. Review permissions, environment and placeholders before use.

```bash
aws cloudformation validate-template --template-body file://template.yaml
aws cloudformation describe-stack-events --stack-name stack-formatos
```

See [scripts](scripts/) for reference commands.

## Security
Use least privilege and do not commit secrets or live resource identifiers.

## Cleanup
Delete dedicated stack after emptying its bucket if required.

## Evidence pending
Original screenshots and exact configuration values require review before inclusion.
