# Define the path to your C# file
$csFilePath = "C:\Users\mbzra\source\repos\Amsi-Hardware-BreakPoints\bypass.txt"
$salt = "password";



# Perform replacements
$lines = Get-Content $csFilePath
$len = $lines.count

function get_hash($name, $salt){
    $hasher = [System.Security.Cryptography.HashAlgorithm]::Create('SHA256')
    $hash = $hasher.ComputeHash([System.Text.Encoding]::UTF8.GetBytes($name+ $salt))

    $hashString = [System.BitConverter]::ToString($hash)
    $hashString = $hashString.Replace('-', '')
    return $hashString
}

for($i=0;$i-lt$len;$i++){
    $varname = "template_var_name_$i"
    $hashed = get_hash $varname $salt
    $pattern = "\btemplate_var_name_$i\b"
    $hashed = "v"+$hashed
    $lines = $lines -replace $pattern, $hashed;
    sleep 0.5
}

$fileContent = $lines;
$fileContent | Set-Content "C:\Users\mbzra\source\repos\Amsi-Hardware-BreakPoints\bypass_new.txt"
