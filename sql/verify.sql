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
