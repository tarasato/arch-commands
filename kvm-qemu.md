# Install QEMU / KVM / Libvirt
```bash
sudo pacman -Syu --needed \
  qemu-full \
  libvirt \
  virt-install \
  virt-manager \
  virt-viewer \
  dnsmasq \
  bridge-utils \
  virt-top \
  libosinfo \
  edk2-ovmf \
  swtpm \
  dmidecode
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

# Create Microsoft Windows Virtual Machine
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
  --network network=default,model=virtio \
  --boot uefi,cdrom,menu=off \
  --tpm model=tpm-tis,backend.version=2.0 \
  --graphics spice \
  --input tablet \
  --virt-type kvm \
  --clock offset=localtime \
  --clock timer.name=rtc \
  --clock timer.name=pit \
  --clock timer.name=hpet,timer.present=no \
  --clock timer.name=hypervclock,timer.present=yes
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
  --network network=default,model=virtio \
  --boot hd,cdrom,menu=on \
  --tpm model=tpm-tis,backend.version=2.0 \
  --graphics none \
  --input tablet \
  --autostart \
  --virt-type kvm \
  --clock offset=utc
```
