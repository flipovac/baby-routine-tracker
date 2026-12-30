# Baby Routine (Garmin)

**Current version: v1.2**

Baby Routine is a **Garmin Connect IQ** watch app for logging **feeding**, **diaper changes**, and **sleep** on the wrist. On the watch it shows up as **Baby Routine**.

**What's new in v1.2**

- Believe it or not - first customer-requested feature: you can manually add entries for both feeding and diapers. There's a shortcut too: long-press the button. Feels cool.
- Glance could fall over if you logged like you were trying to fill a spreadsheet. Fixed. Still processing that someone out there is that committed to this app.
- 12h vs 24h display was messier than it had any right to be - yes, including in screenshots I put in the store. We tidied it up and pretended it never happened.

**Store:** [Baby Routine on Garmin Connect IQ](https://apps.garmin.com/apps/1668307c-8455-466e-8dfd-ae30a4a37915)

The version and store link above refer to the original project. This fork’s `all-features` branch adds Instinct 2 support, sleep tracking, diaper types, and configurable feeding choices. It was compile-checked for Instinct 2 and Venu 3 with stand-in device metadata; physical-watch testing is still pending.

---

## Features

- **Feeding screen** - **Left**, **Bottle**, and **Right** are the defaults. Choose **Breast** in **Settings → Feeding options** to log without a side. Turn on **Food** in **Settings → Enable feed types** to add it to the feeding menus, including **Add manually**.
- **Feed type switches** - In **Settings → Enable feed types**, turn individual feeding choices on or off. Breast is used in Breast mode; Left and Right are used in Left / Right mode. Disabling a type hides it from new and manual entries without changing history.
- **Diaper screen** - Log a single **Diaper** change by default. Choose **Pee / Poop / Both** in **Settings → Diaper options** to pick a type when logging now or manually. Existing records keep their original labels.
- **Sleep screen** - Start a sleep now or choose a time today. When the latest sleep is open, end it now or choose a time today, or start a new sleep and leave the earlier one open. The end cannot precede its start; manual starts cannot precede the latest recorded start. Only the latest open sleep can be ended.
- **Manual entry** - On Feeding or Diaper, choose **Add manually**, select a type, then pick a time from today. On Sleep, use **Start manually** or **End manually**.
- **Three screens** - Swipe or use the watch controls to move between Feeding, Diaper, and Sleep; dots show which screen you're on.
- **Menu** - Log an event, undo the latest action, view history, or change settings. Open it with the **Menu** button, **swipe left**, or **Select** where supported.
- **Default start screen** - In **Settings**, choose whether the app opens on **Feeding** or **Diaper**.
- **History** - Filtered lists by screen, or a combined timeline; grouped by day with **entry counts** per day.
- **Undo** - On Feeding and Diaper, removes the latest entry for that screen. On Sleep, it clears the latest sleep’s end time if it has one; otherwise it removes that sleep entry.
- **Glance** - On watches that support it, a compact summary of the **most recent valid** feeding or diaper lines (skips bad or partial store rows if any appear).
- **Time** - Clock and list times follow the watch's **12h / 24h** setting.
- **Haptics** - Light feedback on some actions when the hardware supports it.
- **Privacy** - Everything stays **on the watch**; no cloud, analytics, or network in the app. See [`PRIVACY.md`](PRIVACY.md).

---

## Device Support

The app targets a **broad set of current Garmin watches** (dozens of models - think fēnix 6-8, Forerunner 165 through 970, Venu 3/4, vívoactive 5, Enduro 3, and similar). **Not every listed model has been tested on the wrist**; if you care about a specific watch, try it there before you rely on it. Requirements follow **Garmin Connect IQ** for your device generation.

### Instinct 2 buttons

- Press **UP** or **DOWN** to switch between Feeding, Diaper, and Sleep.
- Press **GPS** (the upper-right Select button) to open the current screen’s menu. Use **UP/DOWN** to highlight a choice, then press **GPS** to select it.
- For an earlier time today, choose **Add manually**, then the type. Use **UP/DOWN** to adjust the time and **GPS** to advance or save. **BACK** cancels the time picker.
- **History** and **Undo last** are in the same menu.
- On the Sleep screen, **Start sleep** and **End sleep** use the current time; **Start manually** and **End manually** select a time today. Ending is offered only for the latest open sleep. Starting another leaves the previous sleep open, and only the latest can be ended. Sleep **Undo last** reopens an ended sleep, or removes its start if already open.
- On watches with a usable round subscreen, a bottle, droplet, or moon identifies the current screen in place of its menu hint.

---

## How it works

On touch watches, tap a feeding circle or the diaper control to log an entry, or tap the top half of Sleep to open its menu. With diaper types enabled, the diaper control opens the type menu. Long-press a feeding or diaper control for manual entry. Swipe up or down to switch screens, swipe left to open the menu, or tap the lower half for the current screen’s history.

First run can show **two light overlays** in order: one points at opening the menu, the next mentions **long-press** for manual add. After that, they stay out of the way. For full wording, open **How it works** in the menu.

---

## Development

Built as a **real-life project** with plenty of **AI-assisted** help (**ChatGPT**, **Cursor**, and the usual trial-and-error on an actual watch). Under the hood it's a standard **Garmin Connect IQ** app: Monkey C, the official SDK, and the usual simulator-or-device workflow. This README stays product-shaped on purpose; if you're contributing or forking, the repo and Garmin's docs are the next stop.

---

## Testing / Beta

A separate store listing, **Baby Routine (Test)**, exists for **beta-style** installs without replacing the main app. Use that if you want to try newer builds side by side with production.

---

## Notes

The app has grown **iteratively** - features ship, get simplified, and sometimes get ripped out when they're more clever than useful. **v1.2** adds **manual logging** and tighter **onboarding** around it; **v1.1** was the menu and polish baseline. Feedback and real-world use still drive what happens next.

---

## License

[MIT License](LICENSE) - Copyright (c) 2026 Domagoj Poljancic.

---

## Previous versions

### What's new in v1.1

- **Replaced menu with Garmin Menu2:** Don't know why I didn't use the default menu from the very beginning. Would have saved me a lot of headaches.
- **Added swipe-to-open menu:** One more way to open the menu - because clearly the other three weren't enough.
- **Removed top-right menu chip:** That mysterious grey bubble from the screenshots? Yeah… it was supposed to be a menu indicator in v1. It has now been… removed.
- **Added default start screen setting:** If you're a diaper-first kind of person like me, you can now start directly on that screen. Priorities.
- **Added first-run menu hint:** Just making sure no one misses all those amazing features hiding in the menu.
- **Added "How it works" screen:** In case it wasn't obvious what this app does - there's now a guide to clear things up.
- **Added entry counts to history:** No one asked for this, but it was easy to add - and honestly, kind of useful.
- **Updated glance layout & font:** Glance is now left-aligned with a smaller font, so it blends in nicely instead of screaming for attention.
