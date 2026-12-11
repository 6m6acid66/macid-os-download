# MACID_OS - Alpine Live OS

This repository builds the bootable `x86_64` ISO using Alpine's mkimage tools.

## Download the ISO

1. Open the **Actions** tab.
2. Select **Build MACID_OS ISO** and click **Run workflow**.
3. When the run completes, open it and download the `MACID_OS-x86_64-ISO` artifact.
4. Unzip the downloaded artifact to get `macid_os-x86_64.iso`.

Artifacts are retained for 30 days.

## Build locally

Requires Docker:

    ./build.sh

The ISO is written to `out/macid_os-x86_64.iso`.

Run it in QEMU:

    ./run-vm.sh
    UEFI=1 ./run-vm.sh
