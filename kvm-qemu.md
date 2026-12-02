# Install QEMU / KVM / Libvirt
```bash
sudo pacman -Syu --needed \
  qemu-full \
  libvirt \
  virt-install \
  virt-manager \
  virt-viewer \
  dnsmasq \
  libosinfo \
  edk2-ovmf \
  swtpm \
  dmidecode \
  iproute2
```

# Add user to group
```bash
sudo usermod -aG libvirt,kvm $USER
```

# Enable Service
```bash
sudo systemctl enable --now libvirtd
```

# Check group
```bash
groups
virsh -c qemu:///system list --all
```
# prepare Storage
### OS path
```bash
sudo mkdir -p /path/to/dir-1
```

### Virtual Machine path
```bash
sudo chown -R $USER:$USER /path/to/dir-2
```

## Create Microsoft Windows Virtual Machine
```bash
sudo virt-install \
  --name=win11 \
  --vcpus=4,maxvcpus=6 \
  --cpu host-model \
  --memory=4096,maxmemory=8192 \
  --disk path=/media/tarasato/SN770_1TB/VirtualMachine/win11.img,size=50,bus=virtio,format=raw,cache=none,io=native \
  --os-variant=win11 \
  --cdrom /media/tarasato/SN770_1TB/VirtualMachine/OS/Win11_25H2_English_x64.iso \
  --disk path=/media/tarasato/SN770_1TB/VirtualMachine/OS/virtio-win.iso,device=cdrom \
  --network network=default,model=virtio \ # --network bridge=br0,model=virtio
  --boot uefi,cdrom,menu=off \
  --tpm model=tpm-tis,backend.version=2.0 \
  --graphics spice \
  --input tablet,bus=usb \
  --virt-type kvm \
  --clock offset=localtime \
  --clock timer.name=rtc \
  --clock timer.name=pit \
  --clock timer.name=hpet,timer.present=no \
  --clock timer.name=hypervclock,timer.present=yes
```
# Start win11
```bash
sudo virsh start win11
```

# Create Ubuntu Server Virtual Machine
```bash
sudo virt-install \
  --name=my-server-pro \
  --vcpus=2,maxvcpus=4 \
  --cpu host-passthrough \
  --memory=2048,maxmemory=4096 \
  --disk path=/var/lib/libvirt/images/my-server.qcow2,size=40,bus=virtio,format=qcow2,cache=none,io=native \
  --os-variant=ubuntu22.04 \
  --cdrom /var/lib/libvirt/boot/ubuntu-22.04-live-server-amd64.iso \
  --network network=default,model=virtio \ # --network bridge=br0,model=virtio
  --boot hd,cdrom,menu=on \
  --tpm model=tpm-tis,backend.version=2.0 \
  --graphics none \
  --input tablet \
  --autostart \
  --virt-type kvm \
  --clock offset=utc
```

# Bridge Network on Arch Linux
### Assume using enp3s0
## Check for interface
```bash
ip link
```
## Create Bridge
```bash
sudo nmcli connection add \
  type bridge \
  ifname br0 \
  con-name br0 \
  ipv4.method auto \
  ipv6.method auto
```
## Add Ethernet to Bridge
```bash
sudo nmcli connection add \
  type ethernet \
  ifname enp3s0 \
  con-name br0-slave \
  master br0
```
## Enable
```bash
sudo nmcli connection up br0
sudo nmcli connection up br0-slave
```
## Check is Bridge working
```bash
ip addr show br0
bridge link
```

# Other Commands
## Increase disk storge
```bash
sudo qemu-img resize /var/lib/libvirt/images/my-vm.qcow2 +10G
```
### Shutdown immediately
```bash
virsh destroy web-server
```
### VM info
```bash
virsh dominfo web-server
```
### disk info
```bash
qemu-img info file.img
```
### search the disks used by the VM
```bash
virsh domblklist win11
```
### Delete VM along with all its disks
```bash
sudo virsh undefine web-server --remove-all-storage
```
### Check CPU Virtualization
```bash
LC_ALL=C lscpu | grep Virtualization

### Check KVM modules
```bash
lsmod | grep kvm
```
### Check Libvirt
```bash
systemctl status libvirtd
```
### Check Default Network
```bash
sudo virsh net-list --all
```
### Check Storage Pool
```bash
sudo virsh pool-list --all
```
### Check QEMU
```bash
qemu-system-x86_64 --version
```
### Check virt-install
```bash
virt-install --version
```
### If the Default Network is not yet active
```bash
sudo virsh net-start default
sudo virsh net-autostart default
```
