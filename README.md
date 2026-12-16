# Student Performance and Attendance Dashboard

[Live dashboard](https://2500321530201-sudhanshusharma-hclproject-ane9gczovonyje7sfrkmgr.streamlit.app/) | [GitHub repository](https://github.com/SudhanshuSharma-AIML/2500321530201_SudhanshuSharma_HCLProject) | [Captioned demo](demo/Student_Dashboard_Demo.mp4)

Streamlit app for reviewing class results, attendance shortfalls and individual subject scores. Explore 60 synthetic students in two sections, adjust the attendance cutoff and download filtered records. No external database or credentials are needed.

## Run from VS Code

Open the extracted folder containing streamlit_app.py in VS Code. Install the Python and Python Debugger extensions. In the integrated terminal on Windows with Python 3.12, run

```powershell
py -3.12 -m venv .venv
.\.venv\Scripts\python.exe -m pip install -r requirements.txt
.\.venv\Scripts\python.exe -m streamlit run streamlit_app.py
```

Alternatively select the .venv interpreter using Python: Select Interpreter and press F5 after installing requirements. The included launch configuration starts Streamlit. Keep the entry point named streamlit_app.py because streamlit.py would conflict with the package import.

## Reproduce the results

Use Python 3.12 with the libraries in requirements.txt. Run these commands from the project folder in the activated virtual environment. The build script regenerates the sample files and blank CSV template. Save independent work separately.

```powershell
python src/build.py
python -m unittest discover -s tests -v
```

## Power BI

Open [the saved PBIX](powerbi/Student_Performance_Dashboard.pbix). Select Section A to see 30 students and a 73.3% pass rate. Drill down on the average marks chart to inspect individual scores. On Student records, select Below 75% and F to see six students. The editable project is powerbi/Students.pbip. Keep its two sibling folders together and refresh the embedded data when opening the project.

## Oracle

[SD12_Final.sql](sql/SD12_Final.sql) consolidates the table definitions, complete 60-student seed, inserts, PL/SQL grading procedure, views and checks. Use Run Script in a writable Oracle test schema. It creates missing SD12 tables, replaces project views and the procedure, inserts missing keys, recalculates grades and commits. Use a fresh schema for an independent run. The seed packs each record into four three-digit fields in order of attendance, Python, SQL and Statistics. S003 missed Python. The two input CSVs are under data/raw.

[Oracle output](reports/Oracle_Output.webp) shows the result after the complete seed was loaded. The result is 60 students, 180 exams, 46 passes, 22 below target, three section toppers and 20 matching grade and total pairs. The last check uses fixed reference values. The [manual review](docs/Manual_Grade_Check.pdf) compares the [original entries](reports/Manual_Original.webp) with the app and Oracle. All 20 totals and 16 original grades matched. Four grades changed to F after applying the subject minimum. The [comparison](reports/manual_review.csv) records each change.

## Findings

46 of 60 passed (76.7%). Section A had 22 passes out of 30 and B had 24. Six of the 22 students below 75% also failed. Review those six first. S001 and S002 shared first place in A with 285/300 even though S002 attended only 74%. The sample deliberately tests this distinction. These figures do not describe actual students.

## Rules and limitations

The scope is one synthetic term. Each subject requires 40 marks. Attendance below 75% is flagged separately. See docs/02_SRS.md for the grade bands and ranking rules. AI assisted with documentation, implementation, synthetic data generation and testing. Project_12.xlsx and Prompt_Pack.pdf supplied the assignment and workflow.
