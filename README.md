# SRE Chaos Lab
A small service with monitoring, alerting and failure testing.

**Stack:** Python, Docker Compose, Prometheus, Grafana, PowerShell

**Demo:** https://youtu.be/hZHxUQRvhP8

## Run it
1. `docker compose up -d --build`
2. Open Grafana at http://localhost:3000
3. Add Prometheus (http://prometheus:9090) as a data source
4. Import `dashboard.json` and create the "App down" alert:
   `up{job="app"}` below 1, pending 30s
5. `powershell -ExecutionPolicy Bypass -File .\chaos.ps1`

## Results
The alert fired 41 seconds after the app was stopped.
See [POSTMORTEM.md](POSTMORTEM.md).

![Alert firing](screenshots/alert-firing.png)
![Alert history](screenshots/alert-history.png)
![Dashboard](screenshots/dashboard.png)