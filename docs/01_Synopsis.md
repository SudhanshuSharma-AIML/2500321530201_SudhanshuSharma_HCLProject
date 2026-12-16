# Student Performance and Attendance Dashboard
Project 12 · HR and education · Working synopsis

## Problem
Faculty must compare separate marks and attendance records to identify students who need support. Manual comparisons can miss absent exams, misclassify borderline attendance and overlook students who share first place. The dashboard will bring these records together so faculty can review class results and follow up with individual students.

## Four measurable objectives

1. Match every enrolled student to one attendance record and all three subject records in the pilot.
2. Match all 20 independently hand-calculated grades to the Oracle grading procedure.
3. Identify every student below the attendance cutoff and exclude students exactly at the cutoff from that list.
4. Reconcile the pass rate and all first-place students for each section against independent calculations.

## Five questions for faculty

1. What percentage of enrolled students passed all subjects in each section?
2. Which students fall below the attendance requirement and by how much?
3. Who ranks first in each section, including ties?
4. Which subject has the most unsuccessful results, including absences?
5. Which students both missed the attendance target and failed to pass all subjects?

## Scope and data
The pilot covers one term, two sections and three equally weighted exams per student. It excludes predictions, automatic penalties and live student records. The source workbook contains the assignment only. Reproducible synthetic CSVs support testing until approved data is available.

## Tools and deliverables
Use Python and pandas to clean and merge records, Oracle SQL and PL/SQL to store and grade them, and Power BI and Streamlit to explore results. Deliver the KPI definitions, schema diagram, Python code, Oracle scripts, Power BI report and Streamlit app, data-quality report, insights, README, GitHub repository and demo video.

## Six-week plan

| Week | Work | Evidence |
|---|---|---|
| 1 | Confirm scope and grading policy | Synopsis and SRS |
| 2 | Generate or obtain records and validate fields | Dictionary and cleaning log |
| 3 | Load Oracle and calculate grades | Schema, views and procedure |
| 4 | Build Streamlit pages | Filters and student drill-down |
| 5 | Reconcile results and check edge cases | 20-student comparison |
| 6 | Document findings and demonstrate | Report, repository and video |

## Expected outcome
A teacher can select a section, see its pass rate and joint toppers, and trace a flagged student’s result to subject marks and attendance counts.
