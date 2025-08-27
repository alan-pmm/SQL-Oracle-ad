SET DEFINE OFF

PROMPT deletion ref data.

BEGIN
  FOR rec IN
    (
      SELECT table_name FROM all_tables WHERE owner = 'ALAIN' AND table_name LIKE 'REF_%'
    )
  LOOP
    EXECUTE immediate 'DROP TABLE  '||rec.table_name || ' CASCADE CONSTRAINTS';
    COMMIT;
  END LOOP;
END;
/
PROMPT Ref tables deleted.

EXIT;
