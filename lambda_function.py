import json
import boto3

s3 = boto3.client('s3')
DEST_BUCKET = "event-pipeline-processed-data"

def lambda_handler(event, context):
    for record in event['Records']:
        source_bucket = record['s3']['bucket']['name']
        key = record['s3']['object']['key']
        obj = s3.get_object(Bucket=source_bucket, Key=key)
        data = json.loads(obj['Body'].read())
        processed = {"device": data.get("device"), "temperature": data.get("temp")}
        s3.put_object(
            Bucket=DEST_BUCKET,
            Key=key.replace("raw-data", "processed-data"),
            Body=json.dumps(processed)
        )
    return {
        "statusCode": 200,
        "body": "Processed data stored – updated via CI/CD"

    }

