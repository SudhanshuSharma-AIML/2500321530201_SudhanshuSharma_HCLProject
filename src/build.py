from pathlib import Path
import random
import pandas as pd

ROOT = Path(__file__).resolve().parents[1]
subjects = ['Python','SQL','Statistics']

def generate():
    rng = random.Random(12)
    register, exams = [], []
    for i in range(1,61):
        sid = f'S{i:03}'
        attendance = {1:75,2:74}.get(i,rng.randint(60,100))
        register.append([sid,'A' if i<=30 else 'B',100,attendance])
        scores = {1:[95]*3,2:[95]*3,3:['AB',80,70],4:[39,80,90],5:[40]*3,
                  6:[60]*3,7:[80]*3}.get(i,[rng.randint(35,94) for _ in subjects])
        for subject, score in zip(subjects,scores):
            exams.append([sid,subject,score])
    exams.append(exams[0].copy())
    exams[7][1]=' sql '
    pd.DataFrame(register,columns=['student_id','section','held','attended']).to_csv(ROOT/'data/raw/attendance.csv',index=False)
    pd.DataFrame(exams,columns=['student_id','subject','mark']).to_csv(ROOT/'data/raw/marks.csv',index=False)

def clean(a,m):
    key='student_id'
    if a.isna().any().any() or m.isna().any().any() or not a[key].is_unique:
        raise ValueError('Missing field or duplicate register ID')
    if not (a.held.gt(0)&a.attended.between(0,a.held)&a.held.mod(1).eq(0)&a.attended.mod(1).eq(0)).all():
        raise ValueError('Invalid attendance')
    m=m.copy()
    normalized=m.subject.str.strip().str.lower().map({s.lower():s for s in subjects})
    if normalized.isna().any():
        raise ValueError('Unknown subject')
    log=[['Subject spelling','Normalize spaces and case',int(normalized.ne(m.subject).sum())]]
    m.subject=normalized
    log.append(['Exact duplicate','Keep one copy',int(m.duplicated().sum())])
    m=m.drop_duplicates().copy()
    if set(a[key])!=set(m[key]) or m.duplicated([key,'subject']).any() or len(m)!=len(a)*3:
        raise ValueError('Unmatched student, conflicting or missing exam')
    log.append(['Absent','Keep AB and score zero',int(m.mark.eq('AB').sum())])
    m['score']=pd.to_numeric(m.mark.replace('AB','0'))
    if not (m.score.between(0,100)&m.score.mod(1).eq(0)).all():
        raise ValueError('Invalid mark')
    r=a.merge(m.pivot(index=key,columns='subject',values='score'),on=key,validate='one_to_one')
    r['total']=r[subjects].sum(axis=1)
    r['passed']=r[subjects].min(axis=1)>=40
    r['grade']=['F' if not p else 'A' if t>=240 else 'B' if t>=180 else 'C' for p,t in zip(r.passed,r.total)]
    r['rank']=r.total.where(r.passed).groupby(r.section).rank(method='min',ascending=False).astype('Int64')
    r['attendance_pct']=100*r.attended/r.held
    r['low']=100*r.attended<75*r.held
    r['gap']=(75-r.attendance_pct).clip(lower=0)
    r['absent']=r[key].map(m[m.mark=='AB'].groupby(key).subject.agg(', '.join)).fillna('')
    return r,m,pd.DataFrame(log,columns=['issue','rule_applied','rows_affected'])

if __name__=='__main__':
    generate()
    a=pd.read_csv(ROOT/'data/raw/attendance.csv')
    r,m,log=clean(a,pd.read_csv(ROOT/'data/raw/marks.csv',dtype=str))
    for path,frame in [('data/clean/results',r),('data/clean/marks',m),('reports/quality',log),
                       ('reports/low_attendance',r[r.low]),('reports/toppers',r[r['rank']==1])]:
        frame.to_csv(ROOT/(path+'.csv'),index=False)
    check=r.iloc[:20][['student_id',*subjects,'absent']].copy()
    check['manual_grade']=''
    check['oracle_grade']=''
    check.to_csv(ROOT/'reports/manual_template.csv',index=False)
    html=(ROOT/'src/template.html').read_text(encoding='utf8')
    (ROOT/'Dashboard.html').write_text(html.replace('DATA_ROWS',r.to_json(orient='records')),encoding='utf8')
    print(r.groupby('section')[['passed','low']].sum(),r[~r.passed & r.low].shape,log)
