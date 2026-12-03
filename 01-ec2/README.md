# EC2 — Linux web server

## Overview and objectives
Practice EC2, security groups, cloud-init and document operational checks.

## Architecture
![Conceptual architecture](architecture.svg)

## Services
EC2, security groups, cloud-init.

## Implementation and validation
24 Nov 2026: web server returned “Hello From Your Web Server!”; cloud-init reported completion.

## Troubleshooting and lessons learned
Check security groups and HTTP listener separately.

## Reference commands
Sanitized illustrative commands, not a complete historical terminal transcript. Review permissions, environment and placeholders before use.

```bash
aws ec2 describe-instances
sudo systemctl status httpd
curl -I http://localhost
```

See [scripts](scripts/) for reference commands.

## Security
Use least privilege and do not commit secrets or live resource identifiers.

## Cleanup
Terminate dedicated instances and remove unused volumes.

## Evidence pending
Original screenshots and exact configuration values require review before inclusion.
