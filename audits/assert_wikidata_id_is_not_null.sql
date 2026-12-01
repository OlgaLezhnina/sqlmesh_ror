AUDIT (
  name assert_wikidata_id_is_not_null
);

SELECT
  wikidata
FROM ror.wikidata_lookup
WHERE
  wikidata IS NULL
