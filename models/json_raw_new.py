import json
import pandas as pd
from sqlmesh import model


@model(
    "ror.json_raw_new",
     columns={       
         "json_new": "jsonb",    
     },
)

def execute(context, **kwargs) -> pd.DataFrame:
    with open('v2.17-2026-12-14-ror-data.json') as json_file:
        records = json.load(json_file)
    json_objs = list(map(json.dumps, records))
    return pd.DataFrame(data = {"json_new": json_objs}, columns = ["json_new"])
