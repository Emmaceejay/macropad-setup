# De-socko MacroPad

A programmable Bluetooth macro pad with a knob menu, OLED, AI keys and smart-home control, by De-socko Global Ventures — *Smart tech, made simple*.

**Setup page:** https://emmaceejay.github.io/macropad-setup/ · **Firmware files:** [downloads/](downloads/) · **Home Assistant blueprints:** [home-assistant/](home-assistant/)

**Contents:** [Setup guide](#setup-guide) · [Wiring](#wiring--step-by-step)

## Setup guide

**Setup page:** https://emmaceejay.github.io/macropad-setup/

Use Chrome or Edge on Android, Windows, Mac or Linux. On iPhone, use the Bluefy browser.

| Step | What | Time |
|---|---|---|
| 1 | Download the right firmware for your board | 1 min |
| 2 | Flash it once with a cable | 3 min |
| 3 | Wire the parts ([below](#wiring--step-by-step)) | 1–2 h |
| 4 | Pair and set up from the setup page | 5 min |
| 5 | Optional: Wi-Fi, AI, Home Assistant, De-socko gateway | 5 min each |

After the first flash, every update is installed from the setup page — no cable needed.

### 1. Download the firmware

Check which board you have. The chip name is printed on the metal can: **ESP32-WROOM-32E** means
classic, **ESP32-S3-WROOM-1** means S3.

| Board | First install (cable) | Update by cable, keeps your settings |
|---|---|---|
| ESP32 classic | [`MacroPad-v0.9.5-classic-full.bin`](downloads/MacroPad-v0.9.5-classic-full.bin) at **0x0** | [`…-classic-app-only.bin`](downloads/MacroPad-v0.9.5-classic-app-only.bin) at **0x10000** |
| ESP32-S3 | [`MacroPad-v0.9.5-s3-full.bin`](downloads/MacroPad-v0.9.5-s3-full.bin) at **0x0** | [`…-s3-app-only.bin`](downloads/MacroPad-v0.9.5-s3-app-only.bin) at **0x10000** |

The newest files are always in [`downloads/`](downloads/). If you flash the wrong board's file by
mistake, nothing breaks: it won't start. Flash the right one.

### 2. Flash it once

Pick whichever tool suits you.

**From a computer (Chrome or Edge), no install:**

1. Plug the board in by USB. On an S3, use the port marked **COM** or **UART**.
2. Open https://espressif.github.io/esptool-js/ and click **Connect**. Pick the board's port.
3. Under *Flash Address*, enter `0x0` and choose the **full** `.bin` file.
4. Click **Program**, and wait for "Leaving…".
5. Press the board's **EN/RST** button.

   If it can't connect, hold **BOOT**, press and release **EN**, then release **BOOT**, and try
   again.

**From an Android phone:**

1. Install **ESPFlash** (or "ESP32 Flash Tool").
2. Connect the board with a USB-OTG cable.
3. Flash the **full** file at offset `0x0`.

**From Windows (Python or PlatformIO installed):** put [`flash-macropad.bat`](downloads/flash-macropad.bat)
next to the **full** `.bin` and double-click it. It finds the board's chip by itself.

**Check that it worked:**

- If the screen is already wired, it shows the DSGV animation.
- Otherwise, the serial monitor at 115200 baud shows
  `De-socko MacroPad firmware 0.9.5 (esp32 build …)`.

### 3. Wire it

Follow **[Wiring — step by step](#wiring--step-by-step)** below. It goes one part at a time, with a test after each.

### 4. Pair and set up

1. **Pair the device.** On the computer or phone, open **Bluetooth settings** → add a device →
   **De-socko MacroPad**.
   - Up to 3 devices can be paired: a PC, a Mac, a phone, a TV box…
   - Move between them with menu → Device → *Switch Device*. The screen shows H1, H2 or H3.
2. **Connect from the setup page.** Open the setup page and tap **Connect to MacroPad**.
3. **Allow it on the device.** **Hold the knob** to allow the setup page in. Every connection,
   save and update has to be allowed on the MacroPad itself, so nobody can change it over the air
   without you.
4. **Set each device's system.** In **Paired devices**, choose **Windows / macOS / Linux / Android
   / iPhone-iPad** for each one. Shortcuts adapt by themselves:

   | Shortcut | Windows / Linux | Mac / iPad |
   |---|---|---|
   | Copy | Ctrl+C | Cmd+C |
   | Lock | Win+L | Ctrl+Cmd+Q |
   | Run box | Win+R (Linux: Alt+F2) | Spotlight |

   To send a shortcut exactly as written, untick *Adapt to the device's system* on that key.
5. **Set up your pages.** Under **Pages**, tick each page:
   - **On the keys:** its first 12 (or 6) actions become the keys.
   - **In the knob menu:** it shows as a folder.
   - **In the hold cycle:** holding the knob steps the keys through these pages.

   Pin the actions you use most as ★ **favourites**; they sit at the top of the knob menu.
6. **Save.** Tap **Save to MacroPad**, then hold the knob to allow it.

**Using it:**

| Knob | Does |
|---|---|
| Turn | volume (or scroll) |
| Click | open the knob menu: favourites, then menu pages |
| Hold | next page on the keys |
| In a menu | turn to move, click to pick, hold to go back |

With a joystick: up/down moves, right picks, left goes back.

### 5. Optional extras

#### Wi-Fi

Needed for AI, smart home and updates over Wi-Fi. Add up to 3 networks; a phone hotspot works too.

#### AI keys

1. **Choose the provider.** Under *AI provider*, pick OpenAI, Groq, Gemini, Claude… and paste your
   API key.
2. **Use it.** An **AI prompt** action types the reply wherever your cursor is. The *Ask AI* box at
   the top of the setup page does the same for one-off questions.

#### Home Assistant: control your devices

Nothing to copy and no automations to make. The MacroPad signs in to Home Assistant the same way the
Home Assistant phone app does.

1. **Wi-Fi first.** The MacroPad needs Wi-Fi on the same network as Home Assistant. If you use the
   remote `https://` address instead, any Wi-Fi works.
2. **Connect.** In the **Home Assistant** section, the address is usually found automatically. Tap
   **Connect Home Assistant**.
3. **Sign in.** Home Assistant's own sign-in page opens. Sign in with an **administrator** account,
   and the window closes by itself.
4. **Allow it.** Hold the knob when the MacroPad asks. The section shows *Connected to Home*, and
   the screen header shows **HA**.
5. **Add a key.** Pick a key or a menu action, set **What it does** to **Home Assistant device**,
   then choose from your devices (search and grouped by room):
   - **Lights, sockets, fans, covers, locks, TV:** switch on/off (or choose *Turn on* / *Turn off*).
   - **Scenes, scripts, buttons:** they run.
6. **Save.** The name and screen tag fill in by themselves.

**How it behaves:**

- A key with a device that's **on** shows a small dot on the screen. It stays right even when you
  switch the light from the wall or the app.
- **Disconnect** cancels the MacroPad's sign-in inside Home Assistant.
- In Home Assistant, it appears under **Profile → Security → Refresh tokens** as
  *emmaceejay.github.io*.

#### De-socko gateway: your gateway's devices and scenes

The MacroPad joins the gateway the same way a phone does, so the gateway needs no update.

1. **Make a sign-in code.** In the gateway's control panel, go to **Remote access → Sign in a phone
   or laptop**. Choose **Family member**, and which devices the MacroPad may use, then copy the
   code. It works once, for 10 minutes.
2. **Connect.** In the setup page's **De-socko gateway** section, the address is usually found
   automatically. Paste the code and tap **Connect gateway**.
3. **Approve it.** The setup page and the MacroPad's screen show a **check code**, for example
   `56-83`. On the gateway, approve **De-socko MacroPad** with your **Owner PIN**, making sure the
   codes match.
4. **Add a key.** Pick a key, set **What it does** to **Gateway device or scene**, and choose
   (search, grouped by room). Save.

**How it behaves:**

- Device keys switch on/off, and a dot on the screen shows when the device is on.
- Scene keys run the scene.
- The MacroPad appears in the gateway's list of signed-in devices. Signing it out there (or tapping
  **Disconnect** on the setup page) stops it.

#### MQTT: Node-RED and other systems (optional)

This isn't needed for Home Assistant.

1. **Connect.** Under **MQTT**, tick *Connect to my MQTT broker* and enter your broker's address and
   a login. Use a separate broker user for the MacroPad.
2. **Add actions.** Put **MQTT button / switch** actions on keys:
   - **Button:** each press is an event.
   - **Switch:** ON/OFF that a controller keeps in step.
3. **Check.** The screen shows **HM** when it's connected.

| Topic | Payload |
|---|---|
| `dsgv/<id>/status` | `online` / `offline` |
| `dsgv/<id>/info` | `{"name","fw","board","ip"}` (retained) |
| `dsgv/<id>/button/<name>/event` | `{"event_type":"press"}` |
| `dsgv/<id>/switch/<name>/state` | `ON` / `OFF` (retained) |
| `dsgv/<id>/switch/<name>/set` | send `ON` / `OFF` / `TOGGLE` |

`<id>` is shown on the setup page under Device status.

MQTT actions also appear in Home Assistant automatically if its MQTT integration uses the same
broker. Ready-made blueprints are in [`home-assistant/`](https://github.com/Emmaceejay/macropad-setup/tree/main/home-assistant)
if you want to use them there.

### Updating

Setup page → **Firmware update** → **Update over Wi-Fi** (fast) or **over Bluetooth**.

- **The right file is picked automatically.** The page reads your board's chip and installs the
  matching file. The MacroPad also refuses a file built for the other chip.
- **Settings are kept.** Your keys, pages, Wi-Fi and pairing stay.
- **Failed updates roll back.** If a new version fails to start, the MacroPad goes back to the
  previous one by itself.

### Troubleshooting

| Problem | Fix |
|---|---|
| Setup page can't find the MacroPad | Use Chrome or Edge, with Bluetooth on. Close other apps connected to it. Restart the MacroPad. |
| Keys type on the wrong device | Menu → Device → Switch Device, until the screen shows the right H number. |
| Mac shortcuts wrong | In Paired devices, set that device to macOS. |
| "Not on macOS" on the screen | That Windows shortcut has no Mac equivalent; set a Mac shortcut on that key. |
| Phone controls do nothing | Make sure the phone is the active device (H1/H2), and the device is set to Android. |
| `gw` blinking on the screen | Gateway not reachable, or the MacroPad was signed out there. Device status shows why; connect again with a new sign-in code if asked. |
| `ha` blinking on the screen | Home Assistant not reachable or its sign-in was cancelled. Device status shows why; *Connect Home Assistant* again if asked. |
| `hm` blinking on the screen | Not connected to the MQTT broker. Device status shows why: login, address or Wi-Fi. |
| Picture shifted on a 1.5" screen | Hardware → Display → pick the SH1107 option that fits. |

## Wiring — step by step

Wire one part at a time and test it before you start the next. If something doesn't work, you
then know exactly which few wires to check.

**Pick your board's diagram:**

| Board | Diagram | Firmware file |
|---|---|---|
| ESP32 classic: WROOM-32E DevKit, 30 or 38 pins | [full size](wiring/wiring-classic.png) | `-classic` |
| ESP32-S3 DevKitC-1, N8R8 or N16R8 | [full size](wiring/wiring-s3.png) | `-s3` |

Pin positions differ between DevKit makers. **Always go by the GPIO number printed next to the
pin**, never by position. "GPIO 25" may be printed as `25`, `G25`, `IO25` or `D25`.

**ESP32 classic**

![Wiring — ESP32 classic](wiring/wiring-classic.png)

**ESP32-S3**

![Wiring — ESP32-S3](wiring/wiring-s3.png)

### Before you start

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
- **Flash first.** Flash the firmware before wiring anything, following [Setup guide](#setup-guide). The
  serial monitor then shows what each part is doing while you test it.

The serial monitor has test commands. Type them and press Enter:

| Type | Does |
|---|---|
| `d` / `u` | turn the knob right / left |
| `c` / `h` | click / hold the knob |
| `1`…`9`, `0`, `a`, `b` | press key 1…12 |
| `j` / `J` | show the joystick readings / re-measure its centre |
| `?` | list the commands |

### Step 1 — Screen (4 wires)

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

### Step 2 — Knob (5 wires)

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

### Step 3 — Keys (7 wires plus a diode per key)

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

### Step 4 — Joystick (optional, 5 wires)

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

### Step 5 — LEDs (3 wires)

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

### Pins you must not use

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
