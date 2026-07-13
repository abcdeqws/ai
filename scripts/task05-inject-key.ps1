# Task 05: inject key from D:\tmp\key.txt into workspace\.env (no stdout of secret)
$ErrorActionPreference = 'Stop'
$KeyFile = 'D:\tmp\key.txt'
$EnvFile = 'D:\tmp\RuyiHermesAgent\workspace\.env'
$BaseUrl = 'https://api.siliconflow.cn/v1'

if (-not (Test-Path $KeyFile)) {
    Write-Error "KEY_FILE_MISSING: $KeyFile"
}
$key = (Get-Content $KeyFile -Raw).Trim()
if (-not $key.StartsWith('sk-')) {
    Write-Error 'KEY_INVALID_PREFIX: must start with sk-'
}

$lines = Get-Content $EnvFile
$out = New-Object System.Collections.Generic.List[string]
$seenOpenAIKey = $false
$seenBaseUrl = $false
foreach ($line in $lines) {
    if ($line -match '^\s*#?\s*OPENAI_API_KEY\s*=') {
        $out.Add("OPENAI_API_KEY=$key")
        $seenOpenAIKey = $true
        continue
    }
    if ($line -match '^\s*#?\s*OPENAI_BASE_URL\s*=') {
        $out.Add("OPENAI_BASE_URL=$BaseUrl")
        $seenBaseUrl = $true
        continue
    }
    $out.Add($line)
}
if (-not $seenOpenAIKey) { $out.Add("OPENAI_API_KEY=$key") }
if (-not $seenBaseUrl) { $out.Add("OPENAI_BASE_URL=$BaseUrl") }
$out | Set-Content $EnvFile -Encoding UTF8
Write-Output 'KEY_INJECTED_OK'
