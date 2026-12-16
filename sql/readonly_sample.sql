WITH exam AS (SELECT student_id, subject_name, score FROM (
SELECT 'S001' student_id, 95 py, 95 dbs, 95 stats FROM dual
UNION ALL SELECT 'S002' student_id, 95 py, 95 dbs, 95 stats FROM dual
UNION ALL SELECT 'S003' student_id, 0 py, 80 dbs, 70 stats FROM dual
UNION ALL SELECT 'S004' student_id, 39 py, 80 dbs, 90 stats FROM dual
UNION ALL SELECT 'S005' student_id, 40 py, 40 dbs, 40 stats FROM dual
UNION ALL SELECT 'S006' student_id, 60 py, 60 dbs, 60 stats FROM dual
UNION ALL SELECT 'S007' student_id, 80 py, 80 dbs, 80 stats FROM dual
UNION ALL SELECT 'S008' student_id, 71 py, 87 dbs, 47 stats FROM dual
UNION ALL SELECT 'S009' student_id, 67 py, 78 dbs, 87 stats FROM dual
UNION ALL SELECT 'S010' student_id, 78 py, 60 dbs, 86 stats FROM dual
UNION ALL SELECT 'S011' student_id, 36 py, 93 dbs, 38 stats FROM dual
UNION ALL SELECT 'S012' student_id, 49 py, 40 dbs, 62 stats FROM dual
UNION ALL SELECT 'S013' student_id, 42 py, 77 dbs, 62 stats FROM dual
UNION ALL SELECT 'S014' student_id, 69 py, 55 dbs, 91 stats FROM dual
UNION ALL SELECT 'S015' student_id, 70 py, 45 dbs, 79 stats FROM dual
UNION ALL SELECT 'S016' student_id, 70 py, 45 dbs, 67 stats FROM dual
UNION ALL SELECT 'S017' student_id, 60 py, 73 dbs, 61 stats FROM dual
UNION ALL SELECT 'S018' student_id, 65 py, 65 dbs, 73 stats FROM dual
UNION ALL SELECT 'S019' student_id, 69 py, 36 dbs, 76 stats FROM dual
UNION ALL SELECT 'S020' student_id, 47 py, 85 dbs, 77 stats FROM dual
) UNPIVOT(score FOR subject_name IN (py,dbs,stats))), grades AS (
SELECT student_id, CASE WHEN MIN(score)<40 THEN 'F' WHEN AVG(score)>=80 THEN 'A'
WHEN AVG(score)>=60 THEN 'B' ELSE 'C' END grade FROM exam GROUP BY student_id)
SELECT COUNT(*) student_count, LISTAGG(grade,',') WITHIN GROUP (ORDER BY student_id) grades_in_id_order FROM grades;
