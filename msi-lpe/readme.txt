## Build MSI
wix build -o payload.msi payload.wxs


## Install MSI (Needs Admin)
msiexec /i payload.msi

## Trigger Repair custom action
msiexec /fa payload.msi
