# De-socko MacroPad — setup guide

**Setup page:** https://emmaceejay.github.io/macropad-setup/

Use Chrome or Edge on Android, Windows, Mac or Linux. On iPhone, use the Bluefy browser.

| Step | What | Time |
|---|---|---|
| 1 | Download the right firmware for your board | 1 min |
| 2 | Flash it once with a cable | 3 min |
| 3 | Wire the parts ([WIRING.md](WIRING.md)) | 1–2 h |
| 4 | Pair and set up from the setup page | 5 min |
| 5 | Optional: Wi-Fi, AI, Home Assistant, De-socko gateway | 5 min each |

After the first flash, every update is installed from the setup page — no cable needed.

## 1. Download the firmware

Check which board you have. The chip name is printed on the metal can: **ESP32-WROOM-32E** means
classic, **ESP32-S3-WROOM-1** means S3.

| Board | First install (cable) | Update by cable, keeps your settings |
|---|---|---|
| ESP32 classic | [`MacroPad-v0.9.5-classic-full.bin`](downloads/MacroPad-v0.9.5-classic-full.bin) at **0x0** | [`…-classic-app-only.bin`](downloads/MacroPad-v0.9.5-classic-app-only.bin) at **0x10000** |
| ESP32-S3 | [`MacroPad-v0.9.5-s3-full.bin`](downloads/MacroPad-v0.9.5-s3-full.bin) at **0x0** | [`…-s3-app-only.bin`](downloads/MacroPad-v0.9.5-s3-app-only.bin) at **0x10000** |

The newest files are always in [`downloads/`](downloads/). If you flash the wrong board's file by
mistake, nothing breaks: it won't start. Flash the right one.

## 2. Flash it once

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

## 3. Wire it

Follow **[WIRING.md](WIRING.md)**. It goes one part at a time, with a test after each.

## 4. Pair and set up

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

## 5. Optional extras

### Wi-Fi

Needed for AI, smart home and updates over Wi-Fi. Add up to 3 networks; a phone hotspot works too.

### AI keys

1. **Choose the provider.** Under *AI provider*, pick OpenAI, Groq, Gemini, Claude… and paste your
   API key.
2. **Use it.** An **AI prompt** action types the reply wherever your cursor is. The *Ask AI* box at
   the top of the setup page does the same for one-off questions.

### Home Assistant: control your devices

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

### De-socko gateway: your gateway's devices and scenes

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

### MQTT: Node-RED and other systems (optional)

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

## Updating

Setup page → **Firmware update** → **Update over Wi-Fi** (fast) or **over Bluetooth**.

- **The right file is picked automatically.** The page reads your board's chip and installs the
  matching file. The MacroPad also refuses a file built for the other chip.
- **Settings are kept.** Your keys, pages, Wi-Fi and pairing stay.
- **Failed updates roll back.** If a new version fails to start, the MacroPad goes back to the
  previous one by itself.

## Troubleshooting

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
