$templatePath = ".\bypass_obfuscation_template.txt"

Function Get-Randomtext
{
    param([int]$PasswordLength = 10)
 
    $CharacterSet = @{
            Lowercase   = (97..122) | Get-Random -Count 10 | % {[char]$_}
            Uppercase   = (65..90)  | Get-Random -Count 10 | % {[char]$_}
            Numeric     = (48..57)  | Get-Random -Count 10 | % {[char]$_}
    }
 
    $StringSet = $CharacterSet.Uppercase + $CharacterSet.Lowercase + $CharacterSet.Numeric
    -join(Get-Random -Count $PasswordLength -InputObject $StringSet)
}


Function Get-RandomChar
{
    param([int]$CharLength = 1)
 
    $CharacterSet = @{
            Lowercase   = (97..122) | Get-Random -Count 10 | % {[char]$_}
            Uppercase   = (65..90)  | Get-Random -Count 10 | % {[char]$_}
    }
 
    $StringSet = $CharacterSet.Uppercase + $CharacterSet.Lowercase
    -join(Get-Random -Count $CharLength -InputObject $StringSet)
}

# Perform replacements
$lines = Get-Content $templatePath
$len = $lines.count


for($i=0;$i-lt$len;$i++){
    $varname = "template_var_name_$i"
    $newvarname = Get-Randomtext -PasswordLength (Get-Random -Minimum 3 -Maximum 20)
    $randomChar = Get-RandomChar
    $pattern = "\btemplate_var_name_$i\b"
    $newvarname = $randomChar+$newvarname
    $lines = $lines -replace $pattern, $newvarname;
    sleep 0.5
}

$fileContent = $lines;
$fileContent | Set-Content "C:\Users\mbzra\source\repos\Amsi-Hardware-BreakPoints\bypass.ps1"
