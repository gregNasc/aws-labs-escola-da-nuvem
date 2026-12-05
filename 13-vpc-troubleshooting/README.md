# AWS VPC Troubleshooting — Network Connectivity and Flow Logs Analysis

**Data:** 05/12/2026 | **Região:** us-west-2 (Oregon) | **Status:** concluído  
Relato autoral de laboratório prático da Escola da Nuvem. Não constitui material oficial ou comprovação de certificação.

## Objetivo
Diagnosticar dois incidentes de conectividade em uma EC2, corrigir o roteamento e a filtragem de rede e validar as mudanças com VPC Flow Logs armazenados no S3.

## Arquitetura
```mermaid
flowchart TD
    Internet --> IGW[Internet Gateway]
    IGW --> RT[Route Table]
    RT --> NACL[Network ACL]
    NACL --> SG[Security Group]
    SG --> EC2[Cafe Web Server]
    EC2 -. Metadados da ENI .-> FL[VPC Flow Logs]
    FL --> S3[Amazon S3]
    CLI[CLI Host em outra VPC] --> S3
```

## Diagnóstico e resolução

| Incidente | Evidência inicial | Causa | Correção | Validação |
|---|---|---|---|---|
| HTTP indisponível | EC2 running com IP público; console indica sub-rede não pública | Route table tinha somente 10.0.0.0/16 → local | Adicionada rota padrão 0.0.0.0/0 → IGW existente | Página web carregada |
| SSH indisponível após restaurar HTTP | Security Group permitia TCP/22; NACL regra 40 negava TCP/22 de qualquer origem IPv4 | Regra 40 precedia regra 100 ALLOW | Removida apenas a regra 40 de entrada | EC2 Instance Connect e hostname web-server |

A hipótese inicial de roteamento nasceu da leitura do aviso no console, e a segunda foi formulada pela inspeção da NACL no terminal. As correções foram feitas por AWS CLI, sem reiniciar o servidor.

### Evidência HTTP
![Resposta real do servidor após correção](evidence/http-success.png)

### Evidência SSH
![Hostname real após conexão](evidence/ssh-hostname.png)

## Observabilidade e análise
Foi criado um bucket S3, seguido de Flow Log no nível da VPC com TrafficType ALL, estado ACTIVE e entrega SUCCESS. A agregação máxima configurada era de 600 segundos. Foram baixados e descompactados nove arquivos (108 KiB de espaço em disco informado por ls).

![Contagem real dos registros rejeitados](evidence/reject-count.png)

Foram identificados 600 registros REJECT no conjunto analisado, dos quais quatro tinham destino TCP/22; três pertenciam à ENI do servidor web, confirmada via describe-network-interfaces. Os IPs de origem dos três registros pertenciam ao intervalo de EC2 Instance Connect indicado pelo console. Identificadores de conta, recursos e endereços reais foram omitidos.

| Horário BRT | Ação | Pacotes | Bytes |
|---|---|---:|---:|
| 16:21:38 | REJECT | 2 | 120 |
| 16:22:04 | REJECT | 1 | 60 |
| 16:23:03 | REJECT | 3 | 180 |
| ~16:29 | Remoção da regra 40 | — | — |
| 16:30:34 | ACCEPT | 27 | 2972 |
| 16:31:34 | ACCEPT | 12 | 904 |

Os horários são inícios de registros agregados (não necessariamente sessões distintas). O sucesso de SSH foi confirmado separadamente pelo hostname. Flow Logs não revelam diretamente o número da regra que bloqueou um pacote; a conclusão depende da correlação com a configuração observada.

## Comandos úteis
Veja [commands.md](commands.md), com parâmetros substituíveis e comandos de diagnóstico, correção e análise.

## Lições aprendidas
- Um IP público não substitui uma rota direta ao Internet Gateway.
- Security Groups são stateful; NACLs são stateless e avaliam a primeira regra correspondente em ordem crescente.
- Uma regra DENY na NACL pode bloquear tráfego permitido no Security Group.
- Filtrar campos exatos com awk evita falsos positivos de um grep genérico pela porta 22.
- Em produção, restringir SSH a origens autorizadas ou utilizar acesso privado/SSM; não replicar permissões abertas do ambiente didático.
- Separar validação de conectividade de validação da aplicação; usar logs para confirmar o efeito da intervenção.

## Referências
- [VPC Flow Logs](https://docs.aws.amazon.com/vpc/latest/userguide/flow-logs.html)
- [AWS CLI: create-route](https://docs.aws.amazon.com/cli/latest/reference/ec2/create-route.html)
- [AWS CLI: delete-network-acl-entry](https://docs.aws.amazon.com/cli/latest/reference/ec2/delete-network-acl-entry.html)

As imagens são recortes das capturas de execução pessoal, não do material didático. Nenhuma credencial foi incluída.
