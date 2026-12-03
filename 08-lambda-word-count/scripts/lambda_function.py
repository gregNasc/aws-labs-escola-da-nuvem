"""Original reference implementation; not the recovered course script."""
import os
from urllib.parse import unquote_plus
import boto3

def lambda_handler(event, context):
    s3 = boto3.client("s3")
    sns = boto3.client("sns")
    for record in event["Records"]:
        bucket = record["s3"]["bucket"]["name"]
        key = unquote_plus(record["s3"]["object"]["key"])
        body = s3.get_object(Bucket=bucket, Key=key)["Body"].read()
        count = len(body.decode("utf-8-sig").split())
        sns.publish(TopicArn=os.environ["SNS_TOPIC_ARN"],
                    Subject="Word Count Result", Message=f"{key}: {count} words")
    return {"statusCode": 200}
