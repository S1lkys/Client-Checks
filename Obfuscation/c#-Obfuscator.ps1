function get_hash($name, $salt){
    $hasher = [System.Security.Cryptography.HashAlgorithm]::Create('SHA256')
    $hash = $hasher.ComputeHash([System.Text.Encoding]::UTF8.GetBytes($name+ $salt))

    $hashString = [System.BitConverter]::ToString($hash)
    $hashString = $hashString.Replace('-', '')
    return $hashString
}

Function Get-Salt
{
    param([int]$PasswordLength = 10)
 
    $CharacterSet = @{
            Lowercase   = (97..122) | Get-Random -Count 10 | % {[char]$_}
            Uppercase   = (65..90)  | Get-Random -Count 10 | % {[char]$_}
            Numeric     = (48..57)  | Get-Random -Count 10 | % {[char]$_}
            SpecialChar = (33..47)+(58..64)+(91..96)+(123..126) | Get-Random -Count 10 | % {[char]$_}
    }
 
    #Frame Random Password from given character set
    $StringSet = $CharacterSet.Uppercase + $CharacterSet.Lowercase + $CharacterSet.Numeric + $CharacterSet.SpecialChar
 
    -join(Get-Random -Count $PasswordLength -InputObject $StringSet)
}

# Perform replacements
$lines = Get-Content $csFilePath
$len = $lines.count

# Define the path to your C# file
$csFilePath = "C:\Users\mbzra\source\repos\Amsi-Hardware-BreakPoints\bypass.txt"
$salt = Get-Salt -PasswordLength 15




for($i=0;$i-lt$len;$i++){
    $varname = "template_var_name_$i"
    $hashed = get_hash $varname $salt
    $pattern = "\btemplate_var_name_$i\b"
    $hashed = "v"+$hashed
    $lines = $lines -replace $pattern, $hashed;
    sleep 0.5
}

$fileContent = $lines;
$fileContent | Set-Content "C:\Users\mbzra\source\repos\Amsi-Hardware-BreakPoints\bypass.ps1"
