
--Top 5 purchasers by titems
SELECT p.person_id, p.firstname, p.lastname, ah.purchase_count
FROM (
    SELECT person_id, COUNT(*) AS purchase_count
    FROM a_order_history
    GROUP BY person_id
    ORDER BY purchase_count DESC
    --FETCH FIRST 5 ROWS ONLY
) ah
JOIN a_person p ON p.person_id = ah.person_id
WHERE ROWNUM <= 5
;


--Top 5 purchasers by torders
SELECT p.person_id, p.firstname, p.lastname, ah.purchase_count
FROM (
    SELECT person_id, COUNT(DISTINCT order_id) AS purchase_count
    FROM a_order_history
    GROUP BY person_id
    ORDER BY purchase_count DESC
    --FETCH FIRST 5 ROWS ONLY
) ah
JOIN a_person p ON p.person_id = ah.person_id
WHERE ROWNUM <= 5
;

--Top 5 people with no sales
SELECT *
FROM 
    (
    SELECT p.person_id, p.firstname, p.lastname, COALESCE(COUNT(ah.person_id), 0) AS purchase_count
    FROM a_person p
    LEFT JOIN a_order_history ah ON p.person_id = ah.person_id
    WHERE ah.person_id IS NULL
    GROUP BY p.person_id, p.firstname, p.lastname
    ORDER BY purchase_count DESC) ah
WHERE ROWNUM <= 5
;

--Monthly Sales for one  inndividual
SELECT
  TO_CHAR(order_date, 'YYYY-MM') AS purchase_month,
  COUNT(DISTINCT order_id) AS purchase_order_count,
  COUNT(1) AS purchase_item_count
FROM
  a_order_history
WHERE person_id = :person_id
GROUP BY TO_CHAR(order_date, 'YYYY-MM')
ORDER BY purchase_month;

--Monthly sales for all
SELECT
  TO_CHAR(order_date, 'YYYY-MM') AS purchase_month,
  COUNT(1) AS purchase_count
FROM
  a_order_history
GROUP BY TO_CHAR(order_date, 'YYYY-MM')
ORDER BY purchase_month;


SELECT * FROM dual;
