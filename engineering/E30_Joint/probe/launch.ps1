# E30 mixing probe launcher (PC). Starts one Rscript per manifest row (joint_run.R, unchanged copy in run/) and records the Windows PIDs
# in pids.txt so that only the probe's own processes are ever stopped.
# Usage: powershell -File launch.ps1 <manifest.csv> <out folder> <row indices, comma-separated>
param([string]$Manifest, [string]$Out, [string]$Rows)
$here = Split-Path -Parent $MyInvocation.MyCommand.Path
$run = Join-Path $here "run"; $logs = Join-Path $here "logs"
New-Item -ItemType Directory -Force $logs | Out-Null
$rscript = "C:\Users\felip\AppData\Local\Programs\R\R-4.6.1\bin\Rscript.exe"
foreach ($i in $Rows.Split(",")) {
  $tag = "{0}_{1}" -f [IO.Path]::GetFileNameWithoutExtension($Manifest), $i
  $p = Start-Process -FilePath $rscript -WorkingDirectory $run -WindowStyle Hidden -PassThru `
       -ArgumentList @("--vanilla", "joint_run.R", "code", (Resolve-Path $Manifest).Path, $Out, $i) `
       -RedirectStandardOutput (Join-Path $logs "$tag.out") -RedirectStandardError (Join-Path $logs "$tag.err")
  "{0} {1} {2}" -f $p.Id, $tag, (Get-Date -Format "yyyy-MM-dd HH:mm:ss") | Add-Content (Join-Path $here "pids.txt")
  Write-Output ("started PID {0} ({1})" -f $p.Id, $tag)
}
