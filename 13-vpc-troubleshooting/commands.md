# Comandos do laboratório

Exemplos baseados nos comandos executados. Substitua os valores entre aspas antes de usar. Execute alterações somente em uma VPC de laboratório autorizada. Não versione credenciais.

```bash
aws configure
# Região us-west-2; saída json; credenciais fornecidas pelo laboratório
export AWS_DEFAULT_REGION=us-west-2
BUCKET='SEU_BUCKET_UNICO'
VPC_ID='SEU_VPC_ID'
SUBNET_ID='SUA_SUBNET_ID'
WEB_IP='IP_PUBLICO_DO_SERVIDOR'
WEB_PRIVATE_IP='IP_PRIVADO_DO_SERVIDOR'
RT_ID='SUA_ROUTE_TABLE_ID'
IGW_ID='SEU_IGW_ID'
ACL_ID='SUA_NACL_ID'

aws s3api create-bucket --bucket "$BUCKET" --region us-west-2 --create-bucket-configuration LocationConstraint=us-west-2
aws ec2 describe-vpcs --filters "Name=tag:Name,Values=VPC1" --query 'Vpcs[*].[VpcId,Tags[?Key==`Name`].Value,CidrBlock]'
aws ec2 create-flow-logs --resource-type VPC --resource-ids "$VPC_ID" --traffic-type ALL --log-destination-type s3 --log-destination "arn:aws:s3:::$BUCKET"
aws ec2 describe-flow-logs

aws ec2 describe-instances --filters "Name=tag:Name,Values=Cafe Web Server" --query 'Reservations[*].Instances[*].{InstanceId:InstanceId,State:State.Name,PublicIP:PublicIpAddress,PrivateIP:PrivateIpAddress,SecurityGroups:SecurityGroups,SubnetId:SubnetId}'
aws ec2 describe-route-tables --filters "Name=association.subnet-id,Values=$SUBNET_ID"
aws ec2 describe-internet-gateways --filters "Name=attachment.vpc-id,Values=$VPC_ID"
# Confirmada ausência da rota padrão:
aws ec2 create-route --route-table-id "$RT_ID" --destination-cidr-block 0.0.0.0/0 --gateway-id "$IGW_ID"
aws ec2 describe-route-tables --route-table-ids "$RT_ID" --query 'RouteTables[*].Routes'

aws ec2 describe-network-acls --filters "Name=association.subnet-id,Values=$SUBNET_ID"
# Confirmada regra 40 DENY de entrada TCP/22 no LAB:
aws ec2 delete-network-acl-entry --network-acl-id "$ACL_ID" --rule-number 40 --ingress
aws ec2 describe-network-acls --network-acl-ids "$ACL_ID" --query 'NetworkAcls[*].Entries'
# Via EC2 Instance Connect na instância web: hostname

mkdir -p ~/flowlogs
cd ~/flowlogs
aws s3 ls "s3://$BUCKET/" --recursive
aws s3 cp "s3://$BUCKET/" . --recursive
find . -name '*.gz'
# Entre no diretório de data retornado pelo find:
# cd AWSLogs/ACCOUNT_ID/vpcflowlogs/us-west-2/YYYY/MM/DD/
gunzip *.gz
head -n 5 *.log | head -n 10
grep -rn REJECT . | wc -l
awk '$7 == 22 && $8 == 6 && $13 == "REJECT"' *.log
awk -v ip="$WEB_PRIVATE_IP" '$5 == ip && $7 == 22 && $8 == 6 && $13 == "ACCEPT"' *.log
aws ec2 describe-network-interfaces --filters "Name=association.public-ip,Values=$WEB_IP" --query 'NetworkInterfaces[*].[NetworkInterfaceId,Association.PublicIp,PrivateIpAddress]'
TZ=America/Sao_Paulo date -d @1796498498
```

A primeira tentativa de exclusão usou a opção incorreta --no-egress e retornou Unknown options. A sintaxe validada foi --ingress. Encerrar o laboratório pela plataforma após concluir.
