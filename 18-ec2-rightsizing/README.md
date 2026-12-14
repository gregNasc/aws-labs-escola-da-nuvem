# AWS Cost Optimization — EC2 Rightsizing & FinOps

**14 de dezembro de 2026 · Oregon (us-west-2)**

Depois da migração do banco do Café para o RDS, removi o servidor MariaDB local e reduzi a EC2 de `t3.small` para `t3.micro`. A aplicação confirmou um pedido de US$ 21,50 e exibiu os mesmos itens e o mesmo total no histórico após a mudança.

## Arquitetura após a mudança

```mermaid
flowchart LR
  A[Navegador] --> B[EC2 t3.micro]
  B --> C[RDS MariaDB Single-AZ]
  B --- D[EBS]
```

## Evidências da execução

| Medição | Antes da remoção | Após a remoção, antes de redimensionar |
|---|---:|---:|
| RAM em uso | 289 MiB | 240 MiB |
| Espaço ocupado na raiz | 2,0 GiB | 1,9 GiB |
| Ocupação | 25% | 24% |

As medições pontuais não demonstram capacidade em horário de pico. Em produção, eu acompanharia memória disponível, créditos de CPU e latência durante um ciclo de demanda antes de reduzir a capacidade.

## Comandos de referência

Na EC2 do Café, após confirmar a migração dos dados e que a aplicação usava o RDS, revisei as dependências da remoção. O pacote instalado era `mariadb105-server`.

```bash
free -h
df -h /
rpm -qa | grep -i mariadb
sudo systemctl stop mariadb
sudo yum remove mariadb105-server
free -h
df -h /
```

No host administrativo, a sequência abaixo inclui uma verificação adicional de alvo único. A parada interrompe o site temporariamente. O IPv4 público mudou na inicialização.

```bash
set -e
export AWS_DEFAULT_REGION=us-west-2
CAFE_ID=$(aws ec2 describe-instances \
  --filters 'Name=tag:Name,Values=CafeInstance' 'Name=instance-state-name,Values=running' \
  --query 'Reservations[].Instances[].InstanceId' --output text)
[[ "$CAFE_ID" =~ ^i-[0-9a-f]+$ ]] || exit 1
aws ec2 stop-instances --instance-ids "$CAFE_ID"
aws ec2 wait instance-stopped --instance-ids "$CAFE_ID"
aws ec2 modify-instance-attribute --instance-id "$CAFE_ID" --instance-type Value=t3.micro
aws ec2 start-instances --instance-ids "$CAFE_ID"
aws ec2 wait instance-running --instance-ids "$CAFE_ID"
aws ec2 describe-instances --instance-ids "$CAFE_ID" \
  --query 'Reservations[].Instances[].[InstanceType,State.Name,PublicDnsName]' --output table
```

Confirmei o tipo `t3.micro` e o estado `running`. Em seguida, testei a página inicial, a criação do pedido e a consulta ao histórico em `/cafe`.

## Estimativas da AWS Pricing Calculator

Linux sob demanda durante todo o mês. RDS MariaDB db.t3.micro Single-AZ com 20 GB gp2, sem RDS Proxy ou Database Insights nos dois cenários. Valores em dólares americanos.

| Componente | Antes por mês | Depois por mês | Economia mensal |
|---|---:|---:|---:|
| EC2 | 15,18 | 7,59 | 7,59 |
| EBS gp2 | 4,00 | 2,00 | 2,00 |
| RDS | 14,71 | 14,71 | 0,00 |
| **Total** | **33,89** | **24,30** | **9,59** |

**Economia projetada de 28,30%** (9,59 ÷ 33,89), equivalente a US$ 115,08 em 12 meses. O total anual estimado passou de US$ 406,68 para US$ 291,60.

A calculadora simulou a redução do EBS de 40 para 20 GB. O sistema de arquivos raiz observado no laboratório permaneceu com 8 GiB. Liberar espaço não altera a capacidade provisionada. Os US$ 2,00 mensais de economia no EBS dependem dessa redução simulada.

[Voltar ao índice](../README.md)
