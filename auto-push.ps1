$remoteUrl = "https://github.com/codecaffin4346/Financemanager---.git"
$branch = "main"
$intervalMinutes = 15

# Determine target start time (Today at 12:00 PM)
$now = Get-Date

# Set the start time to today at 12:00 PM
$startTime = $now.Date.AddHours(12)

# If it is already past 12:00 PM, adjust start time for immediate first run 
# or calculate the next 15-min interval, but since the user said "starting timeing is 12 pm today",
# and it is likely already past 12 PM, we will start pushing immediately on 15 minute intervals.
if ($now -gt $startTime) {
    Write-Host "It's past 12:00 PM. Starting the 15-minute push interval now."
} else {
    $timeToWait = ($startTime - $now).TotalSeconds
    Write-Host "Waiting until 12:00 PM to start pushing... ($([math]::Round($timeToWait / 60, 2)) minutes left)"
    Start-Sleep -Seconds $timeToWait
}

Write-Host "Auto-push script started. Pushing every $intervalMinutes minutes."

# Setup Git if needed
git branch -M $branch 2>$null

while ($true) {
    $currentTime = Get-Date -Format "yyyy-MM-dd HH:mm:ss"
    Write-Host "[$currentTime] Running automated push..."

    # Add all changes
    git add .

    # Commit with a timestamp
    git commit -m "Auto-commit at $currentTime"

    # Push to GitHub
    $pushResult = git push -u origin $branch 2>&1

    if ($LASTEXITCODE -eq 0) {
        Write-Host "[$currentTime] Successfully pushed to GitHub." -ForegroundColor Green
    } else {
        # Check if push failed because there were no changes
        if ($pushResult -match "nothing to commit" -or $pushResult -match "Everything up-to-date") {
             Write-Host "[$currentTime] Nothing to push (no changes or already up-to-date)." -ForegroundColor Yellow
        } else {
             Write-Host "[$currentTime] Push failed. Output: $pushResult" -ForegroundColor Red
        }
    }

    Write-Host "Waiting $intervalMinutes minutes until next push..."
    Start-Sleep -Seconds ($intervalMinutes * 60)
}
