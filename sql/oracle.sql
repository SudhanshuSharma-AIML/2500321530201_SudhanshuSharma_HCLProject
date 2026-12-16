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
@@load.sql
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
