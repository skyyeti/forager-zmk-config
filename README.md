# forager-zmk-config

ZMK firmware for Mark's Forager (34-key wireless split, Seeed XIAO nRF52840, Choc v1).
GitHub Actions builds the firmware on every push.

## Layers

A copy of the ZSA Voyager "Querty (Final)" layout (Oryx layout 4RDoM, revision NoOOxX),
with Bluetooth keys added on the Gaming layer.

| # | Name | Reached by |
|---|---|---|
| 0 | Base | default |
| 1 | Fn+Num | hold Enter (left inner thumb) |
| 2 | Sym+Nav | hold Space (right outer thumb), or tap-then-hold N to lock it |
| 3 | Gaming+BT | tap-then-hold B to lock it |

To leave a locked layer, double-tap either inner thumb.

Timing follows the Voyager: a key is a hold only when it is kept down past 200 ms.

**Hold keys** (tap for the letter, hold for the action):

| Key | Hold |
|---|---|
| S, D, F, C | Alt, Ctrl, Right Shift, Win |
| J, K, L, `,` | Right Shift, Right Ctrl, Right Alt, Right Win |
| P | Ctrl+Shift+P |
| `;` | Right Alt+Space |
| Tab, Backspace | Ctrl, Shift |
| F9 (Fn+Num layer) | Shift+F9 |

**Tap-then-hold keys** (tap, then press again and keep it down):

| Key | Tap-then-hold |
|---|---|
| Q | Ctrl+F4 |
| G | Escape |
| H | Caps Lock |
| Z | previous desktop (Ctrl+Win+Left) |
| `/` | next desktop (Ctrl+Win+Right) |
| B | lock the Gaming+BT layer |
| N | lock the Sym+Nav layer |

These keys wait up to 200 ms after a lone tap to see whether a second one follows.
Pressing any other key ends the wait at once.

**Bluetooth** (right hand, Gaming+BT layer):

```
BT 1   BT 2      BT 3      BT 4      BT 5
       BT prev   BT next   USB/BT
                           BT clear  Esc
```

- **BT 1 to 5:** switch to that paired device.
- **USB/BT:** switch output between the cable and Bluetooth.
- **BT clear:** forget the current device's pairing.

In the Gaming+BT layer, hold the right outer thumb to switch to the locked Sym+Nav layer.

## Changing the layout

Edit the layout in Oryx, download its source zip, and port the change into
`config/forager.keymap`. The Bluetooth keys are not in Oryx, so keep them when porting.

## Build

Push to `main`, or run the workflow manually from the Actions tab. When the run finishes,
download the `firmware` artifact. It contains:

- `forager_left.uf2`: left half (main half, has ZMK Studio)
- `forager_right.uf2`: right half
- `settings_reset.uf2`: wipes pairings and saved settings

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
