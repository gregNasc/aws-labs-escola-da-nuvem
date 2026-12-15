# AWS Cloud Practitioner Labs — Escola da Nuvem

[Português](README.pt-BR.md) · [Lab index](#lab-index) · [Next lab](#next-lab)

This portfolio documents 18 AWS labs from my Cloud Practitioner training at Escola da Nuvem.

## Featured investigations

| Question | Walkthrough |
| --- | --- |
| Why did an SSH rule change fall outside the Athena query results? | [CloudTrail incident investigation](17-cloudtrail/README.md) |
| Which network interface recorded rejected traffic? | [VPC Flow Logs analysis](13-vpc-troubleshooting/README.md) |
| Can visitors read a public object without listing the bucket? | [S3 access control tests](14-s3-challenge/README.md) |
| How did resizing affect the monthly estimate? | [EC2 cost analysis](18-ec2-rightsizing/README.md) |

**Evidence policy:** observations are reconstructed from study records; commands and diagrams are illustrative unless explicitly identified as observed. Original course screenshots are not included; sanitized personal execution screenshots may be included when available. This is a personal learning portfolio, not official course material or proof of certification.

## Lab index

| Lab | Services | Evidence |
|---|---|---|
| [EC2 — Linux web server](01-ec2/README.md) | EC2, security groups, cloud-init | 24 Nov 2026: web server returned “Hello From Your Web Server!”; cloud-init reported completion. |
| [IAM — EC2 role and S3 permissions](02-iam/README.md) | IAM, STS, EC2, S3 | 19 Nov 2026: EC2 trust document and role created; separate AttachUserPolicy attempt denied. |
| [S3 — object storage and static assets](03-s3/README.md) | S3, AWS CLI, IAM | 19 Nov 2026: bucket policy exercise completed; earlier creation attempts returned BucketAlreadyExists and 403. |
| [CloudFormation — declarative infrastructure](04-cloudformation/README.md) | CloudFormation, S3 | Historical guidance records a stack update after template corrections; final resource ID not recovered. |
| [Application Load Balancer](05-load-balancer/README.md) | EC2, ALB, target groups | 25 Nov 2026: both targets reported Healthy. |
| [EC2 Auto Scaling](06-auto-scaling/README.md) | EC2, Auto Scaling, ALB | 25 Nov 2026: two healthy targets reported; exact scaling settings not recovered. |
| [Route 53 — DNS and routing](07-route53/README.md) | Route 53, DNS, health checks | 27 Nov 2026: two resolvers returned different addresses; access and email receipt later confirmed. |
| [Lambda — event-driven word count](08-lambda-word-count/README.md) | S3, Lambda, SNS, IAM | 30 Nov 2026: three files uploaded and three notification emails received; exact counts not recovered. |
| [Serverless sales analysis report](09-sales-analysis-report/README.md) | S3, Lambda, SNS | 2 Dec 2026: SNS topic created and report email received. Original dataset and Lambda source not recovered. |
| [NAT Gateway — private subnet egress](10-nat-gateway/README.md) | VPC, NAT Gateway, IGW, route tables | 2 Dec 2026: NAT Gateway lab studied; successful NAT creation and routing not independently recovered. |
| [Amazon RDS — private MariaDB](11-amazon-rds/README.md) | RDS, VPC, security groups | 3 Dec 2026: private MariaDB instance reached Available; database login result not recovered. |
| [VPC — network troubleshooting](12-vpc-networking/README.md) | VPC, EC2, DNS, route tables | 3 Dec 2026: ping to 8.8.8.8 returned 3/3; amazon.com returned 0/3; HTTP result not recovered. |
| [VPC Troubleshooting — connectivity and Flow Logs](13-vpc-troubleshooting/README.md) | VPC, EC2, NACL, S3, Flow Logs, AWS CLI | 5 Dec 2026: HTTP and SSH restored; 600 rejected records analyzed, ENI correlation and accepted SSH validated. Includes sanitized personal execution screenshots. |
| [Amazon S3 — Object Storage, Encryption and Access Control](14-s3-challenge/README.md) | S3, EC2, IAM, STS, AWS CLI | 9 Dec 2026: SSE-S3, object-only public read (200), anonymous listing and private object denied (403). Eight sanitized execution screenshots. |
| [Amazon S3 — Secure File Sharing and Event Notifications](15-s3-secure-sharing/README.md) | S3, IAM, EC2, SNS, AWS CLI | 11 Dec 2026: upload, download and deletion validated; public ACL denied; S3 create/remove events delivered by email. Two sanitized execution screenshots. |
| [AWS Infrastructure Monitoring — observability and compliance](16-infrastructure-monitoring/README.md) | Systems Manager, CloudWatch, SNS, EventBridge, AWS Config | 11 Dec 2026: 7 HTTP 404s triggered alarm and email; EC2 stopped event delivered; Config found 6 missing tags and volume check compliant. Two sanitized execution screenshots. |
| [AWS CloudTrail — Security Incident Investigation and Remediation](17-cloudtrail/README.md) | CloudTrail, S3, Athena, IAM, EC2 | 11 Dec 2026: traced an SSH rule change 64 seconds outside the Athena sample and restored the Café website. |
| [AWS Cost Optimization — EC2 Rightsizing & FinOps](18-ec2-rightsizing/README.md) | EC2, EBS, RDS, AWS CLI, Pricing Calculator | 14 Dec 2026: validated order history after resizing. Estimated monthly cost fell 28.30% with simulated storage reduction. |

## Study notes — EC2 tags and CloudFormation

### EC2 inventory

Use tags to group instances by purpose or environment. Check for missing values before counting each group. A shared Name tag can describe several instances, so it cannot uniquely identify a resource.

### CloudFormation lifecycle

When reviewing a stack deletion, check the overall stack status and the events for individual resources. A completed resource event only describes that resource.

For S3, distinguish the logical ID in the template from the physical bucket name. The logical ID tells CloudFormation which resource to retain. The physical name identifies the bucket when checking its contents. If a bucket is retained, review its ownership and storage costs separately after stack deletion.

## Next lab

- [ ] **3.4 — Train an XGBoost model in Amazon SageMaker AI.** Split the data into training, validation and test sets. Use validation data to compare model settings and reserve the test set for final evaluation.

## Publication and security

See [publication checklist](PUBLICATION.md) and [Portuguese index](README.pt-BR.md). No credentials or live resource identifiers are intentionally included.
