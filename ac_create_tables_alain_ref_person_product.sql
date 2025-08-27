--REFERENCIAL TABLES--TEMP TABLES

--TABLE PERSON
CREATE TABLE ALAIN.ref_firstname(ref_firstname VARCHAR(50));
INSERT ALL
  INTO ALAIN.ref_firstname(ref_firstname) VALUES ('Yves')
  INTO ALAIN.ref_firstname(ref_firstname) VALUES ('Rob')
  INTO ALAIN.ref_firstname(ref_firstname) VALUES ('Tom')
  INTO ALAIN.ref_firstname(ref_firstname) VALUES ('Ana')
  INTO ALAIN.ref_firstname(ref_firstname) VALUES ('Ben')
  INTO ALAIN.ref_firstname(ref_firstname) VALUES ('Tania')
  INTO ALAIN.ref_firstname(ref_firstname) VALUES ('Patty')
  INTO ALAIN.ref_firstname(ref_firstname) VALUES ('Ron')
  INTO ALAIN.ref_firstname(ref_firstname) VALUES ('Marc')
SELECT * FROM DUAL;

CREATE TABLE ALAIN.ref_lastname(ref_lastname VARCHAR(50));
INSERT ALL
  INTO ALAIN.ref_lastname(ref_lastname) VALUES ('Agat')
  INTO ALAIN.ref_lastname(ref_lastname) VALUES ('Dupui')
  INTO ALAIN.ref_lastname(ref_lastname) VALUES ('Tomson')
  INTO ALAIN.ref_lastname(ref_lastname) VALUES ('Aneth')
  INTO ALAIN.ref_lastname(ref_lastname) VALUES ('Hawn')
  INTO ALAIN.ref_lastname(ref_lastname) VALUES ('Bradl')
  INTO ALAIN.ref_lastname(ref_lastname) VALUES ('Kamov')
SELECT * FROM DUAL;

--TABLE PRODUCT
CREATE TABLE ALAIN.ref_product_name(ref_product_name VARCHAR(50));
INSERT ALL
  INTO ALAIN.ref_product_name(ref_product_name) VALUES ('Trouser')
  INTO ALAIN.ref_product_name(ref_product_name) VALUES ('Shirt')
  INTO ALAIN.ref_product_name(ref_product_name) VALUES ('Belt')
  INTO ALAIN.ref_product_name(ref_product_name) VALUES ('Coat')
  INTO ALAIN.ref_product_name(ref_product_name) VALUES ('Socks')
  INTO ALAIN.ref_product_name(ref_product_name) VALUES ('Jumper')
  INTO ALAIN.ref_product_name(ref_product_name) VALUES ('T-Shirt')
  INTO ALAIN.ref_product_name(ref_product_name) VALUES ('Short')
  INTO ALAIN.ref_product_name(ref_product_name) VALUES ('Trainees')
  INTO ALAIN.ref_product_name(ref_product_name) VALUES ('Hat')
SELECT * FROM DUAL;

CREATE TABLE ALAIN.ref_product_size(ref_product_size VARCHAR(50));
INSERT ALL
  INTO ALAIN.ref_product_size(ref_product_size) VALUES ('XS')
  INTO ALAIN.ref_product_size(ref_product_size) VALUES ('S')
  INTO ALAIN.ref_product_size(ref_product_size) VALUES ('M')
  INTO ALAIN.ref_product_size(ref_product_size) VALUES ('L')
  INTO ALAIN.ref_product_size(ref_product_size) VALUES ('XL')
  INTO ALAIN.ref_product_size(ref_product_size) VALUES ('XXL')
SELECT * FROM DUAL;

COMMIT;


PROMPT Ref tables created.

EXIT;