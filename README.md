\# NET2008 PA3

This project automates a Docker report server.

Docker runs the application and generates reports.

Terraform creates and manages the infrastructure.

Ansible configures Nginx to serve the reports.

Bash automates the deployment process.

\## Requirements

Docker, Terraform, Ansible, Python 3, and Ubuntu WSL.

\## Run

Run "bash run.sh" to deploy the project.

Open http://localhost:8800/ to view the webpage.

JSON: http://localhost:8800/summary.json

XML: http://localhost:8800/summary.xml

Validate with "python3 tools/check\_report.py http://localhost:8800".

Clean up with "bash run.sh destroy".

