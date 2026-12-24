# Xiaomi Redmi 5A (`xiaomi-riva`)

Snapdragon 425 (MSM8917), 2 or 3 GB RAM, Adreno 308, 720x1280 panel, 64-bit.
It uses the generic postmarketOS port `qcom-msm89x7`, started by
[lk2nd](https://github.com/msm8916-mainline/lk2nd) from the boot partition.
Cheip OS lives on `userdata`. Based on the Redmi 4A port
([`xiaomi-rolex`](../xiaomi-rolex)) by Ydnerr.

Status: runs on one Redmi 5A (2 GB, ebbgdjn panel).

| Part | State |
|---|---|
| Screen, touch, GPU | Works |
| Wi-Fi | Works with `kernel/0001`; without it no page loads |
| Speaker | Works |
| Capacitive keys, flashlight | Work |
| Charging, battery level | Works |
| Sleep (`cheip-sleep`) | Runs and wakes; how much battery it saves is not measured |
| Headphones, microphone, Bluetooth, modem (calls, SMS, data) | Not tested |
| Camera | Missing: no kernel driver for its sensors |
| FM radio | Missing: no driver |

## Differences from the Redmi 4A

- Charger, fuel gauge and speaker amplifier are in the kernel's device tree
  for this phone, so no device tree is changed here.
- Both touch controllers are off in the device tree; lk2nd turns on the one
  that goes with the panel.
- `riva-touchkeys` turns touches below the screen into Recents, Home and
  Back. It also tells the shell about touches: after a sleep the shell no
  longer noticed them and turned the screen off in use.
- `riva-torch-dtb` adds the flashlight (SGM3140) to the device tree, again
  after every kernel update (package trigger).
- The sound card takes one player at a time. A web page with two players
  (nhac.vn) was silent: the idle one held the card. The build adds
  `WEBKIT_GST_ENABLE_AUDIO_MIXER=1` to `shell.env`, so the players of a page
  share it. Two apps still cannot play at once.

The screen settings (`shell.env`) are the Redmi 4A's: the build copies the
file from `xiaomi-rolex/pkg`.

## Kernel

`kernel/0001` changes two wcn36xx settings, the fix found on the Redmi 4A for
lost Wi-Fi packets (nura/pmaports#5127). `kernel/0002` makes the sound driver
start from the top of the buffer when a stream is prepared again.
`build/prepare-aports.sh` adds both.

## Known problem

Seen once: after a power off with the USB cable in, the phone came up again
and stayed in the initramfs. Unplugging it and holding Power for 10 to 15
seconds helped. The cause is not known.

## Install

Everything on the phone is erased. Write only to `boot` and `userdata`.

1. With the bootloader unlocked, start fastboot (Volume Down + Power).
2. `fastboot flash boot lk2nd.img`, `fastboot reboot`, then hold Volume Down
   for the lk2nd menu.
3. `fastboot flash userdata xiaomi-riva.img`, `fastboot reboot`.

lk2nd writes `boot` 512 KiB into the partition: flash `boot` only from
Xiaomi's own fastboot. Back to MIUI: flash a stock fastboot ROM.
