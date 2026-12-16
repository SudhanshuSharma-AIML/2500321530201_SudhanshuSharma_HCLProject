# Software requirements specification
## Introduction and overall description
Faculty review one term at a time. A coordinator prepares the files and verifies grades. The prototype uses anonymous IDs. Oracle and Streamlit are required for final acceptance.

## Functional requirements

| ID | Requirement | Priority |
|---|---|---|
| FR1 | Validate one attendance row and three unique subject rows per student before joining | Must |
| FR2 | Record cleaning counts and reject unexplained missing scores | Must |
| FR3 | Calculate grades in PL/SQL and retain explicit absences | Must |
| FR4 | Show pass rate, joint toppers and low attendance by section | Must |
| FR5 | Provide slicers and drill-down from section to student | Must |
| FR6 | Compare unsuccessful results across subjects | Should |

## Non-functional requirements

| ID | Quality | Measurement |
|---|---|---|
| NFR1 | Accuracy | 20 of 20 manual grades match Oracle |
| NFR2 | Repeatability | Two runs with the same seed yield identical cleaned CSVs |
| NFR3 | Privacy | Zero personal names or contact fields in published samples |
| NFR4 | Traceability | Every cleaning rule reports an affected row count |

## Proposed KPI rules for the pilot
Each exam is out of 100. An explicit AB counts as zero and fails that subject. An unexplained blank blocks processing. Pass requires at least 40 in every subject. Grade F applies to any failure. Otherwise the three-mark mean gives A at 80 or above, B at 60 or above and C below 60. Rank passing students by total within section using competition ranking (1, 1, 3). All rank-one students are toppers.

Pass rate = 100 × passing students / enrolled students in the selection. Attendance = 100 × attended / held. Flag strictly below 75% using unrounded values. Shortfall is the positive difference from 75 in percentage points. Attendance does not change grades. Count each student once per subject when comparing failures.

## Data requirements and acceptance
See Data_dictionary.csv for raw fields. The pilot uses the attendance register as its roster. A production run needs an independent enrolment list to detect students absent from both sources. Check AB, 39/40 marks, 74/75% attendance and shared first place. Require a matching manual sample, correct low-attendance list and working pass-rate and topper views in Power BI and Streamlit before submission.
