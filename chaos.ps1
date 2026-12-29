$log = "incident-log.txt"
function Log($msg) {
    "$(Get-Date -Format 'HH:mm:ss')  $msg" | Tee-Object -FilePath $log -Append
}

Log "Stopping app"
docker compose stop app
Start-Sleep -Seconds 90
Log "Restarting app"
docker compose start app
Log "App restarted"