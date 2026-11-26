MODEL (
  name ror.wikidata_lookup,
  kind INCREMENTAL_BY_UNIQUE_KEY (
    unique_key ror
  ),
  grains (id, wikidata),
  references (external_ids.id AS ror),
  columns (
    ror text,
    wikidata text,
  )
);

SELECT
  id as ror,
  external_id as wikidata,
FROM ror.external_ids
WHERE type = 'wikidata'
;
