# run_local_daily.ps1 - the daily MRI run on the operator's PC (option A, operator 2026-10-04).
#
# Why local: the cost-of-capital anchor needs an equity aggregate built from the screener's data, which only this
# machine has at hand; the cloud run publishes it "degraded" every day (P0.7). This run builds the macro, sector,
# anchor and shock layers here, for rs2-local (which reads outputs/ directly) and for the screener (whose PC run reads
# outputs/ through MRI_OUTPUTS_DIR and commits the public/data/mri/ snapshot the cloud backstop reads). No news: news
# is the cloud job's (live feeds, live AI) - config/daily_pipeline_local.yaml turns it off.
#
# Steps, each logged to logs/local_daily/local_daily_<timestamp>.log; any failure exits non-zero (Task Scheduler's
# "Last Result" shows it):
#   1. the import check (a stale editable install stopped the daily run for four months once)
#   2. refresh data/external/screener_mirror - a shallow, sparse clone of the screener repository's published data
#      (origin/main: public/data/financials/, fundamentals_history.json, cik_map.json, stocks.csv), never the
#      developer tree or the publish clone, which other processes own
#   3. rebuild data/anchors/equity_aggregate.json from the mirror (the input of the implied ERP)
#   4. on the 1st of the month, refresh data/anchors/erp_history.csv (Damodaran, annual; a failure keeps the old file)
#   5. refresh the stored sector ETF price panel (sector_proxy_prices; the cost-of-capital anchor's sector loadings
#      are betas measured on it). Non-fatal: a failed refresh is logged as a WARNING and listed in the "done" line,
#      and the anchor then withholds the loadings and builds degraded when the panel is more than 10 days old, so
#      step 7 fails loudly instead of the loadings going stale unnoticed (it went unrefreshed 2026-09-18..11-11)
#   6. the daily diagnostic with config/daily_pipeline_local.yaml
#   7. refuse success unless outputs/cost_of_capital_anchor.json is dated today (UTC run date: today or yesterday
#      here) and not degraded
#   8. export the files the screener reads (stock-screener scripts/mri_sync.py SNAPSHOT_FILES) to $ExportDir, a folder
#      every account can read: the screener's PC run is a GitHub runner service running as NETWORK SERVICE, which
#      cannot read this repository under the user's profile (its log said "MRI outputs directory not found" every
#      day); the runner's .env points MRI_OUTPUTS_DIR there
param([string]$ScreenerRepoUrl = "https://github.com/riperdy-tech/stock-screener.git",
      [string]$ExportDir = "C:\ProgramData\stocks-mri\outputs")

$ErrorActionPreference = "Stop"
$ScriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$RepoRoot = Resolve-Path (Join-Path $ScriptDir "..")
Set-Location $RepoRoot
$Py = Join-Path $RepoRoot ".venv\Scripts\python.exe"

$LogDir = Join-Path $RepoRoot "logs\local_daily"
New-Item -ItemType Directory -Force -Path $LogDir | Out-Null
$LogPath = Join-Path $LogDir ("local_daily_" + (Get-Date -Format "yyyyMMdd_HHmmss") + ".log")

function Log([string]$msg) {
    $line = (Get-Date -Format "yyyy-MM-dd HH:mm:ss") + " " + $msg
    Write-Host $line
    Add-Content -Path $LogPath -Value $line -Encoding utf8
}

$global:NonFatalFailures = @()

# outputs\job_status.json (job, last start, last success, last exit code, warnings, non-fatal failures) for a monitor.
# job_status.py is stdlib-only so it works when the editable install is broken; it never fails this job.
$JobStatusPy = Join-Path $ScriptDir "job_status.py"
function JobStatus([string[]]$JobArgs) {
    try { & $Py $JobStatusPy --job macro_daily @JobArgs *>> $LogPath } catch { Log "job status not written: $_" }
    $global:LASTEXITCODE = 0
}
function Finish([int]$code) {
    $a = @("finish", "--exit-code", "$code")
    if ($code -eq 0) { $a += @("--warnings-from", (Join-Path $RepoRoot "outputs\daily_diagnostic_summary.json")) }
    foreach ($n in $global:NonFatalFailures) { $a += @("--non-fatal", $n) }
    JobStatus $a
    exit $code
}
trap { Log "unhandled error: $_"; Finish 1 }
JobStatus @("start")

function Step([string]$name, [scriptblock]$block, [switch]$NonFatal) {
    Log "step: $name"
    # native commands (git, python) write progress to stderr; Windows PowerShell 5.1 turns that into an error record
    # under "Stop", so a step is judged by its exit code alone
    $ErrorActionPreference = "Continue"
    & $block *>> $LogPath
    if ($LASTEXITCODE -ne 0) {
        if ($NonFatal) {
            Log "step FAILED (non-fatal, kept the previous file): $name (exit $LASTEXITCODE)"
            $global:NonFatalFailures += $name
            $global:LASTEXITCODE = 0
            return
        }
        Log "step FAILED: $name (exit $LASTEXITCODE); see $LogPath"
        Finish $LASTEXITCODE
    }
}

Step "import check" { & $Py (Join-Path $ScriptDir "check_macro_engine_import.py") }

$Mirror = Join-Path $RepoRoot "data\external\screener_mirror"
if (-not (Test-Path (Join-Path $Mirror ".git"))) {
    Step "mirror: clone" { git clone -q --depth 1 --filter=blob:none --no-checkout $ScreenerRepoUrl $Mirror }
    Step "mirror: sparse set" {
        git -C $Mirror sparse-checkout set --no-cone /public/data/financials/ /public/data/fundamentals_history.json /public/data/cik_map.json /public/data/stocks.csv
    }
}
Step "mirror: fetch" { git -C $Mirror fetch -q --depth 1 origin main }
Step "mirror: reset" { git -C $Mirror reset -q --hard FETCH_HEAD }
$MirrorData = Join-Path $Mirror "public\data"
Log ("mirror at " + (git -C $Mirror log -1 --format="%h %cI %s"))

Step "equity aggregate" { & $Py scripts/build_equity_aggregate.py --data-dir $MirrorData --out data/anchors/equity_aggregate.json }

if ((Get-Date).Day -eq 1) {
    Step "erp history (monthly)" { & $Py scripts/fetch_erp_history.py --out data/anchors/erp_history.csv } -NonFatal
}

# The panel is read from the store, and `ingest-sector-proxy-prices` fetches every proxy and the benchmark (18 tickers,
# Yahoo, provider: yahoo in config/sector_validation.yaml) and replaces their stored history in one step.
Step "sector price panel (ingest-sector-proxy-prices)" {
    & $Py -m macro_engine.cli ingest-sector-proxy-prices --config config/sector_validation.yaml
} -NonFatal

Step "daily diagnostic (local config)" {
    & $Py -m macro_engine.cli run-daily-diagnostic --config config/daily_pipeline_local.yaml --archive
}

# Rewrites outputs\sector_validation.json/.md from the store tables the diagnostic just refreshed (the cloud job runs the same command; this
# PC's copy stopped at 2026-09-18 because nothing here wrote it).
Step "sector validation report (write-sector-validation-report)" {
    & $Py -m macro_engine.cli write-sector-validation-report --config config/sector_validation.yaml
} -NonFatal

# Shadow risk dial (WO_RD2): a stamp for the record, read by one paper-only screener book (no real-money book). Exported below as an optional file.
Step "shadow risk dial (write-risk-state)" {
    & $Py -m macro_engine.cli write-risk-state
} -NonFatal

# Daily market state (WO_MK1): stress step and driver from stored prices. Additive; exported below as an optional file.
Step "market state (write-market-state)" {
    & $Py -m macro_engine.cli write-market-state
} -NonFatal

# Daily economy state (WO_ME1): inflation, policy, jobs and growth against fixed references. Additive; exported below as an optional file.
Step "economy state (write-economy-state)" {
    & $Py -m macro_engine.cli write-economy-state
} -NonFatal

# Measured driver exposures (WO_MD1): how each sector fund responds to the market, the 10-year yield and oil. Additive; exported below as an optional file.
Step "driver exposures (write-driver-exposures)" {
    & $Py -m macro_engine.cli write-driver-exposures
} -NonFatal

# The daily read (WO_MN1): one cloud-model call that says why, from the news; quotes checked by code. Additive; exported below as an optional file.
# MRI_DAILY_READ=off skips it (operator 2026-12-19: cloud reads paused); the last daily_read.json stays as it is.
if ($env:MRI_DAILY_READ -ne "off") {
    Step "daily read (write-daily-read)" {
        & $Py -m macro_engine.cli write-daily-read
    } -NonFatal
} else { Write-Host "daily read skipped: MRI_DAILY_READ=off" }

Step "anchor check" {
    & $Py -c @"
import json, sys
from datetime import date
a = json.load(open('outputs/cost_of_capital_anchor.json', encoding='utf-8'))
reasons = (a.get('provenance') or {}).get('degradation_reasons') or []
age = (date.today() - date.fromisoformat(a.get('asof') or '1900-01-01')).days   # the run date is UTC: 0 or 1 here
ok = 0 <= age <= 1 and a.get('degraded') is False
print('cost_of_capital_anchor', a.get('asof'), 'degraded', a.get('degraded'), reasons)
sys.exit(0 if ok else 3)
"@
}

Log "step: export for the screener runner -> $ExportDir"
New-Item -ItemType Directory -Force -Path $ExportDir | Out-Null
foreach ($name in @("current_sector_ranking.json", "current_regime.json", "cost_of_capital_anchor.json",
                    "long_run_growth_anchor.json", "sector_multiple_bands.json")) {
    $src = Join-Path $RepoRoot "outputs\$name"
    if (-not (Test-Path $src)) { Log "export FAILED: $src is missing"; Finish 4 }
    Copy-Item $src (Join-Path $ExportDir "$name.tmp") -Force
    Move-Item (Join-Path $ExportDir "$name.tmp") (Join-Path $ExportDir $name) -Force   # no reader sees half a file
}
# Optional (D5, 2026-10-22): the shock register; and the risk dial (2026-11-13: the screener's paper-only book equal_dial reads
# its month_decision). A missing file is skipped, never a failure of this run.
foreach ($name in @("shock_register.json", "risk_state.json", "daily_diagnostic_summary.json", "regime_timeline.json",
                   "macro_features_timeline.json", "sector_validation.json", "market_state.json", "economy_state.json", "driver_exposures.json", "daily_read.json")) {   # the last five: the stockpeak macro page (WO_MP1)
    $src = Join-Path $RepoRoot "outputs\$name"
    if (-not (Test-Path $src)) { Log "export skipped (optional): $src is missing"; continue }
    Copy-Item $src (Join-Path $ExportDir "$name.tmp") -Force
    Move-Item (Join-Path $ExportDir "$name.tmp") (Join-Path $ExportDir $name) -Force
}
if ($global:NonFatalFailures.Count -gt 0) {
    Log ("done WITH WARNINGS: non-fatal step(s) failed: " + ($global:NonFatalFailures -join "; "))
} else {
    Log "done"
}
Finish 0
