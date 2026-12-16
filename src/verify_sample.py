"""Worked checks for the fixed pilot. Never derives the expected grade from the app."""
import csv
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
# Independently worked from the three raw marks. AB contributes zero.
expected = [(285,'A'),(285,'A'),(150,'F'),(209,'F'),(120,'C'),
            (180,'B'),(240,'A'),(205,'B'),(232,'B'),(224,'B'),
            (167,'F'),(151,'C'),(181,'B'),(215,'B'),(194,'B'),
            (182,'B'),(194,'B'),(203,'B'),(181,'F'),(209,'B')]

def rows(file):
    with (ROOT/file).open() as f:
        return list(csv.DictReader(f))

raw=rows('data/raw/marks.csv')
results=rows('data/clean/results.csv')
assert len(results)==len({x['student_id'] for x in results})==60
out=[]
checks=[]
for i,(total,grade) in enumerate(expected,1):
    sid=f'S{i:03d}'
    marks=[]
    for subject in ['Python','SQL','Statistics']:
        values={v['mark'] for v in raw if v['student_id']==sid and v['subject'].strip().lower()==subject.lower()}
        assert len(values)==1
        marks.append(values.pop())
    nums=[0 if x=='AB' else int(x) for x in marks]
    assert sum(nums)==total
    reason='Minimum < 40' if min(nums)<40 else ('Total >= 240' if total>=240 else '180 to 239' if total>=180 else '120 to 179')
    assert grade=={'Minimum < 40':'F','Total >= 240':'A','180 to 239':'B','120 to 179':'C'}[reason]
    result=next(x for x in results if x['student_id']==sid)
    same=grade==result['grade'] and total==int(result['total'])
    out.append([sid,*marks,total,min(nums),reason,grade,result['grade'],'MATCH' if same else 'CHECK'])
    checks.append(f"SELECT '{sid}' student_id, {total} expected_total, '{grade}' expected_grade FROM dual")
with (ROOT/'reports/grade_check.csv').open('w',newline='') as f:
    writer=csv.writer(f)
    writer.writerow(['ID','Python','SQL','Statistics','Total','Min','Rule','Expected','App','Comparison'])
    writer.writerows(out)
assert all(x[-1]=='MATCH' for x in out)
print('20/20 AI-assisted sample checks match the app')
query="""WITH expected AS (
"""+' UNION ALL\n'.join(checks)+"""
), matched AS (
 SELECT e.*, c.total actual_total, c.grade oracle_grade,
 CASE WHEN e.expected_grade=c.grade AND e.expected_total=c.total THEN 1 ELSE 0 END ok
 FROM expected e LEFT JOIN class_results c ON e.student_id=c.student_id
)
SELECT m.*, SUM(ok) OVER () matches_out_of_20 FROM matched m ORDER BY student_id;
SELECT COUNT(*) students, SUM(CASE WHEN grade<>'F' THEN 1 ELSE 0 END) passes,
 SUM(CASE WHEN attendance_pct<75 THEN 1 ELSE 0 END) low_attendance,
 SUM(CASE WHEN class_rank=1 THEN 1 ELSE 0 END) toppers FROM class_results;
"""
sql=ROOT/'sql'
(sql/'verify.sql').write_text(query)
script=(sql/'oracle.sql').read_text().replace('@@load.sql',(sql/'load.sql').read_text())
(sql/'run_once.sql').write_text('-- Fresh Oracle test schema only. Expected final totals: 60, 46, 22, 3.\n'+script+'\n'+query)
