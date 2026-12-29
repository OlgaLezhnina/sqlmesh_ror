MODEL (
  name ror.diff_newdata,
  kind VIEW,
  columns (
    json JSONB,    
  )
);

SELECT * FROM ror.json_raw_new
    EXCEPT
SELECT * FROM ror.json_raw
