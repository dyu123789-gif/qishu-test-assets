$d="$env:USERPROFILE\Desktop"
$ProgressPreference='SilentlyContinue'
$files='prompt.txt','57fccf650d9f3281b60d8d24294b7336.mp4'
$urls='https://cdn.jsdelivr.net/gh/dyu123789-gif/qishu-test-assets@main/','https://raw.githubusercontent.com/dyu123789-gif/qishu-test-assets/main/'
foreach($f in $files){
  $ok=$false
  foreach($b in $urls){
    try { Invoke-WebRequest ($b+$f) -OutFile "$d\$f" -UseBasicParsing -TimeoutSec 120; $ok=$true; break } catch { Write-Host "fail $b" }
  }
  Write-Host "$f ok=$ok"
}
Get-ChildItem "$d\prompt.txt","$d\57fccf650d9f3281b60d8d24294b7336.mp4" | Select-Object Name,Length | Format-Table -AutoSize
(Get-FileHash "$d\57fccf650d9f3281b60d8d24294b7336.mp4" -Algorithm MD5).Hash
Write-Host "DONE"
