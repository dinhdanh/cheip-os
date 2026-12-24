# Xiaomi Redmi 5A (`xiaomi-riva`)

Snapdragon 425 (MSM8917), 2 or 3 GB RAM, Adreno 308, 720x1280 panel, 64-bit.
It uses the generic postmarketOS port `qcom-msm89x7`, started by
[lk2nd](https://github.com/msm8916-mainline/lk2nd) from the boot partition.
Cheip OS lives on `userdata`. Based on the Redmi 4A port
([`xiaomi-rolex`](../xiaomi-rolex)) by Ydnerr.

Status: first build. Only lk2nd has been started on the phone so far.

## Differences from the Redmi 4A

- Charger, fuel gauge and speaker amplifier are in the kernel's device tree
  for this phone, so no device tree is changed here.
- Both touch controllers are off in the device tree; lk2nd turns on the one
  that goes with the panel.
- Not here yet: automatic sleep (`cheip-sleep`) and the capacitive keys.
  Both need testing on this phone first.

The screen settings (`shell.env`) are the Redmi 4A's: the build copies the
file from `xiaomi-rolex/pkg`.

## Kernel

`kernel/0001` changes two wcn36xx settings, the fix found on the Redmi 4A for
lost Wi-Fi packets (nura/pmaports#5127). `build/prepare-aports.sh` adds it.

## Install

Everything on the phone is erased. Write only to `boot` and `userdata`.

1. With the bootloader unlocked, start fastboot (Volume Down + Power).
2. `fastboot flash boot lk2nd.img`, `fastboot reboot`, then hold Volume Down
   for the lk2nd menu.
3. `fastboot flash userdata xiaomi-riva.img`, `fastboot reboot`.

lk2nd writes `boot` 512 KiB into the partition: flash `boot` only from
Xiaomi's own fastboot. Back to MIUI: flash a stock fastboot ROM.
