# AWS CLI — comandos de referência

Exemplos reconstruídos da configuração do console. Substitua os identificadores fictícios, usando somente uma conta de laboratório autorizada. A instância deve ser gerenciada pelo SSM e possuir as permissões necessárias para logs, métricas e leitura do parâmetro.

```bash
export AWS_DEFAULT_REGION=us-west-2
INSTANCE_ID="i-00000000000000000"
TOPIC_ARN="arn:aws:sns:us-west-2:000000000000:Default_CloudWatch_Alarms_Topic"

aws ssm send-command --document-name AWS-ConfigureAWSPackage --instance-ids "$INSTANCE_ID" --parameters '{"action":["Install"],"name":["AmazonCloudWatchAgent"],"version":["latest"]}'
# Aguarde Success antes da etapa seguinte.
aws ssm put-parameter --name Monitor-Web-Server --type String --value file://cloudwatch-agent-config.json
aws ssm send-command --document-name AmazonCloudWatch-ManageAgent --instance-ids "$INSTANCE_ID" --parameters '{"action":["configure"],"mode":["ec2"],"optionalConfigurationSource":["ssm"],"optionalConfigurationLocation":["Monitor-Web-Server"],"optionalRestart":["yes"]}'

aws logs put-metric-filter --log-group-name HttpAccessLog --filter-name 404Errors --filter-pattern '[ip, id, user, timestamp, request, status_code=404, size]' --metric-transformations metricName=404Errors,metricNamespace=LogMetrics,metricValue=1
# Período efetivamente observado: 300 s; para o roteiro original, 60 s.
aws cloudwatch put-metric-alarm --alarm-name '404 Errors' --namespace LogMetrics --metric-name 404Errors --statistic Sum --period 300 --threshold 5 --comparison-operator GreaterThanOrEqualToThreshold --evaluation-periods 1 --datapoints-to-alarm 1 --alarm-actions "$TOPIC_ARN" --treat-missing-data missing
aws cloudwatch list-metrics --namespace CWAgent

aws events put-rule --name Instance_Stopped_Terminated --event-pattern file://event-pattern.json --event-bus-name default
# Antes de associar o SNS, autorize events.amazonaws.com a publicar no tópico conforme a documentação e a política da conta.
aws events put-targets --rule Instance_Stopped_Terminated --event-bus-name default --targets "Id=Notify,Arn=$TOPIC_ARN"

# AWS Config: pressupõe recorder e delivery channel já configurados.
aws configservice describe-compliance-by-config-rule --config-rule-names required-tags ec2-volume-inuse-check
```

No console AWS Config, adicionar as regras gerenciadas REQUIRED_TAGS (tag1Key=project) e EC2_VOLUME_INUSE_CHECK. Para disparar o EventBridge, usar exclusivamente a instância descartável do laboratório.
