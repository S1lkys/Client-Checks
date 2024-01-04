$content = Get-Content -raw <voller pfad zum zu obfuskierenden PowerShellscript>
$filename = "obfuscated.ps1"

$enc = [system.Text.Encoding]::ASCII
$base64 = [Convert]::ToBase64String($enc.GetBytes($content) )
$base64 = $b64 = "`"$base64`""
$base64rev = $b64.ToCharArray() ; [array]::Reverse($base64rev) ; $best64 = -join $base64rev 
$content =  '$banana = '+ "$best64 ;"
$content = $content +'$apple = $banana.ToCharArray() ; [array]::Reverse($apple) ; $banana -join $apple 2>&1> $null ;'
$RandomCode = '$Strawberry = [System.Text.Encoding]::UTF8.GetString([System.Convert]::FromBase64String("$apple")) ;'
$RandomCode = ($RandomCode -split "" | %{if(@(0..1) | Get-Random){$_.toUpper()}else{$_.toLower()}}) -join "" 
$RandomIEX = (("iN"+"voK"+"e"+"-"+"eXP"+"re"+"sSi"+"oN" -split "(.{$(Get-Random(1..3))})" -ne "" | % { '"' + $_ + '"' + "+" }) -join "").toString().trimend("+")
$RandomCode = '$grape = ' + $RandomIEX + ' ; New-Alias -name peach -Value $grape -Force ;'  + $RandomCode +' peach $Strawberry ;'
$RandomCode = ($RandomCode -split "" | %{if(@(0..1) | Get-Random){$_.toUpper()}else{$_.toLower()}}) -join "" ; 
$content = $content + $RandomCode
Write-Host "[OK]" -ForegroundColor Green ;

$content | out-file $filename