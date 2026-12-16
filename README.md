# Student Performance and Attendance Dashboard

Streamlit app for reviewing class results, attendance shortfalls and individual subject scores. Explore 60 synthetic students in two sections, adjust the attendance cutoff and download filtered records. No external database or credentials are needed.

## Run from VS Code

Open the extracted folder containing streamlit_app.py in VS Code. Install the Python and Python Debugger extensions. In the integrated terminal on Windows with Python 3.12, run

```powershell
py -3.12 -m venv .venv
.\.venv\Scripts\python.exe -m pip install -r requirements.txt
.\.venv\Scripts\python.exe -m streamlit run streamlit_app.py
```

Alternatively select the .venv interpreter using Python: Select Interpreter and press F5 after installing requirements. The included launch configuration starts Streamlit. Keep the entry point named streamlit_app.py because streamlit.py would conflict with the package import.

## Publish from VS Code

For a fresh ZIP, open Source Control, initialize a repository, review the files, stage them and commit. Use Publish to GitHub for a new repository and choose visibility. For an existing empty repository use Git: Add Remote, enter the repository URL and name it origin, then publish the main branch. For repositories with existing work, clone first and merge changes through a separate branch. Never publish private student data.

## Deploy

Sign in to [Streamlit Community Cloud](https://share.streamlit.io/), connect the GitHub account and create an app from the published repository. Choose the main branch, set the entry point to streamlit_app.py and select Python 3.12. Deploy and check that the initial count is 60. Section B should show an 80% pass rate.


## Reproduce the pilot
Use Python 3.11+ with pandas. From the extracted project folder run the following steps.

1. Install pandas with `python -m pip install pandas`.
2. Run `python src/build.py`. This regenerates the synthetic CSVs, reports, blank check template and HTML. Save completed manual checks under another name and keep real data outside this demo folder.
3. Run `python -m unittest discover -s tests -v`. Optionally run `node tests/filters.js` to test filter logic with a simulated page.
4. Run `python src/load_sample.py` for the bundled sample only. Open sql/oracle.sql in Oracle SQL Developer and run as a script in a fresh test schema with load.sql alongside it.
5. Independently grade S001–S020 using docs/02_SRS.md. Record the grades in a copy of reports/manual_template.csv before comparing with the final Oracle query. Investigate any mismatch.

## Findings from the synthetic run
46 of 60 passed (76.7%). Section A had 22 passes out of 30 and B had 24. Six of the 22 students below 75% also failed. Review those six first. S001 and S002 shared first place in A with 285/300 even though S002 attended only 74%. The sample deliberately tests this distinction. These figures do not describe actual students.

## Files and remaining work
The docs folder contains the synopsis, requirements and dictionary. The src folder builds the data and preview. See data for inputs and cleaned tables, reports for quality and checks, sql for Oracle and tests for automated checks.

Confirm provisional rules before real use. The read-only Oracle sample ran successfully. Full schema execution is pending. The app reads the bundled cleaned CSV. The original assignment lists Power BI as a deliverable. See powerbi for the separate Desktop project.

AI assistance was used to draft documentation, generate synthetic records and develop code and tests. Sources are Project_12.xlsx and Prompt_Pack.pdf.

## Project evidence

- [Watch the captioned demo](demo/Student_Dashboard_Demo.mp4). Eight captured views from the running app cover both sections, the attendance filter, CSV export and student details.
- [Worked sample](reports/grade_check.csv) contains 20 AI-assisted calculations. Run `python src/verify_sample.py` to compare with raw scores. Independent manual review remains open.
- [Oracle query](sql/readonly_sample.sql) returned 20 grades in ID order on Oracle FreeSQL. [Oracle comparison](reports/oracle_sample.csv) records all 20 matches. This read-only test uses the fixed sample with AB scored zero.
- For full database verification use **either** sql/run_once.sql **or** sql/oracle.sql with load.sql, once in a fresh writable test schema. Guest sessions cannot create the objects. The standalone script includes verify.sql. Expect 20 matches, 60 students, 46 passes, 22 attendance flags and three section toppers. These full database figures are test targets.
- In Power BI Desktop open powerbi/Students.pbip, keeping its two sibling directories intact. Refresh the embedded sample. Verify four cards, the section slicer and the section-to-student drill-down on Average score. Check section A shows S001 and S002. On Student records select Below 75% and F for six rows. Save as Students.pbix after validation. The source has passed report JSON schema checks only. To rebuild from the pilot CSV run `python src/powerbi.py` in a fresh copy as this rewrites the report definitions.
- Keep personal submission PDFs separate from the public repository. Only synthetic student rows are included here.
