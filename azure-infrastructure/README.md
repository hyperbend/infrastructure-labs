# Azure Infrastructure Lab

## Project Overview

In this lab, I created an Azure virtual network with separate management and server subnets. I deployed an Ubuntu VM, connected to it over SSH, and verified that Nginx responded on the VM's private IP address.

I also wrote a Bash script to audit the lab resources using the Azure CLI.

## Running the audit

The [audit script](./bendlab-audit.sh) uses read-only Azure CLI commands to report on the lab's resources.

The original lab resources were deleted after testing. To run the audit in your own environment, update the resource group, VM, virtual network, network security group, and storage account names in the script to match your deployment.

Use Bash with the Azure CLI installed. Sign in to the subscription containing your resources with an account that has read access to them. From the repository root, run:

```bash
bash azure-infrastructure/bendlab-audit.sh
```