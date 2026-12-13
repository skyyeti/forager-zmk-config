# forager-zmk-config

ZMK firmware for Mark's Forager (34-key wireless split, Seeed XIAO nRF52840, Choc v1).
GitHub Actions builds the firmware on every push.

## Layers

| # | Name | Reached by |
|---|---|---|
| 0 | Base | default |
| 1 | Fn+Num | hold left inner thumb (Enter) |
| 2 | Sym+Nav | hold right outer thumb (Space) |

The hold keys (home-row mods, G/Esc, Q/Ctrl+F4, P/Ctrl+Shift+P, H/Caps Lock, ;/Alt+Space)
use `lhm`/`rhm`:

- 280 ms hold time.
- A hold only triggers when you press a key on the other hand.
- Never a hold while typing quickly (150 ms prior-idle).

Bluetooth:

- **Space + P:** next profile
- **Space + Shift + P:** previous profile
- **Enter + P:** previous profile
- **Space + /:** clear the current profile's pairing

## Build

Push to `main`, or run the workflow manually from the Actions tab. When the run finishes,
download the `firmware` artifact. It contains:

- `forager_left rgbled_adapter-seeeduino_xiao_ble-zmk.uf2`: left half (main half, has ZMK Studio)
- `forager_right rgbled_adapter-seeeduino_xiao_ble-zmk.uf2`: right half
- `settings_reset-seeeduino_xiao_ble-zmk.uf2`: wipes pairings and saved settings

## Flash

For each half:

1. Plug the half into the PC with a USB-C cable.
2. Double-press its reset button. A drive named `XIAO-SENSE` (or similar) appears.
3. Copy that half's `.uf2` onto the drive. It reboots by itself when the copy finishes.

## Important: ZMK Studio changes override this keymap

Keymap edits made in ZMK Studio are saved on the keyboard and take priority over the keymap
in this repo. After flashing, do one of these so this keymap takes effect:

- **Easier:** connect at zmk.studio and choose **Restore Stock Settings**. This keeps your
  Bluetooth pairings.
- **Full reset:** flash `settings_reset` to **both** halves, then the normal firmware to
  each half again. Then re-pair with each computer and phone. The halves reconnect to each
  other by themselves; if they don't, press reset on both at the same time.
