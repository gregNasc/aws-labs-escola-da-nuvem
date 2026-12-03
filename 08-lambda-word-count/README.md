# Lambda — event-driven word count

## Overview and objectives
Practice S3, Lambda, SNS, IAM and document operational checks.

## Architecture
![Conceptual architecture](architecture.svg)

## Services
S3, Lambda, SNS, IAM.

## Implementation and validation
30 Nov 2026: three files uploaded and three notification emails received; exact counts not recovered.

## Troubleshooting and lessons learned
Validate event filters, role permissions, encoding and SNS subscription.

## Reference commands
Sanitized illustrative commands, not a complete historical terminal transcript. Review permissions, environment and placeholders before use.

```bash
aws lambda get-function-configuration --function-name word-count-function
aws logs tail /aws/lambda/word-count-function --since 10m
```

See [scripts](scripts/) for reference commands.

## Security
Use least privilege and do not commit secrets or live resource identifiers.

## Cleanup
Remove S3 notification before deleting function and SNS topic.

## Evidence pending
Original screenshots and exact configuration values require review before inclusion.
