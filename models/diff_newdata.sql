MODEL (
  name ror.diff_newdata,
  kind VIEW,
  columns (
    json_diff TEXT,    
  )
);

SELECT * FROM ror.json_raw_new
    EXCEPT
SELECT * FROM ror.json_raw
