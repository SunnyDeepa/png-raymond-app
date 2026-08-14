# iOS test build (Ad Hoc, not App Store)

This project builds a **test IPA** with Codemagic. It does **not** publish to the App Store.

Bundle ID: `com.bizzspace.pngRaymondApp`

## 1. Register your iPhone

1. On Windows, install **Apple Devices** from the Microsoft Store.
2. Connect the iPhone with a cable and trust the computer.
3. Copy the phone **UDID**.
4. Open [Apple Developer Devices](https://developer.apple.com/account/resources/devices/list).
5. Click **+** and add the iPhone (name + UDID).

If the UDID is not registered, the app will not install.

## 2. Create the App ID

1. Open [Identifiers](https://developer.apple.com/account/resources/identifiers/list).
2. Click **+** → **App IDs** → **App**.
3. Description: `Bizzspace Apps`
4. Bundle ID (Explicit): `com.bizzspace.pngRaymondApp`
5. Register.

## 3. Create an App Store Connect API key

Codemagic uses this only to sign the test build. It will **not** submit to the store.

1. Open [App Store Connect](https://appstoreconnect.apple.com) → **Users and Access** → **Integrations** → **App Store Connect API**.
2. Generate a key named `Codemagic`, access **Admin** or **Developer**.
3. Download the `.p8` file (once only).
4. Copy **Issuer ID** and **Key ID**.

## 4. Put the code on GitHub

1. Create a GitHub repository.
2. Upload the folder `D:\Apps\png-raymond-app`.
3. Include `codemagic.yaml`.

## 5. Connect Codemagic

1. Sign in at [codemagic.io](https://codemagic.io) with GitHub.
2. **Add application** → select this repo.
3. **Team settings** → **Developer Portal integrations** (Apple):
   - Name the integration exactly: `ios_adhoc`
   - Upload the `.p8` file
   - Paste Key ID and Issuer ID
4. Open the app → **Start new build**.
5. Workflow: **iOS Ad Hoc Test**.
6. Start the build (about 15–25 minutes).

## 6. Install on iPhone

When the build is green:

1. Open the Codemagic build page on your iPhone (or scan the QR code).
2. Install the app.
3. iPhone: **Settings → General → VPN & Device Management** → trust the developer profile.
4. Open **Bizzspace Apps**.

This install is **test only**. Other iPhones cannot install it unless you add their UDID too.
