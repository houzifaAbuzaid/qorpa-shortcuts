# Changelog

## 1.0.0 additions (2026-12-15)
- Prod files for Qorpa (`com.qorpa.app`): `Qorpa-SMS.shortcut`, `Qorpa-Notifications.shortcut`,
  `Qorpa-Wallet.shortcut`. Same as the Dev files with the app id and name changed.
- Wallet Tracking for Qorpa Dev, file `Qorpa-Wallet-Dev.shortcut`: Wallet, Any Card → Log card payment
  with Merchant, Amount and Card or Pass from the transaction. No card is preselected; the file holds no card data.
- Notification Tracking for Qorpa Dev, file `Qorpa-Notifications-Dev.shortcut`: Notification → Log bank
  notification with Text = Title + Body and App = the app's name. The user picks their bank app after import
  (iOS asks for it; a shared file can't know it).

## 1.0.0 (2026-12-15)
- SMS Tracking for Qorpa Dev (`com.qorpa.app.dev`), file `Qorpa-SMS-Dev.shortcut`: Message contains `AED` → Log bank message,
  Text linked to the message. Tested on iPhone, iOS 27.2.1: imports with trigger and action,
  arrives switched off.
