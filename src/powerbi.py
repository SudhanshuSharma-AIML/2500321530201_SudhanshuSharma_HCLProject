"""Build a portable Power BI project from the synthetic results."""
import csv,json,hashlib
from pathlib import Path
root=Path(__file__).resolve().parents[1]
out=root/'powerbi'
report=out/'Students.Report'
model=out/'Students.SemanticModel'
base='https://developer.microsoft.com/json-schemas/fabric/item/'
def write(path,obj,schema=None):
    path.parent.mkdir(parents=True,exist_ok=True)
    if schema:obj={'$schema':base+schema+'/schema.json',**obj}
    path.write_text(json.dumps(obj,indent=2)+'\n',encoding='utf8')
def uid(s):return hashlib.sha1(s.encode()).hexdigest()[:20]
write(out/'Students.pbip',{'version':'1.0','artifacts':[{'report':{'path':'Students.Report'}}],'settings':{'enableAutoRecovery':True}})
write(model/'definition.pbism',{'version':'1.0','settings':{}},'semanticModel/definitionProperties/1.0.0')
write(report/'definition.pbir',{'version':'4.0','datasetReference':{'byPath':{'path':'../Students.SemanticModel'}}},'report/definitionProperties/2.0.0')
with (root/'data/clean/results.csv').open() as f:data=list(csv.DictReader(f))
fields=['Student','Section','Python','SQL','Statistics','Total','Grade','Attendance','Status','Topper','Absent subject']
values=[]
for d in data:
    values.append([d['student_id'],d['section'],*[int(d[k]) for k in fields[2:5]+['total']],d['grade'],float(d['attendance_pct'])/100,
                   'Below 75%' if d['low']=='True' else 'Meets target',d['student_id'] if d['rank']=='1' else None,d['absent'] or 'None'])
def m(x):return 'null' if x is None else json.dumps(x)
expr=['let','  Source = #table({'+', '.join(map(m,fields))+'}, {',',\n'.join('    {'+', '.join(map(m,row))+'}' for row in values),'  }),']
types=['string','string','int64','int64','int64','int64','string','double','string','string','string']
expr+=['  Typed = Table.TransformColumnTypes(Source, {'+', '.join('{"'+k+'", '+{'string':'type text','int64':'Int64.Type','double':'type number'}[ty]+'}' for k,ty in zip(fields,types))+'})','in','  Typed']
cols=[dict(name=k,dataType=t,sourceColumn=k,summarizeBy='none',**({'formatString':'0.0%'} if k=='Attendance' else {})) for k,t in zip(fields,types)]
measures={'Students':'COUNTROWS(Results)','Pass rate':'DIVIDE(COUNTROWS(FILTER(Results, Results[Grade] <> "F")) + 0, [Students])','Mean attendance':'AVERAGE(Results[Attendance])','Below target':'COUNTROWS(FILTER(Results, Results[Attendance] < 0.75)) + 0','Average score':'DIVIDE(AVERAGE(Results[Total]), 3)','Section toppers':'CONCATENATEX(FILTER(Results, NOT ISBLANK(Results[Topper])), Results[Student], ", ", Results[Student], ASC)'}
table={'name':'Results','columns':cols,'measures':[dict(name=k,expression=v,**({} if k=='Section toppers' else {'formatString':'0.0%' if k in ['Pass rate','Mean attendance'] else '0.0' if k=='Average score' else '0'})) for k,v in measures.items()],'partitions':[{'name':'Results','mode':'import','source':{'type':'m','expression':expr}}]}
write(model/'model.bim',{'name':'Students','compatibilityLevel':1600,'model':{'culture':'en-US','defaultPowerBIDataSourceVersion':'powerBI_V3','sourceQueryCulture':'en-US','tables':[table]}})
folder=report/'definition'
def save(p,obj,s):write(folder/p,obj,'report/definition/'+s)
save('version.json',{'version':'2.0.0'},'versionMetadata/1.0.0')
save('report.json',{'themeCollection':{}},'report/2.1.0')
pages=['Class overview','Student records']
save('pages/pages.json',{'pageOrder':list(map(uid,pages)),'activePageName':uid(pages[0])},'pagesMetadata/1.0.0')
def page(name):
    global pg,idx
    pg='pages/'+uid(name)+'/';idx=0
    save(pg+'page.json',dict(name=uid(name),displayName=name,displayOption='FitToPage',height=720,width=1280),'page/2.0.0')
def visual(kind,x,y,w,h,**roles):
    global idx
    idx+=1
    name=uid(pg+str(idx))
    state={}
    for role,keys in roles.items():
        projs=[]
        for j,k in enumerate(keys):
            assert k in measures or k in fields
            field={'Measure' if k in measures else 'Column':{'Expression':{'SourceRef':{'Entity':'Results'}},'Property':k}}
            proj={'field':field,'queryRef':'Results.'+k,'nativeQueryRef':k}
            if role=='Category':proj['active']=j==0
            projs.append(proj)
        state[role]={'projections':projs}
    obj=dict(name=name,position=dict(x=x,y=y,width=w,height=h,z=idx*100,tabOrder=idx),visual={'visualType':kind,'query':{'queryState':state,'isDrillDisabled':False}})
    save(pg+'visuals/'+name+'/visual.json',obj,'visualContainer/2.1.0')
page(pages[0])
visual('slicer',15,15,210,140,Values=['Section'])
for j,k in enumerate(list(measures)[:4]):visual('card',235+258*j,15,249,140,Values=[k])
visual('clusteredColumnChart',15,170,550,340,Category=['Grade'],Y=['Students'])
visual('clusteredBarChart',580,170,685,340,Category=['Section','Student'],Y=['Average score'])
visual('tableEx',15,525,1250,180,Values=['Section','Students','Pass rate','Mean attendance','Below target','Section toppers'])
page(pages[1])
for j,k in enumerate(['Section','Status','Grade','Student']):visual('slicer',15+315*j,15,300,159,Values=[k])
visual('tableEx',15,185,1250,515,Values=['Section','Student','Attendance','Status','Python','SQL','Statistics','Total','Grade','Absent subject'])
