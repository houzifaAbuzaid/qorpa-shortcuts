# Qorpa Shortcuts

Ready-made Apple Shortcuts automations for [Qorpa](https://github.com/houzifaAbuzaid), so
auto-capture on iPhone takes a few taps instead of building an automation by hand.

| Shortcut | What it does | Needs |
|---|---|---|
| SMS Tracking | When a message containing `AED` arrives, passes it to Qorpa's **Log bank message** action | iOS 27, Qorpa installed |
| Notification Tracking | Coming | iOS 27 |
| Wallet Tracking | Coming | iOS 27 |

## Install
Open Qorpa › Automatic capture and tap **Enable**, or download the file from the
[latest release](https://github.com/houzifaAbuzaid/qorpa-shortcuts/releases/latest). Then:

1. Tap **Add Shortcut**.
2. Open **Shortcuts › Library › Automation** and switch the new automation **on**
   (iOS adds shared automations switched off).

Details: [documentation/sms-setup.md](documentation/sms-setup.md).

## Privacy
The shortcuts contain no accounts, tokens or personal data. They run on the
phone and hand the message to Qorpa, which reads it on the device. Nothing is
sent to a server. See Qorpa's privacy policy.

## Maintainers
- `source/*.plist`: unsigned shortcut sources (the only files edited by hand).
- `scripts/sign-shortcuts.sh`: signs every source with `shortcuts sign --mode anyone` into `dist/`.
- `scripts/validate-release.sh`: checks `dist/` against `manifest.json` (signed, sha256, URLs).
- Release: bump `version` and `sha256` in `manifest.json`, add a `CHANGELOG.md` entry,
  run both scripts, then publish a GitHub Release with the `dist/*.shortcut` files and
  `manifest.json` as assets. The app reads `releases/latest/download/manifest.json`.
- Roll back: delete the bad release (or mark it pre-release); `latest` then points
  at the previous one.
