#!/bin/bash
set -e

# The patch file name/number changes between pve-kernel branches, find it dynamically.
patch_file=$(ls patches/kernel/*pci-Enable-overrides-for-missing-ACS* 2>/dev/null | head -n 1)
if [ -z "$patch_file" ]; then
    echo "ERROR: ACS override patch not found in patches/kernel/" >&2
    exit 1
fi

sed -i "s/106 @@/105 @@/g" "$patch_file"
sed -i "/pci_find_ext_capability(dev, PCI_EXT_CAP_ID_ACS))/d" "$patch_file"
sed -i "s/(dev) ||/(dev))/g" "$patch_file"
