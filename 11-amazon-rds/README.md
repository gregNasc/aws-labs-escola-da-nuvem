# Amazon RDS — private MariaDB

## Overview and objectives
Practice RDS, VPC, security groups and document operational checks.

## Architecture
![Conceptual architecture](architecture.svg)

## Services
RDS, VPC, security groups.

## Implementation and validation
3 Dec 2026: private MariaDB instance reached Available; database login result not recovered.

## Troubleshooting and lessons learned
Available does not establish application connectivity or valid credentials.

## Reference commands
Sanitized illustrative commands, not a complete historical terminal transcript. Review permissions, environment and placeholders before use.

```bash
aws rds describe-db-instances --query "DBInstances[].{Status:DBInstanceStatus,Engine:Engine,Public:PubliclyAccessible}"
mysql -h "$DB_ENDPOINT" -u "$DB_USER" -p
```

See [scripts](scripts/) for reference commands.

## Security
Use least privilege and do not commit secrets or live resource identifiers.

## Cleanup
Remove dedicated DB only after considering snapshots and retention.

## Evidence pending
Original screenshots and exact configuration values require review before inclusion.
