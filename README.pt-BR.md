# Laboratórios AWS da Escola da Nuvem

[Índice principal em inglês](README.md) · [Critérios de publicação](PUBLICATION.md)

Reuni aqui 18 laboratórios da minha formação AWS Cloud Practitioner. Para começar pela área de segurança, recomendo a [investigação com CloudTrail e Athena](17-cloudtrail/README.md). O estudo mostra como conferir a janela de tempo de uma consulta quando o evento procurado fica fora da amostra.

## Índice de laboratórios

| Laboratório | Serviços e ferramentas |
| --- | --- |
| [01 · Servidor web Linux](01-ec2/README.md) | EC2, security groups, cloud-init |
| [02 · Permissões de acesso ao S3 com uma função do IAM](02-iam/README.md) | IAM, STS, EC2, S3 |
| [03 · Armazenamento de objetos e arquivos estáticos](03-s3/README.md) | S3, AWS CLI, IAM |
| [04 · Infraestrutura como código com CloudFormation](04-cloudformation/README.md) | CloudFormation, S3 |
| [05 · Distribuição de tráfego com Application Load Balancer](05-load-balancer/README.md) | EC2, ALB, target groups |
| [06 · Escalabilidade automática no EC2](06-auto-scaling/README.md) | EC2, Auto Scaling, ALB |
| [07 · DNS e roteamento com Route 53](07-route53/README.md) | Route 53, DNS, health checks |
| [08 · Contagem de palavras orientada a eventos](08-lambda-word-count/README.md) | S3, Lambda, SNS, IAM |
| [09 · Relatório de vendas sem servidor](09-sales-analysis-report/README.md) | S3, Lambda, SNS |
| [10 · Acesso à internet a partir de uma sub-rede privada](10-nat-gateway/README.md) | VPC, NAT Gateway, IGW, route tables |
| [11 · MariaDB em rede privada](11-amazon-rds/README.md) | RDS, VPC, security groups |
| [12 · Diagnóstico de DNS e rotas na VPC](12-vpc-networking/README.md) | VPC, EC2, DNS, route tables |
| [13 · Diagnóstico de conectividade com VPC Flow Logs](13-vpc-troubleshooting/README.md) | VPC, EC2, NACL, S3, Flow Logs, AWS CLI |
| [14 · Criptografia e controle de acesso no S3](14-s3-challenge/README.md) | S3, EC2, IAM, STS, AWS CLI |
| [15 · Compartilhamento seguro e notificações no S3](15-s3-secure-sharing/README.md) | S3, IAM, EC2, SNS, AWS CLI |
| [16 · Monitoramento e conformidade da infraestrutura](16-infrastructure-monitoring/README.md) | Systems Manager, CloudWatch, SNS, EventBridge, AWS Config |
| [17 · Investigação e correção de um incidente de segurança](17-cloudtrail/README.md) | CloudTrail, S3, Athena, IAM, EC2 |
| [18 · Dimensionamento do EC2 e análise de custos](18-ec2-rightsizing/README.md) | EC2, EBS, RDS, AWS CLI, Pricing Calculator |

## Anotações de estudo

- **Tags do EC2** — Antes de agrupar instâncias por ambiente, confira se há tags ausentes. Instâncias diferentes podem compartilhar o mesmo nome.
- **CloudFormation** — Ao excluir uma pilha, acompanhe o estado da pilha e os eventos de cada recurso. Se um bucket for mantido, revise as permissões e os custos de armazenamento após a exclusão.

## Próximo laboratório

- [ ] **Lab 3.4 — Treinamento com XGBoost no Amazon SageMaker AI.** Separar os dados em treino, validação e teste. Usar a validação para comparar configurações e reservar o teste para avaliar o modelo escolhido.

## Sobre as evidências

Os registros distinguem resultados observados de exemplos de comandos e diagramas. Alguns laboratórios incluem capturas de execução anonimizadas. Este portfólio pessoal documenta meus estudos e não comprova certificação.
