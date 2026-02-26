
mysql> USE cdg_hyd_jfs_050;
Database changed
mysql> SHOW TABLES;
+---------------------------+
| Tables_in_cdg_hyd_jfs_050 |
+---------------------------+
| employe_information       |
| employee_information      |
+---------------------------+
2 rows in set (0.07 sec)

mysql> DESC employee_information;
+-----------------+-----------+------+-----+---------+-------+
| Field           | Type      | Null | Key | Default | Extra |
+-----------------+-----------+------+-----+---------+-------+
| employee_id     | int       | YES  |     | NULL    |       |
| first_name      | char(100) | YES  |     | NULL    |       |
| last_name       | char(100) | YES  |     | NULL    |       |
| date_of_joining | date      | YES  |     | NULL    |       |
+-----------------+-----------+------+-----+---------+-------+
4 rows in set (0.06 sec)

mysql> SELECT * FROM employee_information;
+-------------+------------+-------------+-----------------+
| employee_id | first_name | last_name   | date_of_joining |
+-------------+------------+-------------+-----------------+
|         101 | AKHILA     | KOTHAPALLY  | 2020-12-30      |
|         102 | NAVANITHA  | BHUVANAGIRI | 2020-11-30      |
|         103 | AKSHITHA   | KAMBAM      | 2020-10-30      |
|        NULL | SHASHI     | SUMA        | NULL            |
|         105 | VIJAYA     | SHANTHI     | NULL            |
|         107 | HIMAJA     | REDDY       | 2020-08-08      |
+-------------+------------+-------------+-----------------+
6 rows in set (0.00 sec)

mysql> TRUNCATE TABLE employee_information;
Query OK, 0 rows affected (0.14 sec)

mysql> SELECT * FROM employee_information;
Empty set (0.00 sec)

mysql> DESC employee_information;
+-----------------+-----------+------+-----+---------+-------+
| Field           | Type      | Null | Key | Default | Extra |
+-----------------+-----------+------+-----+---------+-------+
| employee_id     | int       | YES  |     | NULL    |       |
| first_name      | char(100) | YES  |     | NULL    |       |
| last_name       | char(100) | YES  |     | NULL    |       |
| date_of_joining | date      | YES  |     | NULL    |       |
+-----------------+-----------+------+-----+---------+-------+
4 rows in set (0.01 sec)

mysql> DESCRIBE employee_information;
+-----------------+-----------+------+-----+---------+-------+
| Field           | Type      | Null | Key | Default | Extra |
+-----------------+-----------+------+-----+---------+-------+
| employee_id     | int       | YES  |     | NULL    |       |
| first_name      | char(100) | YES  |     | NULL    |       |
| last_name       | char(100) | YES  |     | NULL    |       |
| date_of_joining | date      | YES  |     | NULL    |       |
+-----------------+-----------+------+-----+---------+-------+
4 rows in set (0.00 sec)

mysql> ALTER TABLE employee_information ADD COLOUMN email_address CHAR(200);
ERROR 1064 (42000): You have an error in your SQL syntax; check the manual that corresponds to your MySQL server version for the right syntax to use near 'email_address CHAR(200)' at line 1
mysql> ALTER TABLE employee_information ADD COLUMN email_address CHAR(200);
Query OK, 0 rows affected (0.12 sec)
Records: 0  Duplicates: 0  Warnings: 0

mysql> ALTER TABLE employee_information ADD COLUMN mobile_number CHAR(10);
Query OK, 0 rows affected (0.07 sec)
Records: 0  Duplicates: 0  Warnings: 0

mysql> DESCRIBE employee_information;
+-----------------+-----------+------+-----+---------+-------+
| Field           | Type      | Null | Key | Default | Extra |
+-----------------+-----------+------+-----+---------+-------+
| employee_id     | int       | YES  |     | NULL    |       |
| first_name      | char(100) | YES  |     | NULL    |       |
| last_name       | char(100) | YES  |     | NULL    |       |
| date_of_joining | date      | YES  |     | NULL    |       |
| email_address   | char(200) | YES  |     | NULL    |       |
| mobile_number   | char(10)  | YES  |     | NULL    |       |
+-----------------+-----------+------+-----+---------+-------+
6 rows in set (0.00 sec)

mysql> INSERT INTO employee_information VALUES(101 , 'AKHILA' , 'KOTHAPALLY' , '2025-09-09' , 'akhila@gmail.com', '9098061243');
Query OK, 1 row affected (0.01 sec)

mysql> INSERT INTO employee_information VALUES(101 , 'HARIKA' , 'HARI' , '2025-09-03' , 'harika@gmail.com', '9087611234');
Query OK, 1 row affected (0.01 sec)

mysql> SELECT * FROM employee_information;
+-------------+------------+------------+-----------------+------------------+---------------+
| employee_id | first_name | last_name  | date_of_joining | email_address    | mobile_number |
+-------------+------------+------------+-----------------+------------------+---------------+
|         101 | AKHILA     | KOTHAPALLY | 2025-09-09      | akhila@gmail.com | 9098061243    |
|         101 | HARIKA     | HARI       | 2025-09-03      | harika@gmail.com | 9087611234    |
+-------------+------------+------------+-----------------+------------------+---------------+
2 rows in set (0.00 sec)

mysql> INSERT INTO employee_information(employee_id, first_name , last_name, date_of_joining, mobile_number) VALUES(101 , 'HIMAJA' , 'REDDY' , '2025-10-03' , '8097611234');
Query OK, 1 row affected (0.01 sec)

mysql> INSERT INTO employee_information(employee_id, first_name , last_name, date_of_joining, mobile_number) VALUES(102 , 'ANJU' , 'SREE' , '2025-11-03' , '8097611234');
Query OK, 1 row affected (0.01 sec)

mysql> INSERT INTO employee_information(employee_id, first_name , last_name, date_of_joining,email_address, mobile_number) VALUES(103 , 'AKSHATHA' , 'GOUD' , '2025-08-03' , '8097611234');
ERROR 1136 (21S01): Column count doesn't match value count at row 1
mysql> INSERT INTO employee_information(employee_id, first_name , last_name, date_of_joining,email_address, mobile_number) VALUES(103 , 'AKSHATHA' , 'GOUD' , '2025-08-03' ,'akshatha@gmail.com', '8097611234');
Query OK, 1 row affected (0.01 sec)

mysql> INSERT INTO employee_information(employee_id, first_name , last_name, date_of_joining,email_address, mobile_number) VALUES(104 , 'AKHILA' , 'GOUD' , '2025-07-03' ,'akhila@gmail.com', '9963439086');
Query OK, 1 row affected (0.01 sec)

mysql> SLECT * FROM employee_information;
ERROR 1064 (42000): You have an error in your SQL syntax; check the manual that corresponds to your MySQL server version for the right syntax to use near 'SLECT * FROM employee_information' at line 1
mysql> SELECT * FROM employee_information;
+-------------+------------+------------+-----------------+--------------------+---------------+
| employee_id | first_name | last_name  | date_of_joining | email_address      | mobile_number |
+-------------+------------+------------+-----------------+--------------------+---------------+
|         101 | AKHILA     | KOTHAPALLY | 2025-09-09      | akhila@gmail.com   | 9098061243    |
|         101 | HARIKA     | HARI       | 2025-09-03      | harika@gmail.com   | 9087611234    |
|         101 | HIMAJA     | REDDY      | 2025-10-03      | NULL               | 8097611234    |
|         102 | ANJU       | SREE       | 2025-11-03      | NULL               | 8097611234    |
|         103 | AKSHATHA   | GOUD       | 2025-08-03      | akshatha@gmail.com | 8097611234    |
|         104 | AKHILA     | GOUD       | 2025-07-03      | akhila@gmail.com   | 9963439086    |
+-------------+------------+------------+-----------------+--------------------+---------------+
6 rows in set (0.00 sec)

mysql> INSERT INTO employee_information(employee_id, first_name , last_name, date_of_joining, mobile_number) VALUES(105 , 'HIMAJA' , 'REDDY' , '2025-10-03' , '8097611234');
Query OK, 1 row affected (0.01 sec)

mysql> INSERT INTO employee_information VALUES(106 , 'AKHILA' , 'KOTHAPALLY' , '2025-09-09' , 'akhila@gmail.com', '9098061243');
Query OK, 1 row affected (0.01 sec)

mysql> SELECT * FROM employee_information;
+-------------+------------+------------+-----------------+--------------------+---------------+
| employee_id | first_name | last_name  | date_of_joining | email_address      | mobile_number |
+-------------+------------+------------+-----------------+--------------------+---------------+
|         101 | AKHILA     | KOTHAPALLY | 2025-09-09      | akhila@gmail.com   | 9098061243    |
|         101 | HARIKA     | HARI       | 2025-09-03      | harika@gmail.com   | 9087611234    |
|         101 | HIMAJA     | REDDY      | 2025-10-03      | NULL               | 8097611234    |
|         102 | ANJU       | SREE       | 2025-11-03      | NULL               | 8097611234    |
|         103 | AKSHATHA   | GOUD       | 2025-08-03      | akshatha@gmail.com | 8097611234    |
|         104 | AKHILA     | GOUD       | 2025-07-03      | akhila@gmail.com   | 9963439086    |
|         105 | HIMAJA     | REDDY      | 2025-10-03      | NULL               | 8097611234    |
|         106 | AKHILA     | KOTHAPALLY | 2025-09-09      | akhila@gmail.com   | 9098061243    |
+-------------+------------+------------+-----------------+--------------------+---------------+
8 rows in set (0.00 sec)

mysql> DROP TABLE employee_information;
Query OK, 0 rows affected (0.03 sec)

mysql> CREATE TABLE employee_information;
ERROR 4028 (HY000): A table must have at least one visible column.
mysql> CREATE TABLE employee_information(
    -> employee_id INT NOT NULL UNIQUE,
    -> first_name CHAR(100) NOT NULL,
    -> last_name CHAR(100),
    -> date_of_joining DATE DEFAULT CURDATE(),
    -> email_address CHAR(100) NOT NULL UNIQUE,
    -> mobile_number CHAR(10) UNIQUE
    -> );
ERROR 1064 (42000): You have an error in your SQL syntax; check the manual that corresponds to your MySQL server version for the right syntax to use near 'CURDATE(),
email_address CHAR(100) NOT NULL UNIQUE,
mobile_number CHAR(10) UNIQU' at line 5
mysql> CREATE TABLE employee_information(
    -> employee_id INT NOT NULL UNIQUE,
    -> employee_id INT NOT NULL,
    -> first_name CHAR(100) NOT NULL,
    -> last_name CHAR(100),
    -> date_of_joining DATE DEFAULT (CURDATE()),
    -> email_address CHAR(100) NOT NULL UNIQUE,
    -> mobile_number CHAR(10) UNIQUE
    -> );
ERROR 1060 (42S21): Duplicate column name 'employee_id'
mysql> CREATE TABLE employee_information(
    -> employee_id INT NOT NULL UNIQUE,
    -> first_name CHAR(100) NOT NULL,
    -> last_name CHAR(100),
    -> date_of_joining DATE DEFAULT (CURDATE()),
    -> email_address CHAR(100) NOT NULL UNIQUE,
    -> mobile_number CHAR(10) UNIQUE
    -> );
Query OK, 0 rows affected (0.08 sec)

mysql> SELECT * FROM employee_information;
Empty set (0.01 sec)

mysql> DESCRIBE employee_information;
+-----------------+-----------+------+-----+-----------+-------------------+
| Field           | Type      | Null | Key | Default   | Extra             |
+-----------------+-----------+------+-----+-----------+-------------------+
| employee_id     | int       | NO   | PRI | NULL      |                   |
| first_name      | char(100) | NO   |     | NULL      |                   |
| last_name       | char(100) | YES  |     | NULL      |                   |
| date_of_joining | date      | YES  |     | curdate() | DEFAULT_GENERATED |
| email_address   | char(100) | NO   | UNI | NULL      |                   |
| mobile_number   | char(10)  | YES  | UNI | NULL      |                   |
+-----------------+-----------+------+-----+-----------+-------------------+
6 rows in set (0.00 sec)

mysql> CREATE TABLE employee_information(
    -> employee_id INT NOT NULL UNIQUE AUTO_INCREMENT,
    -> first_name CHAR(100) NOT NULL,
    -> last_name CHAR(100),
    -> date_of_joining DATE DEFAULT (CURDATE()),
    -> email_address CHAR(100) NOT NULL UNIQUE,
    -> mobile_number CHAR(10) UNIQUE
    -> );
ERROR 1050 (42S01): Table 'employee_information' already exists
mysql> DROP TABLE employee_information;
Query OK, 0 rows affected (0.03 sec)

mysql> CREATE TABLE employee_information(
    -> employee_id INT NOT NULL UNIQUE AUTO_INCREMENT,
    -> first_name CHAR(100) NOT NULL,
    -> last_name CHAR(100),
    -> date_of_joining DATE DEFAULT (CURDATE()),
    -> email_address CHAR(100) NOT NULL UNIQUE,
    -> mobile_number CHAR(10) UNIQUE
    -> );
Query OK, 0 rows affected (0.08 sec)

mysql> INSERT INTO employee_information( first_name , last_name, date_of_joining, mobile_number) VALUES(105 , 'HIMAJA' , 'REDDY' , '2025-10-03' , '8097611234');
ERROR 1136 (21S01): Column count doesn't match value count at row 1
mysql> INSERT INTO employee_information( first_name , last_name, date_of_joining, mobile_number) VALUES('HIMAJA' , 'REDDY' , '2025-10-03' , '8097611234');
ERROR 1364 (HY000): Field 'email_address' doesn't have a default value
mysql> INSERT INTO employee_information( first_name , last_name, date_of_joining,email_address, mobile_number) VALUES('HIMAJA' , 'REDDY' , '2025-10-03' ,himaja@gmail.com, '8097611234');
ERROR 1064 (42000): You have an error in your SQL syntax; check the manual that corresponds to your MySQL server version for the right syntax to use near '@gmail.com, '8097611234')' at line 1
mysql> INSERT INTO employee_information( first_name , last_name, date_of_joining,email_address, mobile_number) VALUES('HIMAJA' , 'REDDY' , '2025-10-03' ,'himaja@gmail.com', '8097611234');
Query OK, 1 row affected (0.01 sec)

mysql> INSERT INTO employee_information( first_name , last_name, date_of_joining,email_address, mobile_number) VALUES('AKHILA' , 'KOTHAPALLY' , '2025-11-03' ,'akhila@gmail.com', '909091222');
Query OK, 1 row affected (0.01 sec)

mysql> SHOW * FROM employee_information;
ERROR 1064 (42000): You have an error in your SQL syntax; check the manual that corresponds to your MySQL server version for the right syntax to use near '* FROM employee_information' at line 1
mysql> SELECT * FROM employee_information;
+-------------+------------+------------+-----------------+------------------+---------------+
| employee_id | first_name | last_name  | date_of_joining | email_address    | mobile_number |
+-------------+------------+------------+-----------------+------------------+---------------+
|           1 | HIMAJA     | REDDY      | 2025-10-03      | himaja@gmail.com | 8097611234    |
|           2 | AKHILA     | KOTHAPALLY | 2025-11-03      | akhila@gmail.com | 909091222     |
+-------------+------------+------------+-----------------+------------------+---------------+
2 rows in set (0.00 sec)

mysql> DROP TABLE employee_information;
Query OK, 0 rows affected (0.03 sec)

mysql> CREATE TABLE employee_information(
    -> employee_id INT NOT NULL UNIQUE AUTO_INCREMENT,
    -> first_name CHAR(100) NOT NULL,
    -> last_name CHAR(100),
    -> date_of_joining DATE DEFAULT (CURDATE()),
    -> email_address CHAR(100) NOT NULL UNIQUE,
    -> mobile_number CHAR(10) UNIQUE
    -> );
Query OK, 0 rows affected (0.07 sec)

mysql> ALTER TABLE employee_information AUTO_INCREMENT;
ERROR 1064 (42000): You have an error in your SQL syntax; check the manual that corresponds to your MySQL server version for the right syntax to use near '' at line 1
mysql> ALTER TABLE employee_information AUTO_INCREMENT=101;
Query OK, 0 rows affected (0.02 sec)
Records: 0  Duplicates: 0  Warnings: 0

mysql> INSERT INTO employee_information( first_name , last_name, date_of_joining,email_address, mobile_number) VALUES('HIMAJA' , 'REDDY' , '2025-10-03' ,'himaja@gmail.com', '8097611234');
Query OK, 1 row affected (0.01 sec)

mysql> INSERT INTO employee_information( first_name , last_name, date_of_joining,email_address, mobile_number) VALUES('AKHILA' , 'KOTHAPALLY' , '2025-11-03' ,'akhila@gmail.com', '909091222');
Query OK, 1 row affected (0.01 sec)

mysql> SELECT * FROM employee_information;
+-------------+------------+------------+-----------------+------------------+---------------+
| employee_id | first_name | last_name  | date_of_joining | email_address    | mobile_number |
+-------------+------------+------------+-----------------+------------------+---------------+
|         101 | HIMAJA     | REDDY      | 2025-10-03      | himaja@gmail.com | 8097611234    |
|         102 | AKHILA     | KOTHAPALLY | 2025-11-03      | akhila@gmail.com | 909091222     |
+-------------+------------+------------+-----------------+------------------+---------------+
2 rows in set (0.00 sec)