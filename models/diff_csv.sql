MODEL (
  name ror.diff_csv,
  kind VIEW 
);

SELECT * FROM ror.csv_raw_new
    EXCEPT
SELECT * FROM ror.csv_raw
