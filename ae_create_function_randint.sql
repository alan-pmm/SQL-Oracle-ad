CREATE OR REPLACE FUNCTION my_fx_randint (param1 NUMBER, param2 NUMBER)
RETURN NUMBER
AS
  randout NUMBER;
  my_sec NUMBER;
  my_min NUMBER;
  my_millis NUMBER;
BEGIN
  SELECT 
    EXTRACT(SECOND FROM current_timestamp),
    EXTRACT(MINUTE FROM current_timestamp),
    TO_NUMBER(TO_CHAR(current_timestamp, 'FF3'))
  INTO my_sec, my_min, my_millis
  FROM dual;

  randout := ROUND(
    ABS(
      COS(param1 * my_sec) *
      SIN(param2 * my_min) *
      TAN(my_millis + param1) *
      COS(my_sec * my_min * param2)
    ) * param2 + 1
  );

  RETURN LEAST(randout, param2);
END my_fx_randint;
/
PROMPT Function my_fx_randint created.
EXIT;