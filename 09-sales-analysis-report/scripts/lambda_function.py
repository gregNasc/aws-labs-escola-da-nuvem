"""Illustrative implementation using a synthetic CSV schema: product,quantity,unit_price."""
import csv
import io
import os
from decimal import Decimal
from urllib.parse import unquote_plus
import boto3

def lambda_handler(event, context):
    s3, sns = boto3.client("s3"), boto3.client("sns")
    for record in event["Records"]:
        bucket = record["s3"]["bucket"]["name"]
        key = unquote_plus(record["s3"]["object"]["key"])
        body = s3.get_object(Bucket=bucket, Key=key)["Body"].read()
        rows = list(csv.DictReader(io.StringIO(body.decode("utf-8-sig"))))
        total = sum((Decimal(r["quantity"]) * Decimal(r["unit_price"]) for r in rows), Decimal(0))
        sns.publish(TopicArn=os.environ["SNS_TOPIC_ARN"], Subject="Sales report",
                    Message=f"Rows: {len(rows)}\nTotal: {total:.2f}")
    return {"statusCode": 200}
