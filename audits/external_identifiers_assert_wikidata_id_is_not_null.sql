AUDIT (
  name external_identifiers_assert_all_ids_are_not_null
);

SELECT
  id,
  type,
  external_id
FROM ror.external_ids
WHERE
  external_id IS NULL
