MODEL (
  name ror.wikidata_lookup,
  audits (assert_wikidata_id_is_not_null),
  kind VIEW,
  --kind INCREMENTAL_BY_UNIQUE_KEY (
    --unique_key ror
  --),
  --grains (id, wikidata),
  --references (external_ids.id AS ror),
  columns (
    ror text,
    wikidata text,
    wikidata_url text,
    updated datetime,
  )
);

SELECT
  id as ror,
  external_id as wikidata,
  'https://www.wikidata.org/wiki/' || external_id as wikidata_url,
  u.updated as updated,
FROM ror.external_ids, (select values::datetime as updated from ror.meta where keys = '"updated"') as u
WHERE type = 'wikidata'
;
