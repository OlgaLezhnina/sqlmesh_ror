MODEL (
  name ror.wikidata_lookup,
  audits (
    assert_wikidata_id_is_not_null
  ),
  kind VIEW,
  columns (
    ror TEXT,
    wikidata TEXT,
    wikidata_url TEXT,
    updated TIMESTAMP
  )
);

SELECT
  id AS ror,
  external_id AS wikidata,
  'https://www.wikidata.org/wiki/' || external_id AS wikidata_url,
  u.updated AS updated
FROM ror.external_ids, (
  SELECT
    values::TIMESTAMP AS updated
  FROM ror.meta
  WHERE
    keys = '"updated"'
) AS u
WHERE
  type = 'wikidata'
