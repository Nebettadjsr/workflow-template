<#
Token log of the team (see agent/SUPERVISOR_INSTRUCTIONS.md#token-log).

Session mode (default): called by the Claude Code Stop hook in .claude/settings.json. Reads the hook
input from stdin. At most every TOKENLOG_INTERVAL_MIN minutes (default 120) it sums the token usage of
the current session (main transcript plus subagents) and appends one line to
tokenlog/<username>-sessions.csv, but only when the numbers changed since the last line of this session.

Story mode: called by the supervisor after a story is done:
  powershell -NoProfile -ExecutionPolicy Bypass -File .claude/hooks/tokenlog.ps1 -Story 123 -CoderTokens 180000 -ReviewerTokens 40000

Both modes write into the .tokenlog worktree (branch "tokenlog"), commit and push. The script never fails
the hook: every error is written to .tokenlog/.state/error.log and the script exits 0.

Environment for tests: TOKENLOG_INTERVAL_MIN (minutes), TOKENLOG_DRYRUN=1 (write the CSV, no git).
#>
param(
    [string]$Story = "",
    [long]$CoderTokens = -1,
    [long]$ReviewerTokens = -1
)

$ErrorActionPreference = "Stop"
$utf8 = New-Object System.Text.UTF8Encoding($false)

function Get-ProjectDir {
    if ($env:CLAUDE_PROJECT_DIR) { return $env:CLAUDE_PROJECT_DIR }
    return (Split-Path -Parent (Split-Path -Parent $PSScriptRoot))
}

function Get-GitLabUser([string]$projectDir) {
    $localFile = Join-Path $projectDir "CLAUDE.local.md"
    if (-not (Test-Path $localFile)) { return $null }
    foreach ($line in [IO.File]::ReadAllLines($localFile, $utf8)) {
        if ($line -match '^\s*-\s*GitLab username:\s*([A-Za-z0-9._-]+)\s*$') { return $Matches[1] }
    }
    return $null
}

function Add-CsvLine([string]$file, [string]$header, [string]$line) {
    if (-not (Test-Path $file)) { [IO.File]::WriteAllText($file, $header + "`n", $utf8) }
    [IO.File]::AppendAllText($file, $line + "`n", $utf8)
}

function Publish-Log([string]$worktree, [string]$relFile, [string]$message) {
    if ($env:TOKENLOG_DRYRUN -eq "1") { return }
    $env:GIT_TERMINAL_PROMPT = "0"
    $env:GIT_SSH_COMMAND = "ssh -o BatchMode=yes -o ConnectTimeout=10"
    & git -C $worktree add -- $relFile | Out-Null
    & git -C $worktree commit -q -m $message | Out-Null
    for ($i = 0; $i -lt 2; $i++) {
        & git -C $worktree pull -q --rebase origin tokenlog 2>$null | Out-Null
        & git -C $worktree push -q origin tokenlog 2>$null | Out-Null
        if ($LASTEXITCODE -eq 0) { return }
    }
    throw "push to branch tokenlog failed; the entry is committed locally and goes out with the next push"
}

function Get-SessionUsage([string]$transcript, [string]$sessionId) {
    $files = @($transcript)
    $subDir = Join-Path (Join-Path (Split-Path -Parent $transcript) $sessionId) "subagents"
    if (Test-Path $subDir) { $files += @(Get-ChildItem -Path $subDir -Filter *.jsonl | ForEach-Object { $_.FullName }) }

    $seen = @{}
    $sum = @{ input = [long]0; output = [long]0; cacheWrite = [long]0; cacheRead = [long]0 }
    foreach ($file in $files) {
        foreach ($line in [IO.File]::ReadLines($file, $utf8)) {
            if (-not $line.Contains('"usage":{') -or -not $line.Contains('"role":"assistant"')) { continue }
            if ($line -notmatch '"id":"(msg_[^"]+)"') { continue }
            $id = $Matches[1]
            if ($seen.ContainsKey($id)) { continue }   # one message is stored once per content block
            $seen[$id] = $true
            $start = $line.IndexOf('"usage":{')
            $usage = $line.Substring($start, [Math]::Min(800, $line.Length - $start))
            if ($usage -match '"input_tokens":(\d+)') { $sum.input += [long]$Matches[1] }
            if ($usage -match '"output_tokens":(\d+)') { $sum.output += [long]$Matches[1] }
            if ($usage -match '"cache_creation_input_tokens":(\d+)') { $sum.cacheWrite += [long]$Matches[1] }
            if ($usage -match '"cache_read_input_tokens":(\d+)') { $sum.cacheRead += [long]$Matches[1] }
        }
    }
    return $sum
}

$projectDir = Get-ProjectDir
$worktree = Join-Path $projectDir ".tokenlog"
$stateDir = Join-Path $worktree ".state"

try {
    if (-not (Test-Path (Join-Path $worktree "tokenlog"))) { exit 0 }   # onboarding step not done yet
    $user = Get-GitLabUser $projectDir
    if (-not $user) { exit 0 }                                            # CLAUDE.local.md missing or incomplete
    if (-not (Test-Path $stateDir)) { New-Item -ItemType Directory -Path $stateDir | Out-Null }
    $now = Get-Date
    $date = $now.ToString("yyyy-MM-dd")
    $time = $now.ToString("HH:mm")

    if ($Story) {
        $relFile = "tokenlog/$user-stories.csv"
        Add-CsvLine (Join-Path $worktree $relFile) "date,time,work_item,coder_tokens,reviewer_tokens" `
            "$date,$time,$Story,$CoderTokens,$ReviewerTokens"
        Publish-Log $worktree $relFile "chore(tokenlog): $user story $Story"
        exit 0
    }

    $hookInput = [Console]::In.ReadToEnd() | ConvertFrom-Json
    $sessionId = [string]$hookInput.session_id
    $transcript = [string]$hookInput.transcript_path
    if (-not $sessionId -or -not $transcript -or -not (Test-Path $transcript)) { exit 0 }

    # kitchen timer: do nothing until the interval has passed for this session
    $interval = 120
    if ($env:TOKENLOG_INTERVAL_MIN) { $interval = [int]$env:TOKENLOG_INTERVAL_MIN }
    $stamp = Join-Path $stateDir "$sessionId.last"
    if (Test-Path $stamp) {
        $last = [DateTime]::Parse([IO.File]::ReadAllText($stamp, $utf8).Trim())
        if (($now - $last).TotalMinutes -lt $interval) { exit 0 }
    }
    [IO.File]::WriteAllText($stamp, $now.ToString("o"), $utf8)

    $u = Get-SessionUsage $transcript $sessionId
    $session = $sessionId.Substring(0, [Math]::Min(8, $sessionId.Length))
    $values = "$($u.input),$($u.output),$($u.cacheWrite),$($u.cacheRead)"
    $relFile = "tokenlog/$user-sessions.csv"
    $csv = Join-Path $worktree $relFile

    # write only when the numbers changed since the last line of this session
    if (Test-Path $csv) {
        $previous = [IO.File]::ReadAllLines($csv, $utf8) | Where-Object { $_ -match "^[^,]*,[^,]*,$session," } | Select-Object -Last 1
        if ($previous -and $previous.EndsWith(",$values")) { exit 0 }
    }
    Add-CsvLine $csv "date,time,session,input_tokens,output_tokens,cache_write_tokens,cache_read_tokens" `
        "$date,$time,$session,$values"
    Publish-Log $worktree $relFile "chore(tokenlog): $user session $session"
}
catch {
    try {
        if (-not (Test-Path $stateDir)) { New-Item -ItemType Directory -Path $stateDir | Out-Null }
        [IO.File]::AppendAllText((Join-Path $stateDir "error.log"), "$(Get-Date -Format o) $($_.Exception.Message)`n", $utf8)
    } catch { }
}
exit 0
