import json
import random
from datetime import datetime, timezone

def lambda_handler(event, context):
    # Generates sample telemetry/game data on every call
    payload = {
        "timestamp": datetime.now(timezone.utc).isoformat(),
        "status": "ONLINE",
        "mined_ore": random.randint(1, 10),
        "message": "AWS Stockholm (eu-north-1) pipeline active!"
    }
    return {
        "statusCode": 200,
        "headers": {
            "Content-Type": "application/json",
            "Access-Control-Allow-Origin": "*"
        },
        "body": json.dumps(payload)
    }
