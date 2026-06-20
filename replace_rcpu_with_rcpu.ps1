# RCPU Batch Replace Script (PowerShell)
# Run this script in the rcpu_source directory to replace all SCASH references with RCPU

Write-Host "Starting batch replacement of SCASH -> RCPU..."

$sourceDir = "."

# Get all text files
$files = Get-ChildItem -Path $sourceDir -Recurse -File -Include *.cpp,*.h,*.rc,*.txt,*.md,*.py,*.sh,*.am,*.ac,*.mk,Makefile*,*.in,*.yml,*.yaml,*.json

foreach ($file in $files) {
    $content = Get-Content $file.FullName -Raw
    if ($content -match 'scash|SCASH|Scash') {
        $newContent = $content `
            -replace 'scash', 'rcpu' `
            -replace 'SCASH', 'RCPU' `
            -replace 'Scash', 'Rcpu'
        Set-Content -Path $file.FullName -Value $newContent -NoNewline
        Write-Host "Modified: $($file.FullName)"
    }
}

# Rename directories
Get-ChildItem -Path $sourceDir -Recurse -Directory | Where-Object { $_.Name -match 'scash' } | ForEach-Object {
    $newName = $_.Name -replace 'scash', 'rcpu'
    Rename-Item -Path $_.FullName -NewName $newName
    Write-Host "Renamed directory: $($_.Name) -> $newName"
}

# Rename files
Get-ChildItem -Path $sourceDir -Recurse -File | Where-Object { $_.Name -match 'scash' } | ForEach-Object {
    $newName = $_.Name -replace 'scash', 'rcpu'
    Rename-Item -Path $_.FullName -NewName $newName
    Write-Host "Renamed file: $($_.Name) -> $newName"
}

Write-Host ""
Write-Host "Batch replacement complete!"
Write-Host "Please review changes with: git diff"
Write-Host "Then commit with: git add -A && git commit -m 'Replace SCASH with RCPU' && git push"
