-- Project 12 | Student Performance and Attendance Dashboard
-- Oracle FreeSQL: sign in, paste this entire file in a blank worksheet, Run Script (F5).
-- Synthetic demo only. SD12_ objects are separate from older P12_ objects.
-- Repeat runs skip existing keys and recompute the student grades.
DECLARE
  v_count NUMBER;
BEGIN
  SELECT COUNT(*) INTO v_count FROM user_tables WHERE table_name = 'SD12_ROSTER';
  IF v_count = 0 THEN
    EXECUTE IMMEDIATE q'~CREATE TABLE sd12_roster (
 student_id VARCHAR2(10) PRIMARY KEY, section VARCHAR2(10) NOT NULL,
 held NUMBER(5) NOT NULL CHECK(held>0), attended NUMBER(5) NOT NULL,
 grade CHAR(1) CHECK(grade IN ('A','B','C','F')), CHECK(attended BETWEEN 0 AND held)
)~';
  END IF;
  SELECT COUNT(*) INTO v_count FROM user_tables WHERE table_name = 'SD12_EXAM';
  IF v_count = 0 THEN
    EXECUTE IMMEDIATE q'~CREATE TABLE sd12_exam (
 student_id VARCHAR2(10) REFERENCES sd12_roster(student_id),
 subject_name VARCHAR2(20) CHECK(subject_name IN ('Python','SQL','Statistics')),
 score NUMBER(3) NOT NULL CHECK(score BETWEEN 0 AND 100),
 absent NUMBER(1) NOT NULL CHECK(absent IN (0,1)),
 CHECK(absent=0 OR score=0), PRIMARY KEY(student_id,subject_name)
)~';
  END IF;
END;
/
CREATE OR REPLACE VIEW sd12_seed AS
-- 60 fixed-width records in ID order. Each uses 3 digits per numeric field.
WITH src AS (SELECT
  '075095095095074095095095083000080070089039080090074040040040099060060060070080080080063071087047064067078087081078060086' ||
  '065036093038092049040062088042077062068069055091099070045079063070045067065060073061098065065073084069036076065047085077' ||
  '076057058090084078054042076050056058083067071086092046036059087037068036074078062037084048084073066083070049071039079052' ||
  '062062052066082073075081063067064058073056053064090079089065075045064094095058046047074093073035077093084086081046050085' ||
  '060067037050099042058069092044036094080091085077077075042049093067065066100057051078088092082045088053074090062052056090' ||
  '092075079063073081053068076036078035061043070091077061043050072062065038095071074081076083037061087072040092085085047072' AS payload FROM dual),
ids AS (SELECT LEVEL AS n FROM dual CONNECT BY LEVEL <= 60)
SELECT 'S'||TO_CHAR(n,'FM000') AS student_id,
 CASE WHEN n<=30 THEN 'A' ELSE 'B' END AS section,
 100 AS held,
 TO_NUMBER(SUBSTR(payload,12*n-11,3)) AS attended,
 CASE WHEN n<>3 THEN TO_NUMBER(SUBSTR(payload,12*n-8,3)) END AS py_score,
 TO_NUMBER(SUBSTR(payload,12*n-5,3)) AS sql_score,
 TO_NUMBER(SUBSTR(payload,12*n-2,3)) AS stat_score
FROM src CROSS JOIN ids;
INSERT INTO sd12_roster (student_id, section, held, attended)
SELECT s.student_id, s.section, s.held, s.attended
FROM sd12_seed s
WHERE NOT EXISTS (SELECT 1 FROM sd12_roster r WHERE r.student_id=s.student_id);
INSERT INTO sd12_exam (student_id, subject_name, score, absent)
SELECT x.student_id, x.subject_name, COALESCE(x.mark_value,0),
       CASE WHEN x.mark_value IS NULL THEN 1 ELSE 0 END
FROM (
  SELECT student_id, 'Python' AS subject_name, py_score AS mark_value FROM sd12_seed
  UNION ALL
  SELECT student_id, 'SQL', sql_score FROM sd12_seed
  UNION ALL
  SELECT student_id, 'Statistics', stat_score FROM sd12_seed
) x
WHERE NOT EXISTS (
  SELECT 1 FROM sd12_exam e
  WHERE e.student_id=x.student_id AND e.subject_name=x.subject_name
);
CREATE OR REPLACE PROCEDURE sd12_assign_grades AS
 v_incomplete NUMBER;
BEGIN
 SELECT COUNT(*) INTO v_incomplete FROM sd12_roster r
 WHERE (SELECT COUNT(*) FROM sd12_exam e WHERE e.student_id=r.student_id)<>3;
 IF v_incomplete>0 THEN
  RAISE_APPLICATION_ERROR(-20001,'Incomplete sd12_exam records');
 END IF;
 UPDATE sd12_roster r SET grade=(SELECT CASE WHEN MIN(score)<40 THEN 'F'
 WHEN AVG(score)>=80 THEN 'A' WHEN AVG(score)>=60 THEN 'B' ELSE 'C' END
 FROM sd12_exam e WHERE e.student_id=r.student_id);
END;
/
BEGIN
 sd12_assign_grades;
END;
/
COMMIT;
CREATE OR REPLACE VIEW sd12_class_results AS
WITH totals AS (SELECT student_id,SUM(score) AS total FROM sd12_exam GROUP BY student_id)
SELECT r.*,t.total,100*r.attended/r.held AS attendance_pct,
 CASE WHEN grade<>'F' THEN RANK() OVER
 (PARTITION BY section, CASE WHEN grade='F' THEN 0 ELSE 1 END ORDER BY total DESC) END AS class_rank
FROM sd12_roster r JOIN totals t ON r.student_id=t.student_id;
-- Joint toppers and attendance follow-up
SELECT section, student_id, total, grade, class_rank
FROM sd12_class_results WHERE class_rank=1 ORDER BY section, student_id;
SELECT student_id, section, attendance_pct, grade
FROM sd12_class_results WHERE attendance_pct<75 ORDER BY attendance_pct,student_id;
WITH expected AS (
  SELECT 'S' || TO_CHAR(LEVEL, 'FM000') AS student_id,
         SUBSTR('AAFFCBABBBFCBBBBBBFB', LEVEL, 1) AS expected_grade,
         TO_NUMBER(SUBSTR('285285150209120180240205232224167151181215194182194203181209', 3 * LEVEL - 2, 3)) AS expected_total
  FROM dual CONNECT BY LEVEL <= 20
), matched AS (
  SELECT COUNT(*) AS correct_count
  FROM expected e JOIN sd12_class_results c ON c.student_id=e.student_id
  WHERE c.grade=e.expected_grade AND c.total=e.expected_total
)
SELECT (SELECT COUNT(*) FROM sd12_class_results) AS students,
       (SELECT COUNT(*) FROM sd12_exam) AS exams,
       (SELECT COUNT(*) FROM sd12_class_results WHERE grade <> 'F') AS passes,
       (SELECT COUNT(*) FROM sd12_class_results WHERE attendance_pct < 75) AS below_target,
       (SELECT COUNT(*) FROM sd12_class_results WHERE class_rank=1) AS toppers,
       correct_count AS matches_out_of_20
FROM matched;
