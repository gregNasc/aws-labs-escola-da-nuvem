# AWS Infrastructure Monitoring — Observabilidade e conformidade

**Data:** 11/12/2026 | **Região:** us-west-2 (Oregon) | **Status:** objetivos técnicos concluídos

Relato autoral de laboratório prático da Escola da Nuvem. Não é material oficial nem comprovação de certificação.

## Objetivo

Instalar e configurar o CloudWatch Agent em uma EC2 Linux com Apache, transformar logs em métricas e alarmes, receber eventos de estado por e-mail e auditar a infraestrutura.

## Arquitetura

```mermaid
flowchart TD
  S["Systems Manager — Run Command / Parameter Store"] --> A["EC2 — Apache + CloudWatch Agent"]
  A --> L["CloudWatch Logs"]
  A --> M["CloudWatch Metrics — CWAgent"]
  L --> F["Metric filter — 404Errors"]
  F --> AL["CloudWatch Alarm — Sum >= 5"]
  AL --> N["Amazon SNS"]
  A -->|Mudança de estado EC2| E["EventBridge — stopped / terminated"]
  E --> N
  N --> MAIL["E-mail"]
  C["AWS Config — required-tags / volume-inuse"] -.-> A
```

## 1. Instalação e configuração

O SSM Run Command executou `AWS-ConfigureAWSPackage` com Action Install, pacote AmazonCloudWatchAgent e versão latest. A etapa específica para Windows foi ignorada em Linux; configurePackage retornou sucesso (código 0). A configuração do agente foi armazenada como parâmetro Standard/String `Monitor-Web-Server` e aplicada com `AmazonCloudWatch-ManageAgent` (configure, ec2, ssm, restart yes).


## 2. Logs, métricas e alarmes

O agente foi configurado para enviar logs aos grupos HttpAccessLog e HttpErrorLog; a entrega em HttpAccessLog foi verificada diretamente. A requisição /start retornou 404. O filtro abaixo identificou duas correspondências entre três eventos:

```text
[ip, id, user, timestamp, request, status_code=404, size]
```

Namespace LogMetrics, métrica 404Errors, valor 1 por correspondência. A regra de alarme `404 Errors` utilizou estatística Sum, limite >= 5, 1 de 1 ponto. **O período efetivamente configurado foi 300 segundos (5 minutos)**, diferente dos 60 segundos previstos no roteiro. Foram detectados 7 erros e o estado mudou de INSUFFICIENT_DATA para ALARM. O SNS entregou o e-mail às 13:55:34 BRT.

![Teste do filtro](evidence/metric-filter-test.png)

## 3. Métricas internas

O namespace CWAgent apresentou 15 séries inicialmente. Confirmadas métricas disk_used_percent (partição raiz XFS), mem_used_percent e swap_used_percent. A configuração solicitava coleta a cada 10 segundos, incluindo CPU e I/O. Não foram medidos valores numéricos de utilização nas evidências.


## 4. Eventos da infraestrutura

Regra EventBridge `Instance_Stopped_Terminated` habilitada no barramento default. O alvo foi o tópico SNS Default_CloudWatch_Alarms_Topic. A EC2 Web Server foi parada (não terminada); o e-mail recebido confirmou o evento stopped às 14:08:49 BRT.


## 5. Governança com AWS Config

| Regra | Resultado observado |
|---|---|
| required-tags (tag1Key = project) | 1 EC2 conforme; 6 recursos não conformes (ENI, Security Group, Subnet, VPC, EBS, S3) |
| ec2-volume-inuse-check | Conforme no resumo da regra |

![Resultados de conformidade](evidence/config-rules-results.png)

O roteiro esperava um volume EBS desassociado, mas a execução apresentou regra conforme; a lista detalhada de volumes não foi registrada. Nenhuma remediação foi configurada.

## Arquivos reproduzíveis

- [Configuração do CloudWatch Agent](cloudwatch-agent-config.json).
- [Padrão de eventos](event-pattern.json).
- [Comandos AWS CLI de referência](commands.md).

## Lições aprendidas

- Systems Manager centraliza a instalação e configuração de software sem SSH individual.
- Métricas nativas EC2 não incluem a utilização interna de RAM ou a ocupação de sistemas de arquivos; o agente complementa essa visão.
- CloudWatch monitora métricas e logs; EventBridge roteia eventos; AWS Config avalia configurações; CloudTrail registra atividade de API.
- No gerenciadorEstoque, este padrão pode monitorar Django/Nginx, RAM, disco, erros HTTP e mudanças de estado. Ajustar retenção, frequência de coleta e limiares ao ambiente e aos custos.
- Em produção, não parar servidores apenas para testar alertas; usar ambiente isolado.

As duas evidências visuais são recortes pessoais da execução, com identificadores e dados sensíveis ocultados. O término do laboratório não foi confirmado nas evidências.
