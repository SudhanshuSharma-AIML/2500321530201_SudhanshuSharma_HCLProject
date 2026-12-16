from pathlib import Path
import csv
root=Path(__file__).resolve().parents[1]
with (root/'sql/load.sql').open('w') as out:
    with (root/'data/raw/attendance.csv').open() as f:
        for r in csv.DictReader(f):
            print("INSERT INTO roster VALUES ('{student_id}','{section}',{held},{attended},NULL);".format(**r),file=out)
    with (root/'data/clean/marks.csv').open() as f:
        for r in csv.DictReader(f):
            print("INSERT INTO exam VALUES ('{student_id}','{subject}',{score},{ab});".format(**r,ab=int(r['mark']=='AB')),file=out)
