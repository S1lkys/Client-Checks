### Extract Operating Systems from bloodhound.json
```
cat 20240529094545_computers.json | jq '.data.[].Properties | "\(.name); \(.operatingsystem)"'
```
