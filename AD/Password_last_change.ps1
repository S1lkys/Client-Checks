#import Powerview first

$daysInactive = [datetime]::TOday.AddDays(-90);
Get-DomainUser -UACFilter NOT_ACCOUNTDISABLE |  where {( $_.pwdlastset -ge $daysInactive )} | Select samaccountname, pwdlastset |  Export-Csv .\pw_last_changed_within_90_days.csv
Get-DomainUser -UACFilter NOT_ACCOUNTDISABLE |  where {( $_.pwdlastset -le $daysInactive )} | Select samaccountname, pwdlastset |  Export-Csv .\pw_last_changed_over_90_days.csv

$daysInactive = [datetime]::TOday.AddDays(-365);
Get-DomainUser -UACFilter NOT_ACCOUNTDISABLE |  where {( $_.pwdlastset -le $daysInactive )} | Select samaccountname, pwdlastset |  Export-Csv .\pw_last_changed_over_1_year.csv

$daysInactive = [datetime]::TOday.AddDays(-1095)
Get-DomainUser -UACFilter NOT_ACCOUNTDISABLE |  where {( $_.pwdlastset -le $daysInactive )} | Select samaccountname, pwdlastset |  Export-Csv .\pw_last_changed_over_3_years.csv

$daysInactive = [datetime]::TOday.AddDays(-1825);
Get-DomainUser -UACFilter NOT_ACCOUNTDISABLE |  where {( $_.pwdlastset -le $daysInactive )} | Select samaccountname, pwdlastset |  Export-Csv .\pw_last_changed_over_5_years.csv
