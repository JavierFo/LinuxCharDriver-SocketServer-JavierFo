# Linux Char Driver + Socket Server (Buildroot, ARM64 on QEMU)

This repository contains assignment starter code for buildroot based assignments for the course Advanced Embedded Software Design, ECEN 5713.
It also contains instructions related to modifying the buildroot project to use with supported hardware platforms.  See [this wiki page](https://github.com/cu-ecen-5013/buildroot-assignments-base/wiki/Supported-Hardware) for details.

### A. Overview:
A custom Linux character driver (aesdchar) and a multithreaded TCP server (aesdsocket), cross-compiled with Buildroot into one bootable ARM64 image that runs on QEMU. Clients send newline-terminated lines to port 9000; the server stores each line in the driver's 10-entry circular buffer and sends the stored data back.

### B. Motivation: 
Embedded Linux work spans kernel code, user-space services, and the build system that ships them. The goal was to own all three layers end to end: write a driver, drive it from a concurrent network service, and package both reproducibly in an image that boots and starts itself.

## 1. Hardware Block Diagram
<img width="1536" height="1024" alt="aesd_architecture" src="https://github.com/user-attachments/assets/1921c858-90ee-4882-9186-d6e55661fb90" />

### Architecture Design Flow: 
At boot, S98 init scripts load the modules and create /dev/aesdchar, then S99 starts the server. For each client a worker thread collects bytes until a newline, writes the line to the driver (or turns AESDCHAR_IOCSEEKTO:X,Y into an ioctl seek), then reads the data back and sends it. A mutex on each side keeps concurrent clients from colliding.

## 2. Target Build System
Buildroot with a BR2_EXTERNAL tree (base_external) holding aesd_qemu_defconfig and three package recipes. It builds the aarch64 cross-toolchain, Linux 6.1.44, the packages and a 128 MB ext4 root filesystem, with every package pinned to an exact git commit for reproducible builds.

## 3. Hardware Platform
QEMU's ARM64 virt machine: one Cortex-A53 core, a virtio disk holding rootfs.ext4, a virtio network card (eth0, DHCP) and a serial console. QEMU forwards host port 9000 to the server and host port 10022 to SSH, so the whole system runs on one PC.

## 4. Open Source Projects Used
Linux kernel 6.1.44, Buildroot, QEMU, GCC (aarch64 cross-compiler), the C library's POSIX threads and sockets, BusyBox (init and start-stop-daemon), Dropbear/OpenSSH, and the LDD3 example modules (scull, faulty, hello) as a second kernel-module package.

## 5. Source Code Organization
The app repo holds aesd-char-driver/ (driver main.c, circular buffer, aesd_ioctl.h, load/unload scripts) and server/ (aesdsocket.c plus its start-stop init script). The Buildroot repo holds base_external/ (external.desc, Config.in, external.mk, configs/, package/{aesd-assignments, aesd-char-driver, ldd}/, rootfs_overlay/ with the S98 scripts) and runqemu.sh; the LDD modules come from a separate repo.

## 6. Quick Start (Deployment)
make -C buildroot BR2_EXTERNAL=../base_external aesd_qemu_defconfig && make -C buildroot (the first build takes a while), then ./runqemu.sh. From the host, echo "hello" | nc localhost 9000 returns the stored data, and ssh -p 10022 root@localhost logs in (password root).
