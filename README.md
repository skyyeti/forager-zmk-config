# forager-zmk-config

ZMK firmware for a Forager keyboard (34-key wireless split, Seeed XIAO nRF52840, Choc v1).
GitHub Actions builds the firmware on every push.

## Layers

A copy of the ZSA Voyager "Querty (Final)" layout (Oryx layout 4RDoM, revision NoOOxX),
with Bluetooth keys added on the Gaming layer.

How to read the pictures:

- **Centre:** what a tap does.
- **Blue, at the bottom:** what holding the key does.
- **Orange, at the top:** what tap-then-hold does (tap, then press again and keep it
  down). On B and N it locks the layer named.
- **▽:** the same as on the Base layer.
- **Red key:** the key you are holding to reach the layer.

### Base

![Base layer](docs/images/base.svg)

### Fn+Num

Hold Enter.

![Fn+Num layer](docs/images/fn-num.svg)

### Sym+Nav

Hold Space, or tap-then-hold N to lock it. On the two inner thumbs, a double-tap
returns to Base and a single press does nothing.

![Sym+Nav layer](docs/images/sym-nav.svg)

### Gaming+BT

Tap-then-hold B to lock it. Double-tap either inner thumb to return to Base. Hold the
right outer thumb to switch to the locked Sym+Nav layer.

![Gaming+BT layer](docs/images/gaming-bt.svg)

- **BT 1 to 5:** switch to that paired device.
- **BT prev, BT next:** step through the paired devices.
- **USB/BT:** switch output between the cable and Bluetooth.
- **BT clear:** forget the current device's pairing.

### Tap-then-hold keys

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

### Timing

Timing follows the Voyager: a key is a hold only when it is kept down past 200 ms.

### Status light

The light on the left half, near the USB-C port, shows the layer you are on, in the
Voyager's layer colours:

| Layer | Light |
|---|---|
| Base | off |
| Fn+Num | green |
| Sym+Nav | yellow |
| Gaming+BT | red |

The Bluetooth blinks still show after a BT key, then the light returns to the layer
colour. A locked layer keeps the light on, which uses some extra battery. The colours
are set in `config/forager.conf`.

## Build

Push to `main`, or run the workflow manually from the Actions tab. When the run finishes,
download the `firmware` artifact. It contains:

- `forager_left.uf2`: left half (main half, has ZMK Studio)
- `forager_right.uf2`: right half
- `settings_reset.uf2`: wipes pairings and saved settings

## Flash

For each half:

1. Plug the half into the PC with a USB-C cable.
2. Double-press its reset button: the small lever on the underside of the half, near
   the USB-C port. A drive named `XIAO-SENSE` (or similar) appears.
3. Copy that half's `.uf2` onto the drive. It reboots by itself when the copy finishes.

Each half must get its own file. If the two are swapped, do the full reset below.

A keymap change only needs the left half flashed.

## Important: ZMK Studio changes override this keymap

Keymap edits made in ZMK Studio are saved on the keyboard and take priority over the keymap
in this repo. After flashing, do one of these so this keymap takes effect:

- **Easier:** connect at zmk.studio and choose **Restore Stock Settings**. This keeps your
  Bluetooth pairings.
- **Full reset:** flash `settings_reset` to **both** halves, then the normal firmware to
  each half again. Then re-pair with each computer and phone. The halves reconnect to each
  other by themselves; if they don't, press reset on both at the same time.

## Pairing a device

1. On the device, remove any old "Forager" entry from its Bluetooth list.
2. Lock the Gaming+BT layer (tap-then-hold B) and press the BT key for the slot you want.
3. If the slot was used before, press BT clear.
4. Pair "Forager" from the device.
5. Double-tap an inner thumb to return to Base.

The light on the left half blinks after a BT key: yellow for an empty slot waiting to
pair, blue for connected, red for a paired device that is not connected.

## Changing the layout

Edit the layout in Oryx, download its source zip, and port the change into
`config/forager.keymap`. The Bluetooth keys are not in Oryx, so keep them when porting.
Then run `tools/draw-layers.sh` to redraw the pictures above.
