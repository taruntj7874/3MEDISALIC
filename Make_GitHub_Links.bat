@echo off
title GitHub Image Link Generator
echo Links ban rahi hain... please wait...
echo.
powershell -NoProfile -ExecutionPolicy Bypass -Command "$u='taruntj7874'; $r=Split-Path -Leaf (Get-Location); $q=[char]34; $fs=Get-ChildItem -File | Where-Object { $_.Extension -match '^\.(jpg|jpeg|png|webp)$' } | Sort-Object Name; $out=@('No,Filename,Image Link'); $i=1; foreach($f in $fs){ $e=[uri]::EscapeDataString($f.Name); $url='https://raw.githubusercontent.com/'+$u+'/'+$r+'/main/'+$e; $out+=($i.ToString()+','+$q+$f.Name+$q+','+$q+$url+$q); $i++ }; $p=Join-Path (Get-Location) 'image_links.csv'; $out | Set-Content -Path $p -Encoding UTF8; Write-Host ('DONE! Total '+($i-1)+' links image_links.csv me save ho gayi.') -ForegroundColor Green; if (($i-1) -gt 0) { Invoke-Item $p }"
echo.
pause
