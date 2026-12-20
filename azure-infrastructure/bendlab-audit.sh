#!/usr/bin/env bash
set -euo pipefail

RG="RG-BENDLAB-INFRA"

echo "===== BENDLAB INFRASTRUCTURE AUDIT ====="
date -u

echo
echo "===== 1. SUBSCRIPTION ====="
az account show \
  --query "{Name:name,State:state}" -o table

echo
echo "===== 2. AZURE RESOURCES ====="
az resource list -g "$RG" \
  --query "[].{Name:name,Type:type}" -o table

echo
echo "===== 3. LINUX VM ====="
az vm show -d -g "$RG" -n AZ-LNX01 \
  --query "{Name:name,State:powerState,PrivateIP:privateIps,PublicIP:publicIps}" \
  -o table

echo
echo "===== 4. NETWORK & SUBNETS ====="
az network vnet subnet list \
  -g "$RG" --vnet-name VNET-BENDLAB \
  --query "[].{Subnet:name,CIDRs:addressPrefixes,NSG:networkSecurityGroup.id}" \
  -o json

echo
echo "===== 5. SERVER NSG RULES ====="
az network nsg rule list \
  -g "$RG" --nsg-name NSG-BENDLAB-SERVERS \
  --query "[].{Name:name,Priority:priority,Action:access,Ports:destinationPortRanges}" \
  -o json

echo
echo "===== 6. STORAGE ACCOUNT ====="
az storage account show \
  -g "$RG" -n stbendlab01 \
  --query "{Name:name,State:provisioningState,PublicAccess:publicNetworkAccess,DefaultNetworkAction:networkRuleSet.defaultAction,HTTPS:enableHttpsTrafficOnly}" \
  -o table

echo
echo "===== AUDIT COMPLETED ====="
