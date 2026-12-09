# Amazon S3 — Object Storage, Encryption and Access Control

**Data:** 09/12/2026 | **Região:** us-west-2 (Oregon) | **Status:** objetivos técnicos concluídos  
Relato autoral de laboratório prático da Escola da Nuvem, não material oficial nem comprovação de certificação.

## Objetivo

Criar um bucket pelo AWS CLI, armazenar um HTML, verificar a criptografia em repouso e conceder leitura anônima exclusivamente ao objeto escolhido. Validar também a ausência de permissão de listagem anônima e a proteção de um segundo objeto.

## Arquitetura

```mermaid
flowchart TD
    CLI["EC2 — CLI Host"] -->|AWS CLI autenticada| S3["Amazon S3 — bucket"]
    WEB["Navegador / curl anônimo"] -->|HTTPS| S3
    S3 --> POLICY["Bucket Policy — GetObject específico"]
    POLICY -->|200 OK| HTML["teste.html — SSE-S3"]
    POLICY -->|403 Forbidden| PRIVATE["privado.txt"]
    POLICY -->|AccessDenied| LIST["ListBucket anônimo"]
```

## Execução e evidências

### 1. Autenticação e criação
Configuração da CLI com região us-west-2 e formato JSON; identidade confirmada por STS. O bucket foi criado com nome único e os quatro controles de Block Public Access inicialmente ativos.

![Identidade STS com valores ocultados](evidence/identity.png)
![Criação e proteção inicial](evidence/bucket-created.png)

### 2. Upload e criptografia
O HTML foi enviado com Content-Type text/html. A consulta head-object mostrou 472 bytes e ServerSideEncryption AES256 (SSE-S3).

![Upload e metadados](evidence/upload-metadata.png)

### 3. Acesso antes da autorização
O acesso anônimo ao HTML foi negado.

![AccessDenied inicial](evidence/private-access.png)

### 4. Acesso público limitado
No bucket de laboratório, a configuração proposta mantém BlockPublicAcls e IgnorePublicAcls ativos e desativa BlockPublicPolicy e RestrictPublicBuckets. A política concede somente s3:GetObject para a chave teste.html, sem s3:ListBucket. A configuração exata da política não aparece nas capturas; os comandos foram reconstruídos do registro da execução e os resultados de acesso foram comprovados.

![HTML acessível](evidence/public-html.png)
![Listagem pelo navegador negada](evidence/bucket-denied.png)

### 5. Testes positivos e negativos
A listagem autenticada antes da criação do segundo objeto mostrou um arquivo de 472 bytes. A listagem sem assinatura retornou AccessDenied. Após inserir privado.txt, curl -I retornou 200 para teste.html e 403 para privado.txt.

![Listagem autenticada e anônima](evidence/cli-listing.png)
![Validação HTTP de ambos os objetos](evidence/http-validation.png)

| Teste | Resultado observado |
|---|---|
| STS get-caller-identity | Sucesso |
| Criação e upload | Sucesso |
| Criptografia do HTML | AES256 |
| Acesso inicial ao HTML | AccessDenied |
| Acesso público após política | HTML renderizado / HTTP 200 |
| Listagem autenticada | 1 objeto, 472 bytes (antes do segundo upload) |
| Listagem sem assinatura | AccessDenied |
| Acesso anônimo ao privado.txt | HTTP 403 |

## Arquivos reproduzíveis
- [Comandos AWS CLI](commands.md)
- [HTML de teste](teste.html)
- [Bucket Policy JSON](bucket-policy.json) — substituir o nome fictício pelo bucket de teste.

## Lições aprendidas
- Criptografia em repouso e autorização são controles independentes.
- A política pública pode se limitar a uma chave; não concede automaticamente listagem ou escrita.
- O Block Public Access efetivo considera também controles da conta; não alterar proteções de toda a conta para este desafio.
- Em produção, manter dados privados e utilizar acesso autorizado ou URLs pré-assinadas para documentos, como termos e notas fiscais do gerenciadorEstoque.
- Em ambiente autorizado, encerrar o laboratório ou remover a política pública ao terminar. O encerramento não consta nas evidências.

## Referências
- [AWS CLI S3](https://docs.aws.amazon.com/cli/latest/reference/s3/)
- [Amazon S3 Block Public Access](https://docs.aws.amazon.com/AmazonS3/latest/userguide/access-control-block-public-access.html)
- [Criptografia SSE-S3](https://docs.aws.amazon.com/AmazonS3/latest/userguide/UsingServerSideEncryption.html)

As oito imagens são capturas pessoais da execução, com identificadores e valores sensíveis ocultados por máscaras opacas. Nenhuma credencial ou material didático original foi publicado.
