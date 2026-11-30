# Rebuilds photos/index.json from the files in photos/.
# Run it after adding or renaming photos:   powershell -File build-photo-index.ps1
# "apple.jpg", "apple-2.jpg", "apple-3.jpg" all go under the key "apple" (lowercase, number suffix removed).
$photos = Join-Path $PSScriptRoot "photos"
$groups = @{}
Get-ChildItem $photos -File | Where-Object { $_.Name -ne "index.json" -and $_.Extension -match "^\.(jpe?g|png|webp)$" } | ForEach-Object {
  $key = ($_.BaseName -replace "-\d+$", "").Trim().ToLowerInvariant()
  if (-not $groups.ContainsKey($key)) { $groups[$key] = New-Object System.Collections.Generic.List[object] }
  $n = 1; if ($_.BaseName -match "-(\d+)$") { $n = [int]$Matches[1] }
  $groups[$key].Add([pscustomobject]@{ Name = $_.Name; N = $n })
}
$sb = New-Object System.Text.StringBuilder
[void]$sb.Append("{")
$first = $true
foreach ($k in ($groups.Keys | Sort-Object { $_ } -CaseSensitive)) {
  $names = $groups[$k] | Sort-Object N, Name | ForEach-Object { $_.Name }
  if (-not $first) { [void]$sb.Append(",") }; $first = $false
  $arr = ($names | ForEach-Object { ConvertTo-Json $_ -Compress }) -join ","
  [void]$sb.Append((ConvertTo-Json $k -Compress) + ":[" + $arr + "]")
}
[void]$sb.Append("}")
[System.IO.File]::WriteAllText((Join-Path $photos "index.json"), $sb.ToString(), (New-Object System.Text.UTF8Encoding($false)))
"Indexed $(($groups.Values | ForEach-Object { $_.Count } | Measure-Object -Sum).Sum) photos under $($groups.Count) words."
