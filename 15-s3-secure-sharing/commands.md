# AWS CLI — comandos de referência

Exemplos reconstruídos; substitua variáveis por recursos do seu próprio ambiente autorizado. Não cole credenciais no código.

```bash
export AWS_DEFAULT_REGION=us-west-2
BUCKET="cafe-exemplo-nome-unico"
aws sts get-caller-identity
aws s3 mb "s3://$BUCKET"
aws s3 sync ~/initial-images/ "s3://$BUCKET/images/"
aws s3 ls "s3://$BUCKET/images/" --human-readable --summarize
# Crie um tópico Standard e confirme a inscrição por e-mail.
aws sns create-topic --name s3NotificationTopic
# Substitua marcadores nos JSONs antes de aplicar.
aws s3api put-bucket-notification-configuration --bucket "$BUCKET" --notification-configuration file://s3-event-notification.json
aws s3api get-bucket-notification-configuration --bucket "$BUCKET"

# Testes com perfil autorizado do colaborador, previamente configurado:
aws sts get-caller-identity --profile mediacouser
aws s3api put-object --bucket "$BUCKET" --key images/Caramel-Delight.jpg --body ~/new-images/Caramel-Delight.jpg --profile mediacouser
aws s3api get-object --bucket "$BUCKET" --key images/Donuts.jpg Donuts.jpg --profile mediacouser
aws s3api delete-object --bucket "$BUCKET" --key images/Strawberry-Tarts.jpg --profile mediacouser
# Teste negativo somente no laboratório: espera-se AccessDenied.
aws s3api put-object-acl --bucket "$BUCKET" --key images/Donuts.jpg --acl public-read --profile mediacouser
```

Antes de configurar os eventos, autorize a publicação S3 no tópico SNS mantendo as demais permissões legítimas necessárias. Não desabilite Block Public Access para compartilhar arquivos privados.
