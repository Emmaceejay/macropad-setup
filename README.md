# De-socko MacroPad — user guide

*Smart tech, made simple.* A Bluetooth macro pad with a knob, a screen, AI keys and smart-home
control, by De-socko Global Ventures.

**Setup page:** https://emmaceejay.github.io/macropad-setup/

Use Chrome or Edge on Android, Windows, Mac or Linux. On iPhone or iPad, use the Bluefy browser.

## Getting started

1. **Pair it.** Turn the MacroPad on. On your computer or phone, open Bluetooth settings and pair
   **De-socko MacroPad** (the small 4-key model shows as **De-socko MacroPad Mini**). It works
   like a keyboard straight away.
2. **Open the setup page** and tap **Connect**. Accept any pairing request.
3. **Allow setup.** When the screen shows *Allow setup?*, **hold the knob**. Every change needs this,
   so nobody can change your MacroPad from their phone without touching it.
4. **Set your keys.** Pick a key, choose *What it does*, then **Save**.

Up to three devices can be paired at once. Switch between them from the knob menu
(Device → Switch Device). The screen shows which one you're typing to.

## What a key can do

| Action | What happens |
|---|---|
| Shortcut | Ctrl+C, Win+L… translated for Mac and Linux automatically |
| Type text | Types your text, with new lines as Enter or Shift+Enter |
| **Open an app** | Opens any installed app by name, through Start (Windows), Spotlight (Mac, iPad) or the app search (Linux) |
| Run a command | Win+R, Spotlight or Alt+F2, then your command |
| Media / volume | Play, pause, volume, phone buttons |
| Mouse | Clicks, scrolling, back and forward |
| AI prompt | Asks your AI and types the answer where your cursor is |
| Home Assistant device | Switches a light, socket, fan or scene |
| Gateway device or scene | Your De-socko AI gateway's devices and scenes |
| De-socko switch or socket | Your De-socko devices directly, no gateway needed (set in the AI Gateway app) |

Keys are grouped in **pages**. Hold the knob to go to the next page. Any page can also be a folder
in the knob menu, and your favourite actions sit at the top of the menu.

## Your computers

Under **Paired devices**, set each device's system (Windows, macOS, Linux, Android, iPhone/iPad)
so shortcuts are translated correctly.

**Start-up apps:** give a computer up to three apps, for example `Outlook, Microsoft Teams`.
They open the first time you use the MacroPad after it connects to that computer. They don't
open the moment it connects, because the computer might still be locked.

## Smart home

### De-socko switches and sockets (no gateway needed)

The MacroPad joins the **AI Gateway app** as one of your devices. You then choose in the app which keys
switch which lights and sockets, the way you set up a sensor.

1. Put the MacroPad on your Wi-Fi (setup page → Wi-Fi).
2. In the AI Gateway app: **Home → + → Already on your Wi-Fi → De-socko MacroPad → Add**.
3. When the MacroPad shows **Add to the app?**, hold the knob.
4. In the app's **Buttons** sheet (later: Settings → Devices → MacroPads), pick a key, what it switches,
   and whether it toggles, turns on or turns off. Tap **Save**.

It works at home on your Wi-Fi, with devices on firmware 0.9.0 or later (ESP32 models). Each device lets
the MacroPad switch only the channels you chose. To stop it, remove it in the app, or tap
**Remove from the app** on the setup page.

### Home Assistant

Under **Home Assistant**, tap **Connect Home Assistant** and sign in on Home Assistant's own
page. Then pick a key → **Home Assistant device**.

### De-socko AI gateway

1. In the gateway's control panel, go to **Remote access → Sign in a phone or laptop**. Choose
   **Family member** and copy the code.
2. On the setup page, paste the code under **De-socko gateway**.
3. Approve the MacroPad in the gateway with your **Owner PIN**. The check code on the MacroPad's
   screen must match the one in the gateway.

Then pick a key → **Gateway device or scene**, and choose a device or scene.

**A button for the gateway's scenes** (gateway 0.25.0 or newer): pick **⌨ Button for gateway
scenes** instead and give the key a name, for example *Bedtime*. After you save, the button shows
up in the gateway under **Automations → a scene → When → A MacroPad button is pressed**. Each
press then starts every scene that uses it, with the gateway's own conditions (time of day, who is
home, …). The MacroPad's screen shows which scene started. On an older gateway the key shows
*Update the gateway*.

## AI keys

Under **AI provider**, choose a provider and paste an API key; use a key with a spending limit.
The key stays on the MacroPad and is never shown again. Then add *AI prompt* keys, or use
**Ask AI** at the top of the setup page. Click the knob to stop an answer.

## Updates

Go to **Firmware update** → **Update over Wi-Fi** (or over Bluetooth). Your settings are kept. If an
update fails to start, the MacroPad goes back to the previous version by itself.

## Privacy and safety

- **Passwords stay on the MacroPad.** Wi-Fi passwords, your AI key and smart-home sign-ins are kept
  there only. The setup page shows them as `********`, and backups leave them out.
- **Changes need the device.** Every change has to be approved on the MacroPad itself, by holding
  the knob.
- **Shared devices stay under your control.** A De-socko device only does what its owner shared
  with the MacroPad, and removing the MacroPad in the app stops it at once.

## Troubleshooting

| Problem | What to do |
|---|---|
| The setup page can't find the MacroPad | Use Chrome or Edge with Bluetooth on. Close other apps connected to it, then restart the MacroPad. |
| Keys type on the wrong device | Knob menu → Device → Switch Device, until the screen shows the right one. |
| Mac or Linux shortcuts are wrong | Paired devices → set that device's system. |
| *Open app* opens the wrong app | Type the app's full name as it appears in Start or Spotlight. For a different name on another system, use *Called something else on another system?*. |
| A De-socko key says *offline* | Check the device is on and on the same Wi-Fi as the MacroPad. |
| The app can't find the MacroPad | It must be on the same Wi-Fi as the phone; the setup page's *AI Gateway app* section shows its status. |
| A De-socko key says *Not shared with MacroPad* | In the app: Settings → Devices → MacroPads → Buttons, set the key again and Save. |
| `ha` or `gw` blinks on the screen | Not connected. *Device information* (under Backup & device) shows why; connect again if asked. |

---
De-socko Global Ventures, Port Harcourt · WhatsApp +234 813 906 3880
