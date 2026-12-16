-- Fresh Oracle test schema only. Expected final totals: 60, 46, 22, 3.
-- Run once in an empty Oracle test schema using SQL Developer Run Script.
WHENEVER SQLERROR EXIT FAILURE ROLLBACK
CREATE TABLE roster (
 student_id VARCHAR2(10) PRIMARY KEY, section VARCHAR2(10) NOT NULL,
 held NUMBER(5) NOT NULL CHECK(held>0), attended NUMBER(5) NOT NULL,
 CHECK(attended BETWEEN 0 AND held), grade CHAR(1) CHECK(grade IN ('A','B','C','F'))
);
CREATE TABLE exam (
 student_id REFERENCES roster(student_id),
 subject_name VARCHAR2(20) CHECK(subject_name IN ('Python','SQL','Statistics')),
 score NUMBER(3) NOT NULL CHECK(score BETWEEN 0 AND 100),
 absent NUMBER(1) NOT NULL CHECK(absent IN (0,1)),
 CHECK(absent=0 OR score=0), PRIMARY KEY(student_id,subject_name)
);
INSERT INTO roster VALUES ('S001','A',100,75,NULL);
INSERT INTO roster VALUES ('S002','A',100,74,NULL);
INSERT INTO roster VALUES ('S003','A',100,83,NULL);
INSERT INTO roster VALUES ('S004','A',100,89,NULL);
INSERT INTO roster VALUES ('S005','A',100,74,NULL);
INSERT INTO roster VALUES ('S006','A',100,99,NULL);
INSERT INTO roster VALUES ('S007','A',100,70,NULL);
INSERT INTO roster VALUES ('S008','A',100,63,NULL);
INSERT INTO roster VALUES ('S009','A',100,64,NULL);
INSERT INTO roster VALUES ('S010','A',100,81,NULL);
INSERT INTO roster VALUES ('S011','A',100,65,NULL);
INSERT INTO roster VALUES ('S012','A',100,92,NULL);
INSERT INTO roster VALUES ('S013','A',100,88,NULL);
INSERT INTO roster VALUES ('S014','A',100,68,NULL);
INSERT INTO roster VALUES ('S015','A',100,99,NULL);
INSERT INTO roster VALUES ('S016','A',100,63,NULL);
INSERT INTO roster VALUES ('S017','A',100,65,NULL);
INSERT INTO roster VALUES ('S018','A',100,98,NULL);
INSERT INTO roster VALUES ('S019','A',100,84,NULL);
INSERT INTO roster VALUES ('S020','A',100,65,NULL);
INSERT INTO roster VALUES ('S021','A',100,76,NULL);
INSERT INTO roster VALUES ('S022','A',100,84,NULL);
INSERT INTO roster VALUES ('S023','A',100,76,NULL);
INSERT INTO roster VALUES ('S024','A',100,83,NULL);
INSERT INTO roster VALUES ('S025','A',100,92,NULL);
INSERT INTO roster VALUES ('S026','A',100,87,NULL);
INSERT INTO roster VALUES ('S027','A',100,74,NULL);
INSERT INTO roster VALUES ('S028','A',100,84,NULL);
INSERT INTO roster VALUES ('S029','A',100,66,NULL);
INSERT INTO roster VALUES ('S030','A',100,71,NULL);
INSERT INTO roster VALUES ('S031','B',100,62,NULL);
INSERT INTO roster VALUES ('S032','B',100,82,NULL);
INSERT INTO roster VALUES ('S033','B',100,63,NULL);
INSERT INTO roster VALUES ('S034','B',100,73,NULL);
INSERT INTO roster VALUES ('S035','B',100,90,NULL);
INSERT INTO roster VALUES ('S036','B',100,75,NULL);
INSERT INTO roster VALUES ('S037','B',100,95,NULL);
INSERT INTO roster VALUES ('S038','B',100,74,NULL);
INSERT INTO roster VALUES ('S039','B',100,77,NULL);
INSERT INTO roster VALUES ('S040','B',100,81,NULL);
INSERT INTO roster VALUES ('S041','B',100,60,NULL);
INSERT INTO roster VALUES ('S042','B',100,99,NULL);
INSERT INTO roster VALUES ('S043','B',100,92,NULL);
INSERT INTO roster VALUES ('S044','B',100,80,NULL);
INSERT INTO roster VALUES ('S045','B',100,77,NULL);
INSERT INTO roster VALUES ('S046','B',100,93,NULL);
INSERT INTO roster VALUES ('S047','B',100,100,NULL);
INSERT INTO roster VALUES ('S048','B',100,88,NULL);
INSERT INTO roster VALUES ('S049','B',100,88,NULL);
INSERT INTO roster VALUES ('S050','B',100,62,NULL);
INSERT INTO roster VALUES ('S051','B',100,92,NULL);
INSERT INTO roster VALUES ('S052','B',100,73,NULL);
INSERT INTO roster VALUES ('S053','B',100,76,NULL);
INSERT INTO roster VALUES ('S054','B',100,61,NULL);
INSERT INTO roster VALUES ('S055','B',100,77,NULL);
INSERT INTO roster VALUES ('S056','B',100,72,NULL);
INSERT INTO roster VALUES ('S057','B',100,95,NULL);
INSERT INTO roster VALUES ('S058','B',100,76,NULL);
INSERT INTO roster VALUES ('S059','B',100,87,NULL);
INSERT INTO roster VALUES ('S060','B',100,85,NULL);
INSERT INTO exam VALUES ('S001','Python',95,0);
INSERT INTO exam VALUES ('S001','SQL',95,0);
INSERT INTO exam VALUES ('S001','Statistics',95,0);
INSERT INTO exam VALUES ('S002','Python',95,0);
INSERT INTO exam VALUES ('S002','SQL',95,0);
INSERT INTO exam VALUES ('S002','Statistics',95,0);
INSERT INTO exam VALUES ('S003','Python',0,1);
INSERT INTO exam VALUES ('S003','SQL',80,0);
INSERT INTO exam VALUES ('S003','Statistics',70,0);
INSERT INTO exam VALUES ('S004','Python',39,0);
INSERT INTO exam VALUES ('S004','SQL',80,0);
INSERT INTO exam VALUES ('S004','Statistics',90,0);
INSERT INTO exam VALUES ('S005','Python',40,0);
INSERT INTO exam VALUES ('S005','SQL',40,0);
INSERT INTO exam VALUES ('S005','Statistics',40,0);
INSERT INTO exam VALUES ('S006','Python',60,0);
INSERT INTO exam VALUES ('S006','SQL',60,0);
INSERT INTO exam VALUES ('S006','Statistics',60,0);
INSERT INTO exam VALUES ('S007','Python',80,0);
INSERT INTO exam VALUES ('S007','SQL',80,0);
INSERT INTO exam VALUES ('S007','Statistics',80,0);
INSERT INTO exam VALUES ('S008','Python',71,0);
INSERT INTO exam VALUES ('S008','SQL',87,0);
INSERT INTO exam VALUES ('S008','Statistics',47,0);
INSERT INTO exam VALUES ('S009','Python',67,0);
INSERT INTO exam VALUES ('S009','SQL',78,0);
INSERT INTO exam VALUES ('S009','Statistics',87,0);
INSERT INTO exam VALUES ('S010','Python',78,0);
INSERT INTO exam VALUES ('S010','SQL',60,0);
INSERT INTO exam VALUES ('S010','Statistics',86,0);
INSERT INTO exam VALUES ('S011','Python',36,0);
INSERT INTO exam VALUES ('S011','SQL',93,0);
INSERT INTO exam VALUES ('S011','Statistics',38,0);
INSERT INTO exam VALUES ('S012','Python',49,0);
INSERT INTO exam VALUES ('S012','SQL',40,0);
INSERT INTO exam VALUES ('S012','Statistics',62,0);
INSERT INTO exam VALUES ('S013','Python',42,0);
INSERT INTO exam VALUES ('S013','SQL',77,0);
INSERT INTO exam VALUES ('S013','Statistics',62,0);
INSERT INTO exam VALUES ('S014','Python',69,0);
INSERT INTO exam VALUES ('S014','SQL',55,0);
INSERT INTO exam VALUES ('S014','Statistics',91,0);
INSERT INTO exam VALUES ('S015','Python',70,0);
INSERT INTO exam VALUES ('S015','SQL',45,0);
INSERT INTO exam VALUES ('S015','Statistics',79,0);
INSERT INTO exam VALUES ('S016','Python',70,0);
INSERT INTO exam VALUES ('S016','SQL',45,0);
INSERT INTO exam VALUES ('S016','Statistics',67,0);
INSERT INTO exam VALUES ('S017','Python',60,0);
INSERT INTO exam VALUES ('S017','SQL',73,0);
INSERT INTO exam VALUES ('S017','Statistics',61,0);
INSERT INTO exam VALUES ('S018','Python',65,0);
INSERT INTO exam VALUES ('S018','SQL',65,0);
INSERT INTO exam VALUES ('S018','Statistics',73,0);
INSERT INTO exam VALUES ('S019','Python',69,0);
INSERT INTO exam VALUES ('S019','SQL',36,0);
INSERT INTO exam VALUES ('S019','Statistics',76,0);
INSERT INTO exam VALUES ('S020','Python',47,0);
INSERT INTO exam VALUES ('S020','SQL',85,0);
INSERT INTO exam VALUES ('S020','Statistics',77,0);
INSERT INTO exam VALUES ('S021','Python',57,0);
INSERT INTO exam VALUES ('S021','SQL',58,0);
INSERT INTO exam VALUES ('S021','Statistics',90,0);
INSERT INTO exam VALUES ('S022','Python',78,0);
INSERT INTO exam VALUES ('S022','SQL',54,0);
INSERT INTO exam VALUES ('S022','Statistics',42,0);
INSERT INTO exam VALUES ('S023','Python',50,0);
INSERT INTO exam VALUES ('S023','SQL',56,0);
INSERT INTO exam VALUES ('S023','Statistics',58,0);
INSERT INTO exam VALUES ('S024','Python',67,0);
INSERT INTO exam VALUES ('S024','SQL',71,0);
INSERT INTO exam VALUES ('S024','Statistics',86,0);
INSERT INTO exam VALUES ('S025','Python',46,0);
INSERT INTO exam VALUES ('S025','SQL',36,0);
INSERT INTO exam VALUES ('S025','Statistics',59,0);
INSERT INTO exam VALUES ('S026','Python',37,0);
INSERT INTO exam VALUES ('S026','SQL',68,0);
INSERT INTO exam VALUES ('S026','Statistics',36,0);
INSERT INTO exam VALUES ('S027','Python',78,0);
INSERT INTO exam VALUES ('S027','SQL',62,0);
INSERT INTO exam VALUES ('S027','Statistics',37,0);
INSERT INTO exam VALUES ('S028','Python',48,0);
INSERT INTO exam VALUES ('S028','SQL',84,0);
INSERT INTO exam VALUES ('S028','Statistics',73,0);
INSERT INTO exam VALUES ('S029','Python',83,0);
INSERT INTO exam VALUES ('S029','SQL',70,0);
INSERT INTO exam VALUES ('S029','Statistics',49,0);
INSERT INTO exam VALUES ('S030','Python',39,0);
INSERT INTO exam VALUES ('S030','SQL',79,0);
INSERT INTO exam VALUES ('S030','Statistics',52,0);
INSERT INTO exam VALUES ('S031','Python',62,0);
INSERT INTO exam VALUES ('S031','SQL',52,0);
INSERT INTO exam VALUES ('S031','Statistics',66,0);
INSERT INTO exam VALUES ('S032','Python',73,0);
INSERT INTO exam VALUES ('S032','SQL',75,0);
INSERT INTO exam VALUES ('S032','Statistics',81,0);
INSERT INTO exam VALUES ('S033','Python',67,0);
INSERT INTO exam VALUES ('S033','SQL',64,0);
INSERT INTO exam VALUES ('S033','Statistics',58,0);
INSERT INTO exam VALUES ('S034','Python',56,0);
INSERT INTO exam VALUES ('S034','SQL',53,0);
INSERT INTO exam VALUES ('S034','Statistics',64,0);
INSERT INTO exam VALUES ('S035','Python',79,0);
INSERT INTO exam VALUES ('S035','SQL',89,0);
INSERT INTO exam VALUES ('S035','Statistics',65,0);
INSERT INTO exam VALUES ('S036','Python',45,0);
INSERT INTO exam VALUES ('S036','SQL',64,0);
INSERT INTO exam VALUES ('S036','Statistics',94,0);
INSERT INTO exam VALUES ('S037','Python',58,0);
INSERT INTO exam VALUES ('S037','SQL',46,0);
INSERT INTO exam VALUES ('S037','Statistics',47,0);
INSERT INTO exam VALUES ('S038','Python',93,0);
INSERT INTO exam VALUES ('S038','SQL',73,0);
INSERT INTO exam VALUES ('S038','Statistics',35,0);
INSERT INTO exam VALUES ('S039','Python',93,0);
INSERT INTO exam VALUES ('S039','SQL',84,0);
INSERT INTO exam VALUES ('S039','Statistics',86,0);
INSERT INTO exam VALUES ('S040','Python',46,0);
INSERT INTO exam VALUES ('S040','SQL',50,0);
INSERT INTO exam VALUES ('S040','Statistics',85,0);
INSERT INTO exam VALUES ('S041','Python',67,0);
INSERT INTO exam VALUES ('S041','SQL',37,0);
INSERT INTO exam VALUES ('S041','Statistics',50,0);
INSERT INTO exam VALUES ('S042','Python',42,0);
INSERT INTO exam VALUES ('S042','SQL',58,0);
INSERT INTO exam VALUES ('S042','Statistics',69,0);
INSERT INTO exam VALUES ('S043','Python',44,0);
INSERT INTO exam VALUES ('S043','SQL',36,0);
INSERT INTO exam VALUES ('S043','Statistics',94,0);
INSERT INTO exam VALUES ('S044','Python',91,0);
INSERT INTO exam VALUES ('S044','SQL',85,0);
INSERT INTO exam VALUES ('S044','Statistics',77,0);
INSERT INTO exam VALUES ('S045','Python',75,0);
INSERT INTO exam VALUES ('S045','SQL',42,0);
INSERT INTO exam VALUES ('S045','Statistics',49,0);
INSERT INTO exam VALUES ('S046','Python',67,0);
INSERT INTO exam VALUES ('S046','SQL',65,0);
INSERT INTO exam VALUES ('S046','Statistics',66,0);
INSERT INTO exam VALUES ('S047','Python',57,0);
INSERT INTO exam VALUES ('S047','SQL',51,0);
INSERT INTO exam VALUES ('S047','Statistics',78,0);
INSERT INTO exam VALUES ('S048','Python',92,0);
INSERT INTO exam VALUES ('S048','SQL',82,0);
INSERT INTO exam VALUES ('S048','Statistics',45,0);
INSERT INTO exam VALUES ('S049','Python',53,0);
INSERT INTO exam VALUES ('S049','SQL',74,0);
INSERT INTO exam VALUES ('S049','Statistics',90,0);
INSERT INTO exam VALUES ('S050','Python',52,0);
INSERT INTO exam VALUES ('S050','SQL',56,0);
INSERT INTO exam VALUES ('S050','Statistics',90,0);
INSERT INTO exam VALUES ('S051','Python',75,0);
INSERT INTO exam VALUES ('S051','SQL',79,0);
INSERT INTO exam VALUES ('S051','Statistics',63,0);
INSERT INTO exam VALUES ('S052','Python',81,0);
INSERT INTO exam VALUES ('S052','SQL',53,0);
INSERT INTO exam VALUES ('S052','Statistics',68,0);
INSERT INTO exam VALUES ('S053','Python',36,0);
INSERT INTO exam VALUES ('S053','SQL',78,0);
INSERT INTO exam VALUES ('S053','Statistics',35,0);
INSERT INTO exam VALUES ('S054','Python',43,0);
INSERT INTO exam VALUES ('S054','SQL',70,0);
INSERT INTO exam VALUES ('S054','Statistics',91,0);
INSERT INTO exam VALUES ('S055','Python',61,0);
INSERT INTO exam VALUES ('S055','SQL',43,0);
INSERT INTO exam VALUES ('S055','Statistics',50,0);
INSERT INTO exam VALUES ('S056','Python',62,0);
INSERT INTO exam VALUES ('S056','SQL',65,0);
INSERT INTO exam VALUES ('S056','Statistics',38,0);
INSERT INTO exam VALUES ('S057','Python',71,0);
INSERT INTO exam VALUES ('S057','SQL',74,0);
INSERT INTO exam VALUES ('S057','Statistics',81,0);
INSERT INTO exam VALUES ('S058','Python',83,0);
INSERT INTO exam VALUES ('S058','SQL',37,0);
INSERT INTO exam VALUES ('S058','Statistics',61,0);
INSERT INTO exam VALUES ('S059','Python',72,0);
INSERT INTO exam VALUES ('S059','SQL',40,0);
INSERT INTO exam VALUES ('S059','Statistics',92,0);
INSERT INTO exam VALUES ('S060','Python',85,0);
INSERT INTO exam VALUES ('S060','SQL',47,0);
INSERT INTO exam VALUES ('S060','Statistics',72,0);

CREATE OR REPLACE PROCEDURE assign_grades AS
 incomplete NUMBER;
BEGIN
 SELECT COUNT(*) INTO incomplete FROM roster r
 WHERE (SELECT COUNT(*) FROM exam e WHERE e.student_id=r.student_id)<>3;
 IF incomplete>0 THEN
  RAISE_APPLICATION_ERROR(-20001,'Incomplete exam records');
 END IF;
 UPDATE roster r SET grade=(SELECT CASE WHEN MIN(score)<40 THEN 'F'
 WHEN AVG(score)>=80 THEN 'A' WHEN AVG(score)>=60 THEN 'B' ELSE 'C' END
 FROM exam e WHERE e.student_id=r.student_id);
END;
/
BEGIN
 assign_grades;
END;
/
COMMIT;
CREATE OR REPLACE VIEW class_results AS
WITH totals AS (SELECT student_id,SUM(score) AS total FROM exam GROUP BY student_id)
SELECT r.*,t.total,100*r.attended/r.held AS attendance_pct,
 CASE WHEN grade<>'F' THEN RANK() OVER
 (PARTITION BY section, CASE WHEN grade='F' THEN 0 ELSE 1 END ORDER BY total DESC) END AS class_rank
FROM roster r JOIN totals t ON r.student_id=t.student_id;
SELECT section,ROUND(100*AVG(CASE WHEN grade='F' THEN 0 ELSE 1 END),2) AS pass_pct
 FROM class_results GROUP BY section;
SELECT * FROM class_results WHERE class_rank=1;
SELECT * FROM class_results WHERE attendance_pct<75;
SELECT student_id,grade FROM class_results WHERE student_id BETWEEN 'S001' AND 'S020' ORDER BY student_id;

WITH expected AS (
SELECT 'S001' student_id, 285 expected_total, 'A' expected_grade FROM dual UNION ALL
SELECT 'S002' student_id, 285 expected_total, 'A' expected_grade FROM dual UNION ALL
SELECT 'S003' student_id, 150 expected_total, 'F' expected_grade FROM dual UNION ALL
SELECT 'S004' student_id, 209 expected_total, 'F' expected_grade FROM dual UNION ALL
SELECT 'S005' student_id, 120 expected_total, 'C' expected_grade FROM dual UNION ALL
SELECT 'S006' student_id, 180 expected_total, 'B' expected_grade FROM dual UNION ALL
SELECT 'S007' student_id, 240 expected_total, 'A' expected_grade FROM dual UNION ALL
SELECT 'S008' student_id, 205 expected_total, 'B' expected_grade FROM dual UNION ALL
SELECT 'S009' student_id, 232 expected_total, 'B' expected_grade FROM dual UNION ALL
SELECT 'S010' student_id, 224 expected_total, 'B' expected_grade FROM dual UNION ALL
SELECT 'S011' student_id, 167 expected_total, 'F' expected_grade FROM dual UNION ALL
SELECT 'S012' student_id, 151 expected_total, 'C' expected_grade FROM dual UNION ALL
SELECT 'S013' student_id, 181 expected_total, 'B' expected_grade FROM dual UNION ALL
SELECT 'S014' student_id, 215 expected_total, 'B' expected_grade FROM dual UNION ALL
SELECT 'S015' student_id, 194 expected_total, 'B' expected_grade FROM dual UNION ALL
SELECT 'S016' student_id, 182 expected_total, 'B' expected_grade FROM dual UNION ALL
SELECT 'S017' student_id, 194 expected_total, 'B' expected_grade FROM dual UNION ALL
SELECT 'S018' student_id, 203 expected_total, 'B' expected_grade FROM dual UNION ALL
SELECT 'S019' student_id, 181 expected_total, 'F' expected_grade FROM dual UNION ALL
SELECT 'S020' student_id, 209 expected_total, 'B' expected_grade FROM dual
), matched AS (
 SELECT e.*, c.total actual_total, c.grade oracle_grade,
 CASE WHEN e.expected_grade=c.grade AND e.expected_total=c.total THEN 1 ELSE 0 END ok
 FROM expected e LEFT JOIN class_results c ON e.student_id=c.student_id
)
SELECT m.*, SUM(ok) OVER () matches_out_of_20 FROM matched m ORDER BY student_id;
SELECT COUNT(*) students, SUM(CASE WHEN grade<>'F' THEN 1 ELSE 0 END) passes,
 SUM(CASE WHEN attendance_pct<75 THEN 1 ELSE 0 END) low_attendance,
 SUM(CASE WHEN class_rank=1 THEN 1 ELSE 0 END) toppers FROM class_results;
