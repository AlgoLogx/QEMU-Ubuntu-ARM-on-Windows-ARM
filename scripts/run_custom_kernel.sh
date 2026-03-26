./qemu-system-aarch64.exe   -machine virt   -cpu cortex-a72   -m 4096   -kernel Image   -append "root=/dev/vda console=ttyAMA0"   -drive file=ubuntu.qcow2,if=virtio   -nographic
