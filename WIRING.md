# Wiring the De-socko MacroPad — step by step

Wire one part at a time and test it before you start the next. If something doesn't work, you
then know exactly which few wires to check.

**Pick your board's diagram:**

| Board | Diagram | Firmware file |
|---|---|---|
| ESP32 classic: WROOM-32E DevKit, 30 or 38 pins | [wiring-classic.png](wiring/wiring-classic.png) | `-classic` |
| ESP32-S3 DevKitC-1, N8R8 or N16R8 | [wiring-s3.png](wiring/wiring-s3.png) | `-s3` |

Pin positions differ between DevKit makers. **Always go by the GPIO number printed next to the
pin**, never by position. "GPIO 25" may be printed as `25`, `G25`, `IO25` or `D25`.

## Before you start

- **Parts:**
  - the board;
  - 12 (or 6) key switches;
  - one **1N4148 diode per switch**;
  - a rotary knob: EC11, a KY-040 module, or a mouse scroll wheel;
  - an I2C OLED: 0.96", 1.3" or 1.5", detected automatically;
  - optionally a KY-023 joystick;
  - 4 × WS2812B LEDs with a 330 Ω resistor and a 100–470 µF capacitor;
  - jumper wire.
- **Tools:**
  - a soldering iron, or a breadboard for testing;
  - a USB cable;
  - a computer or Android phone to open the serial monitor. The setup page's tools work, or use
    PlatformIO, Arduino IDE or the "Serial USB Terminal" app at **115200 baud**.
- **Rules:**
  - Everything runs on **3.3 V**. Never feed 5 V to the OLED, knob, joystick or a GPIO.
  - Join all GND pins together.
  - Unplug USB while you solder.
- **Flash first.** Flash the firmware before wiring anything, following [SETUP.md](SETUP.md). The
  serial monitor then shows what each part is doing while you test it.

The serial monitor has test commands. Type them and press Enter:

| Type | Does |
|---|---|
| `d` / `u` | turn the knob right / left |
| `c` / `h` | click / hold the knob |
| `1`…`9`, `0`, `a`, `b` | press key 1…12 |
| `j` / `J` | show the joystick readings / re-measure its centre |
| `?` | list the commands |

## Step 1 — Screen (4 wires)

| OLED pin | Classic | S3 |
|---|---|---|
| VCC | 3V3 | 3V3 |
| GND | GND | GND |
| SDA | GPIO 21 | GPIO 8 |
| SCL | GPIO 22 | GPIO 9 |

**Test:** power on.

- **Expected:** the DSGV start-up animation plays for about 5 s, then the key grid appears.
- **Serial:** shows `[UI] display: SH1107 128x128` (or your model).
- **If you see `no display found`:**
  - check that SDA and SCL aren't swapped, and VCC/GND;
  - a 2.42" SSD1309 sold for SPI needs its resistors moved to I2C first.
- **If the picture is shifted or only fills a corner:** on the setup page, go to Hardware →
  Display and pick your exact model.

## Step 2 — Knob (5 wires)

| Knob pin | Classic | S3 |
|---|---|---|
| A (or CLK) | GPIO 18 | GPIO 12 |
| B (or DT) | GPIO 19 | GPIO 13 |
| C, the middle pin of the 3 | GND | GND |
| Switch pin 1 (or SW) | GPIO 23 | GPIO 14 |
| Switch pin 2 | GND | GND |
| + (KY-040 module only) | 3V3 | 3V3 |

**Test:**

1. **Turn the knob.** Serial shows `[KNOB]` lines, and the screen shows *Volume +/-*.
2. **Click it.** The knob menu opens.
3. **Hold it for 1 s.** The keys step to the next page.

**If one click moves two places, or it takes two clicks to move once:** on the setup page, go to
Knob → Encoder steps per click (pick 2 or 1 for mouse wheels).

**If it turns the wrong way:** tick **Reverse**, or swap A and B.

## Step 3 — Keys (7 wires plus a diode per key)

The keys form a grid. Each key connects **one column to one row through a diode**:

```
column wire ──[ switch ]──|>|── row wire        (|>| = diode, black band on the ROW side)
```

| Grid wire | Classic | S3 |
|---|---|---|
| Row 1 (keys 1-4) | GPIO 25 | GPIO 4 |
| Row 2 (keys 5-8) | GPIO 26 | GPIO 5 |
| Row 3 (keys 9-12) | GPIO 27 | GPIO 6 |
| Column 1 (keys 1, 5, 9) | GPIO 32 | GPIO 7 |
| Column 2 (keys 2, 6, 10) | GPIO 33 | GPIO 15 |
| Column 3 (keys 3, 7, 11) | GPIO 13 | GPIO 16 |
| Column 4 (keys 4, 8, 12) | GPIO 14 | GPIO 17 |

1. **Wire the switches.** Solder one leg of every switch in a column to that column's wire.
2. **Add the diodes.** Solder a diode to the other leg of each switch, with the **black band
   facing away from the switch**.
3. **Join the rows.** Join the band ends of all the diodes in a row to that row's wire.

**Test:** press each key.

- **Expected:** serial shows `[ACT] Lock PC`, `[ACT] Task Manager`… (WORK page names), and the key
  lights on the screen.
- **A key does nothing:** check its diode direction and solder joints.
- **Two keys fire together:** a diode is missing or reversed.

**6 keys instead of 12:** wire rows 1–2 and columns 1–3 only, then pick **6 keys** in Hardware.

## Step 4 — Joystick (optional, 5 wires)

| Joystick pin | Classic | S3 |
|---|---|---|
| +5V | **3V3** — not 5 V | **3V3** |
| GND | GND | GND |
| VRX | GPIO 39 | GPIO 1 |
| VRY | GPIO 35 | GPIO 2 |
| SW | GPIO 23, shared with the knob button | GPIO 14 |

**Test:**

1. **Turn it on.** On the setup page, go to Hardware → Joystick → tick *Joystick fitted*, then
   save.
2. **Keep still.** Don't touch the stick while the MacroPad starts, because it measures the centre.
3. **Check the readings.** Type `j`: it should show values around the centre. Move the stick: the
   mouse pointer moves.

## Step 5 — LEDs (3 wires)

| LED strip | Classic | S3 |
|---|---|---|
| DIN of the first LED | 330 Ω resistor → GPIO 17 | 330 Ω → GPIO 21 |
| V+ (5V pin) | 3V3 | 3V3 |
| GND | GND | GND |

- **Chain the LEDs.** Connect DOUT of each LED to DIN of the next.
- **Add the capacitor.** Put the capacitor across V+ and GND near the first LED, with its long leg
  (+) to V+.

**Test:** power on. The LEDs follow the start-up animation, then:

| LED | Shows |
|---|---|
| 1 | Bluetooth: blue blinking means waiting to pair; green means paired |
| 2 | colour of the current key page |
| 3 | Wi-Fi |
| 4 | AI |

**Status LED:**

- **Classic:** GPIO 2 is the LED on the board.
- **S3:** optional. Wire GPIO 47 → 330 Ω → LED → GND.

## Pins you must not use

| Board | Pins to leave free | Why |
|---|---|---|
| Classic | 6–11 | flash memory |
| Classic | 0, 2, 5, 12, 15 | boot-mode pins (2 is the status LED) |
| Classic | 34–39 | input-only, no pull-ups (fine for the joystick) |
| S3 | 0, 3, 45, 46 | boot-mode pins |
| S3 | 19, 20 | USB port |
| S3 | 26–37 | flash and PSRAM |
| S3 | 43, 44 | serial chip |
| S3 | 48 | on-board RGB LED |
| S3 | 10, 11, 18, 38 | kept for the voice key |
