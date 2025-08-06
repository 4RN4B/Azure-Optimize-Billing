import logging
import azure.functions as func
import os
import json
from datetime import datetime, timedelta
from azure.cosmos import CosmosClient
from azure.storage.blob import BlobServiceClient

def main(mytimer: func.TimerRequest) -> None:
    cosmos = CosmosClient.from_connection_string(os.environ['COSMOS_CONN'])
    database = cosmos.get_database_client("billingdb")
    container = database.get_container_client("billingrecords")

    storage = BlobServiceClient.from_connection_string(os.environ["AzureWebJobsStorage"])
    blob_container = storage.get_container_client(os.environ["ARCHIVE_CONTAINER"])

    old_records = container.query_items(
        query="SELECT * FROM c WHERE c._ts < @ts",
        parameters=[{"name": "@ts", "value": int((datetime.utcnow() - timedelta(days=90)).timestamp())}],
        enable_cross_partition_query=True
    )

    for record in old_records:
        blob_container.upload_blob(f"{record['id']}.json", json.dumps(record), overwrite=True)
        container.delete_item(record, partition_key=record['userId'])