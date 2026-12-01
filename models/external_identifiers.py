import pandas as pd
from sqlmesh import model


@model(
    "ror.external_ids",
    depends_on=["ror.json_raw"],
    audits=["external_identifiers_assert_all_ids_are_not_null"],
    columns={
        "id": "text",
        "type": "text",
        "preferred": "bool",
        "external_id": "text",
    },
)
def execute(context, **kwargs) -> pd.DataFrame:
    table = context.resolve_table("ror.json_raw")
    df = context.fetchdf(f"SELECT * FROM {table}")
    results = {"id": [],
               "type": [],
               "preferred": [],
               "external_id": []}

    for json_dict in df["json"]:
        for external_id_dict in json_dict["external_ids"]:
            for value in external_id_dict["all"]:
                results["id"].append(json_dict["id"])
                results["type"].append(external_id_dict["type"])
                bool_preferred = external_id_dict["preferred"] == value
                results["preferred"].append(bool_preferred)
                results["external_id"].append(value)

    return pd.DataFrame.from_dict(results)
