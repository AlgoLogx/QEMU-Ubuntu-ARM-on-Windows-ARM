# 🚀 Running Ubuntu ARM on Windows ARM using QEMU

> ⚠️ All commands in this repo are intended to be executed in **Git Bash on Windows**

---

## 🧠 Overview

This project shows how to:

1. Install and use QEMU on Windows ARM
2. Run a full Ubuntu ARM virtual machine
3. Perform basic kernel development

---

## 🏗️ Architecture

### System Architecture

```
Windows ARM Host (Snapdragon / Surface)
        │
        ▼
QEMU (qemu-system-aarch64)
        │
        ▼
Virtual ARM Machine (virt)
        │
        ├── CPU: cortex-a72
        ├── RAM: 4GB+
        ├── Disk: qcow2
        ├── Network: user (NAT)
        ▼
UEFI Firmware (edk2-aarch64)
        ▼
Ubuntu ARM Guest OS
```

---

## 🧩 Components Explained

### QEMU
Emulates ARM hardware on your Windows ARM system.

### Machine: `virt`
Generic ARM virtual board used for:
- cloud environments
- kernel development
- virtualization

### UEFI Firmware (`edk2`)
Required to boot modern ARM OS.

### Ubuntu ARM
Runs as guest OS inside QEMU.

---

## 🛠️ Prerequisites

1. Install QEMU for Windows
2. Use Git Bash (IMPORTANT)
3. Verify firmware exists:

```
C:\Program Files\qemu\edk2-aarch64-code.fd
```

4. Download Ubuntu ARM ISO:
```
ubuntu-22.04.5-live-server-arm64.iso
```

---

## 💾 Create Disk

```bash
./qemu-img.exe create -f qcow2 ubuntu.qcow2 30G
```

---

## 🚀 Run Installer

```bash
./qemu-system-aarch64.exe \
  -machine virt \
  -cpu cortex-a72 \
  -m 4096 \
  -smp 4 \
  -bios edk2-aarch64-code.fd \
  -drive file=ubuntu.qcow2,if=virtio,format=qcow2 \
  -cdrom "/c/Users/<YOUR_USERNAME>/Downloads/ubuntu-22.04.5-live-server-arm64.iso" \
  -device virtio-scsi-pci \
  -netdev user,id=net0 \
  -device virtio-net-pci,netdev=net0
```

---

## 🔁 Run VM

```bash
./qemu-system-aarch64.exe \
  -machine virt \
  -cpu cortex-a72 \
  -m 4096 \
  -smp 4 \
  -bios edk2-aarch64-code.fd \
  -drive file=ubuntu.qcow2,if=virtio,format=qcow2 \
  -netdev user,id=net0 \
  -device virtio-net-pci,netdev=net0
```

---

## 🧪 Kernel Development (Simple)

Inside VM:

```bash
sudo apt update
sudo apt install build-essential flex bison libssl-dev libelf-dev git
git clone https://github.com/torvalds/linux
cd linux
make defconfig
make -j$(nproc)
```

Kernel output:
```
arch/arm64/boot/Image
```

---

## 🔥 Boot Custom Kernel

```bash
./qemu-system-aarch64.exe \
  -machine virt \
  -cpu cortex-a72 \
  -m 4096 \
  -kernel Image \
  -append "root=/dev/vda console=ttyAMA0" \
  -drive file=ubuntu.qcow2,if=virtio \
  -nographic
```

---

## 🏁 Result

- Full Ubuntu ARM VM
- Kernel development environment
- Works entirely on Windows ARM

---

## 📜 License

MIT
