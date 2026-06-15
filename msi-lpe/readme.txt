## Build MSI
wix build -o payload.msi payload.wxs


## Install MSI
msiexec /i payload.msi

## Trigger Repair custom action
msiexec /fa payload.msi
