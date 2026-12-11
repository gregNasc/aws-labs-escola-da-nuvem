# Amazon S3 — Secure File Sharing and Event Notifications

**Data:** 11/12/2026 | **Região:** us-west-2 (Oregon) | **Status:** testes principais concluídos

Relato autoral de laboratório prático da Escola da Nuvem. Não é material oficial nem comprovação de certificação.

## Objetivo

Compartilhar imagens de produtos com um colaborador externo autenticado, limitando operações ao prefixo `images/`, e notificar o administrador por e-mail quando arquivos forem adicionados ou removidos.

## Arquitetura

```mermaid
flowchart LR
  A["EC2 — CLI Host"] -->|AWS CLI autenticada| B["Amazon S3 — images/"]
  U["IAM — mediacouser / grupo mediaco"] -->|GetObject, PutObject, DeleteObject| B
  B -->|ObjectCreated / ObjectRemoved| C["Amazon SNS — s3NotificationTopic"]
  C --> D["E-mail do administrador"]
  U -.->|ACL pública negada| E["Block Public Access"]
```

## Execução

1. Criação do bucket privado e sincronização das imagens iniciais.
2. Revisão do grupo IAM `mediaco` e das permissões herdadas pelo usuário `mediacouser`. Operações de objetos restritas ao prefixo de imagens; não é necessário conceder administração do bucket.
3. Criação do tópico SNS e inscrição por e-mail. A política do tópico permite `sns:Publish` ao serviço S3, limitada ao bucket e à conta autorizados.
4. Configuração de notificações de criação e remoção de objetos, filtradas pelo prefixo `images/`.
5. Testes com a identidade do colaborador e verificação dos e-mails.

## Troubleshooting

O uso literal de marcadores com sinais de menor/maior em Bash e a formatação do ARN causaram falhas. O ARN precisa ter um identificador de conta de 12 dígitos e um tópico válido na região do bucket. Após corrigir o ARN, a validação do destino ainda falhou; a política de publicação do SNS resolveu o problema.


## Validação

| Teste | Resultado observado |
|---|---|
| Notificação inicial | s3:TestEvent recebido às 12:43:59 BRT |
| Upload Caramel-Delight.jpg | Sucesso; AES256 (SSE-S3) |
| Leitura Donuts.jpg | Sucesso; 380.753 bytes; SSE-S3 |
| Remoção Strawberry-Tarts.jpg | Sucesso |
| Alteração de ACL para public-read | AccessDenied; BlockPublicAcls impediu ACL pública |
| Notificação de upload | ObjectCreated:Put às 12:51:22 BRT |
| Notificação de remoção | ObjectRemoved:Delete às 12:52:19 BRT |

![Evento de criação entregue](evidence/object-created-event.png)
![Evento de remoção entregue](evidence/object-removed-event.png)

## Arquivos reproduzíveis

- [Comandos AWS CLI](commands.md) — exemplos reconstruídos.
- [Configuração de eventos](s3-event-notification.json).
- [Política SNS](sns-topic-policy.json).
- [Exemplo de política IAM limitada ao prefixo](media-user-policy.json) — exemplo autoral, não cópia integral da política do curso.

Substitua os marcadores fictícios antes da execução. Use exclusivamente um ambiente autorizado e evite credenciais de longa duração em produção.

## Lições aprendidas

- IAM controla a autorização, enquanto SSE-S3 protege dados em repouso.
- Uma integração entre serviços também requer autorização no destino.
- Eventos S3 não são garantidos exatamente uma vez; consumidores devem tolerar duplicatas e possíveis mudanças de ordem.
- Para o gerenciadorEstoque, o padrão pode ser empregado para anexos e documentos privados, com permissões específicas por contexto e notificações de alterações.

As duas evidências visuais são recortes de capturas pessoais de execução com identificadores e dados sensíveis ocultados. Encerramento do ambiente não confirmado no registro.
