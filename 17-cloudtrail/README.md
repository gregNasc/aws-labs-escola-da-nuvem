# AWS CloudTrail — Security Incident Investigation and Remediation

**11/12/2026 · Oregon · Simulação da Escola da Nuvem**

A página inicial do Café passou a exibir uma ilustração no lugar da foto de pães. Ao revisar a instância, encontrei uma regra que permitia SSH de qualquer IPv4. Investiguei as duas mudanças separadamente.

## Operation Monkey Man · Linha do tempo

Em 11 de dezembro, o histórico do CloudTrail permitiu distinguir uma mudança de configuração das consultas que vieram depois. Horários em UTC.

```mermaid
sequenceDiagram
    participant I as Identidade chaos
    participant E as API do EC2
    participant H as Histórico do CloudTrail
    participant A as Amostra do Athena
    I->>E: 22h54min07s · Autoriza SSH público
    E-->>H: Autorização registrada
    Note over H,A: Intervalo de 64 segundos
    Note over A: 22h55min11s · Primeiro evento disponível
    I->>E: Consultas periódicas aos grupos
    Note over A: 23h16min34s · Fim da amostra de 370 eventos
```

## Como a investigação chegou à identidade

```mermaid
flowchart TD
  API[Chamadas à API do EC2] --> H[Histórico do CloudTrail]
  H --> C[AWS CLI e Python]
  API --> T[Trilha multirregional]
  T --> S[Logs JSON compactados no S3]
  S --> A[Athena e SQL]
  S --> G[Linux e grep]
  C --> R[Correlação por horário e identidade]
  A --> R
  G --> R
  L[Autenticações do Linux] --> R
```

Configurei a trilha para eventos de gerenciamento de leitura e escrita, com SSE-KMS e validação de integridade. Comparei os arquivos baixados do S3 com o histórico regional.

| Evidência em UTC | Resultado |
| --- | --- |
| 22:54:07 · histórico do CloudTrail | A identidade IAM `chaos` chamou `AuthorizeSecurityGroupIngress` para o grupo do Café, TCP 22, origem `0.0.0.0/0`. O evento não registrou erro. |
| 22:55:11 a 23:16:34 · Athena | 370 eventos na primeira contagem, dos quais 118 eram de `chaos`. |
| Consulta posterior · Athena | 145 chamadas `DescribeSecurityGroups` da mesma identidade, com intervalos observados de 10 a 11 segundos. |

**Por que o SQL retornou zero linhas?** O primeiro evento da amostra veio 64 segundos depois da autorização. O histórico permitiu recuperar o evento que faltava nos arquivos consultados. A causa da lacuna permanece indeterminada.

O IP de origem da autorização correspondia ao servidor do Café e o cliente informou AWS CLI v2. As consultas repetidas vinham do IP da segunda instância, com AWS CLI v1. A origem da consulta de leitura teria levado a uma conclusão errada sobre a escrita.

## Evidências do servidor e recuperação

- O UID 1001 da conta Linux `chaos-user` aparecia como proprietário da imagem e do backup. Os registros examinados mostravam sessões de `ec2-user` apenas. A autoria da troca da imagem permanece sem comprovação.
- Verifiquei os processos antes de remover a conta local. Confirmei a ausência da conta com `id`.
- O resultado de `sshd -T` mostrou chave pública habilitada, senha e autenticação interativa desabilitadas. Uma nova sessão com chave funcionou.
- A tela de edição mostrava o IPv4 de origem da sessão com máscara /32. Faltou evidência da regra salva e de uma nova conexão após essa mudança.
- Restaurei a imagem a partir do backup e verifiquei visualmente o retorno da foto original. O IAM confirmou a desativação da chave e a exclusão de `chaos`.

## Como reproduzir a análise

Em um laboratório autorizado, execute [a consulta ao histórico](historico.sh) com Bash, AWS CLI e Python 3. Ajuste a janela UTC para outro exercício. O script resume apenas as regras de entrada para SSH público. No Athena, substitua `cloudtrail_logs_lab` pelo nome da tabela externa e execute [as consultas](analise.sql) individualmente. Mantenha os resultados fora do prefixo dos logs.

As evidências acima foram transcritas sem dados de conta, chaves ou endereços das máquinas.
