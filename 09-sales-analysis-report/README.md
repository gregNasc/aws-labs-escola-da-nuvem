# Serverless sales analysis report

## Overview and objectives
Practice S3, Lambda, SNS and document operational checks.

## Architecture
![Conceptual architecture](architecture.svg)

## Services
S3, Lambda, SNS.

## Implementation and validation
2 Dec 2026: SNS topic created and report email received. Original dataset and Lambda source not recovered.

## Troubleshooting and lessons learned
Validate event source, input schema, execution logs and delivery; example uses synthetic schema.

## Reference commands
Sanitized illustrative commands, not a complete historical terminal transcript. Review permissions, environment and placeholders before use.

```bash
aws sns list-topics
aws lambda list-functions
```

See [scripts](scripts/) for reference commands.

## Security
Use least privilege and do not commit secrets or live resource identifiers.

## Cleanup
Remove event notifications, lab functions, topics and test objects.

## Evidence pending
Original screenshots and exact configuration values require review before inclusion.
