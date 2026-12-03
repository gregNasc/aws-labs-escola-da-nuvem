# S3 — object storage and static assets

## Overview and objectives
Practice S3, AWS CLI, IAM and document operational checks.

## Architecture
![Conceptual architecture](architecture.svg)

## Services
S3, AWS CLI, IAM.

## Implementation and validation
19 Nov 2026: bucket policy exercise completed; earlier creation attempts returned BucketAlreadyExists and 403.

## Troubleshooting and lessons learned
Bucket names must be globally unique within a partition; avoid unnecessary public access.

## Reference commands
Sanitized illustrative commands, not a complete historical terminal transcript. Review permissions, environment and placeholders before use.

```bash
aws s3 ls
aws s3 sync ./site s3://YOUR_UNIQUE_BUCKET/ --dryrun
```

See [scripts](scripts/) for reference commands.

## Security
Use least privilege and do not commit secrets or live resource identifiers.

## Cleanup
Remove only lab objects and buckets; check versions and delete markers.

## Evidence pending
Original screenshots and exact configuration values require review before inclusion.
