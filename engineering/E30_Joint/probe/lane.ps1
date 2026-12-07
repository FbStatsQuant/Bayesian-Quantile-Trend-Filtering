# E30 mixing probe: one sequential lane (one R process at a time). Two lanes run side by side (the ED's budget: <= 2 R processes).
# Each row: joint_run.R (unchanged copy in run/), PID logged in pids.txt, killed (with its children) if it passes 30 min of wall time.
# A lane starts no new row if the file STOP exists or after the cutoff time (the ED's 15:00 stop, minus one row).
# Usage: powershell -File lane.ps1 <manifest.csv> <out folder> <rows, comma-separated> <cutoff HH:mm>
param([string]$Manifest, [string]$Out, [string]$Rows, [string]$Cutoff = "14:15")
$here = Split-Path -Parent $MyInvocation.MyCommand.Path
$run = Join-Path $here "run"; $logs = Join-Path $here "logs"; New-Item -ItemType Directory -Force $logs | Out-Null
$rscript = "C:\Users\felip\AppData\Local\Programs\R\R-4.6.1\bin\Rscript.exe"
$man = (Resolve-Path $Manifest).Path; $cut = [datetime]::ParseExact($Cutoff, "HH:mm", $null)
foreach ($i in $Rows.Split(",")) {
  if (Test-Path (Join-Path $here "STOP")) { Add-Content (Join-Path $here "lane_events.txt") "$(Get-Date -Format s) STOP file: lane ends before row $i"; break }
  if ((Get-Date) -gt $cut) { Add-Content (Join-Path $here "lane_events.txt") "$(Get-Date -Format s) cutoff $Cutoff passed: lane ends before row $i"; break }
  $tag = "{0}_{1}" -f [IO.Path]::GetFileNameWithoutExtension($Manifest), $i
  $p = Start-Process -FilePath $rscript -WorkingDirectory $run -WindowStyle Hidden -PassThru `
       -ArgumentList @("--vanilla", "joint_run.R", "code", $man, $Out, $i) `
       -RedirectStandardOutput (Join-Path $logs "$tag.out") -RedirectStandardError (Join-Path $logs "$tag.err")
  "{0} {1} {2}" -f $p.Id, $tag, (Get-Date -Format "yyyy-MM-dd HH:mm:ss") | Add-Content (Join-Path $here "pids.txt")
  $done = $p.WaitForExit(30 * 60 * 1000)
  if (-not $done) { taskkill /T /F /PID $p.Id | Out-Null; Add-Content (Join-Path $here "lane_events.txt") "$(Get-Date -Format s) row $i ($tag) passed 30 min: killed" }
  else { Add-Content (Join-Path $here "lane_events.txt") "$(Get-Date -Format s) row $i ($tag) finished" }
}
Add-Content (Join-Path $here "lane_events.txt") "$(Get-Date -Format s) lane [$Rows] done"
