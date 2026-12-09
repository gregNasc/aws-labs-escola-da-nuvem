# Comandos do laboratório

Reconstrução dos comandos do registro de estudo. Execute somente em uma conta de laboratório autorizada e na pasta que contém os arquivos deste lab. Não versione credenciais.

```bash
aws configure
# Access Key e Secret Key fornecidas pelo lab; região us-west-2; saída json
aws sts get-caller-identity
BUCKET="s3-challenge-$(date +%s)-$RANDOM"
aws s3 mb "s3://$BUCKET" --region us-west-2
aws s3 ls
aws s3api get-public-access-block --bucket "$BUCKET"
aws s3 cp teste.html "s3://$BUCKET/teste.html" --content-type text/html
aws s3 ls "s3://$BUCKET/"
aws s3api head-object --bucket "$BUCKET" --key teste.html
URL="https://$BUCKET.s3.us-west-2.amazonaws.com"
curl -I "$URL/teste.html" # esperado 403
# Apenas neste bucket de laboratório, com dados fictícios:
aws s3api put-public-access-block --bucket "$BUCKET" \
  --public-access-block-configuration 'BlockPublicAcls=true,IgnorePublicAcls=true,BlockPublicPolicy=false,RestrictPublicBuckets=false'
sed "s/SEU_BUCKET_UNICO/$BUCKET/g" bucket-policy.json > policy-local.json
aws s3api put-bucket-policy --bucket "$BUCKET" --policy file://policy-local.json
# Abrir $URL/teste.html e $URL/ no navegador.
aws s3 ls "s3://$BUCKET/" --recursive --human-readable --summarize
aws s3 ls "s3://$BUCKET/" --no-sign-request # esperado AccessDenied
echo "Arquivo privado de teste" > privado.txt
aws s3 cp privado.txt "s3://$BUCKET/privado.txt"
curl -I "$URL/teste.html" # 200 OK
curl -I "$URL/privado.txt" # 403 Forbidden
```

Se a política for bloqueada por configurações da conta, não desative controles globais: consulte o responsável pelo ambiente. Após a validação, encerre o lab pela plataforma. Em ambiente próprio, revogue a política pública e restaure os quatro controles de proteção antes de remover os recursos de teste.
