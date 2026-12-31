param(
    [Parameter(Mandatory = $true)]
    [string]$ProjectName
)

$Root = Split-Path -Parent $PSScriptRoot
$Files = Get-ChildItem -Path $Root -Recurse -File -Include "*.md","*.json","*.toml" |
    Where-Object { $_.FullName -notmatch "\\.git\\" }

$Count = 0
foreach ($File in $Files) {
    $Content = Get-Content -Path $File.FullName -Raw -Encoding UTF8
    if ($Content -match "\{\{PROJECT_NAME\}\}") {
        $Updated = $Content.Replace("{{PROJECT_NAME}}", $ProjectName)
        Set-Content -Path $File.FullName -Value $Updated -Encoding UTF8 -NoNewline
        $Count++
    }
}
Write-Host "Initialized template for '$ProjectName' ($Count files updated)."
Write-Host "Next step: run /product-spec with your AI Coding Agent."
