#!/bin/bash
set -e
domain=$1
domid=$(xl domid $domain)

# Configure TAP interface
if [ ! ip link show tap0 ]; then
	ip tuntap add dev tap0 mode tap
	ip addr add 192.168.100.1/24 dev tap0
	ip link set tap0 up
fi

# Display interface configuration
ip link show tap0
ip addr show tap0

# setup file-backed block disk
if [ ! -f /root/disk.img ]; then
	dd if=/dev/zero of=/root/disk.img bs=1M count=4
	mkfs.ext4 /root/disk.img
	ls -lh /root/disk.img
fi

# Start crosvm
cd /cvmdemo
./crosvm run --hypervisor "xen[guest_config=[domid=${domid},devices=[[name=virtio-mmio-0,device_type=Rng,region=[base=0xa004000,size=0x200],irq=80],[name=virtio-mmio-1,device_type=Net,region=[base=0xa004200,size=0x200],irq=81],[name=virtio-mmio-2,device_type=Block,region=[base=0xa004400,size=0x200],irq=82]]]]" 2>/dev/null &
