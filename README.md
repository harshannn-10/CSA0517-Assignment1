# CSA0517 – Assignment 1

Public repository for the four DBMS assignment submissions.

## Required structure

- `Assignment_1.1/Report.pdf` and `Report.docx`
- `Assignment_1.2/Report.pdf` and `Report.docx`
- `Assignment_1.3/Report.pdf`, `Report.docx`, and `SQL/`
- `Assignment_1.4/Report.pdf`, `Report.docx`, and `SQL/`
- `Diagrams/DBMS_Assignments_1.1_to_1.4_Diagrams.pdf`
- `Evidence/MySQL_Screenshots.pdf`

## SQL safety

Read `Assignment_1.3/SQL/00_READ_FIRST.txt` before running SQL. The Assignment 1.3 operational queries are read-only. Check whether `Artifact_Owner` already exists before running the Assignment 1.4 script. Do not rerun schema creation or data-generation scripts against the populated live database.

## Add the original PDF/DOCX files and screenshot evidence

The assignment ZIP and the 35-page evidence PDF were inspected in the ChatGPT session. The GitHub connection available here could commit text files but did not expose a binary-file upload operation, so the report PDFs, DOCX files, diagram PDF, and screenshot PDF are **not yet present in this repository**. Folder READMEs are placeholders, not substitutes for those files.

After downloading the two source files to your PC, extract the ZIP and copy/rename the files as follows (adjust the two source paths if Windows saved them elsewhere):

```powershell
# Run from the cloned repository root
Expand-Archive "$HOME\Downloads\CSA0517-Assignment1.zip" "$env:TEMP\CSA0517-source" -Force
$src = "$env:TEMP\CSA0517-source\CSA0517-Assignment1-Complete-Package"

Copy-Item "$src\Assignment_1.1\Assignment_1.1.pdf" "Assignment_1.1\Report.pdf"
Copy-Item "$src\Assignment_1.1\Assignment_1.1.docx" "Assignment_1.1\Report.docx"
Copy-Item "$src\Assignment_1.2\Assignment_1.2.pdf" "Assignment_1.2\Report.pdf"
Copy-Item "$src\Assignment_1.2\Assignment_1.2.docx" "Assignment_1.2\Report.docx"
Copy-Item "$src\Assignment_1.3\Assignment_1.3.pdf" "Assignment_1.3\Report.pdf"
Copy-Item "$src\Assignment_1.3\Assignment_1.3.docx" "Assignment_1.3\Report.docx"
Copy-Item "$src\Assignment_1.4\Assignment_1.4.pdf" "Assignment_1.4\Report.pdf"
Copy-Item "$src\Assignment_1.4\Assignment_1.4.docx" "Assignment_1.4\Report.docx"
Copy-Item "$src\Diagrams\DBMS_Assignments_1.1_to_1.4_Diagrams.pdf" "Diagrams\DBMS_Assignments_1.1_to_1.4_Diagrams.pdf"
Copy-Item "$src\SQL\03_operational_queries.sql" "Assignment_1.3\SQL\03_operational_queries.sql"
Copy-Item "$src\SQL\04_artifact_owner.sql" "Assignment_1.4\SQL\04_artifact_owner.sql"
Copy-Item "$HOME\Downloads\Screenshot of schemas and results .pdf" "Evidence\MySQL_Screenshots.pdf"

git add .
git commit -m "Add assignment reports, diagrams and MySQL evidence"
git push origin main
```

The SQL scripts and their safety notes have already been committed in this repository. Review the evidence PDF before submission; it contains schema/table listings, SQL and result grids, ownership history, loan/exhibition outputs, and validation/error examples.
