# Building and installing with xtool

[xtool](https://xtool.sh) ([github.com/xtool-org/xtool](https://github.com/xtool-org/xtool)) is a free,
open-source replacement for parts of Xcode. It can **build** an iOS app from a Swift package, and **sign
and install** an app on an iPhone with an Apple ID, from macOS, Linux or Windows (WSL).

Contemporaries now has the two files xtool needs, next to the usual Xcode set-up:

| File | What |
| --- | --- |
| `Package.swift` | The app's Swift code (`ios/HistoryMuseum`) as a Swift package. |
| `xtool.yml` | Bundle id, icon, Info.plist additions (`ios/xtool/Info.plist`) and the museum page files to copy in. |
| `.github/workflows/build-xtool.yml` | **Build with xtool**: GitHub builds `Contemporaries-xtool.ipa` this way. |

The usual build (`project.yml` + **Build IPA**, release "latest") is unchanged.

## What xtool needs (December 2026, xtool 1.9 / 2.0 beta)

- **To build**, xtool still needs Apple's iOS SDK, which only comes inside Xcode:
  - on a **Mac**: macOS 14 (Sonoma) or newer **and Xcode installed** (Xcode 27.1 for this app, which
    needs a recent macOS). So xtool does **not** let a Mac that is too old for Xcode build the app.
  - on **Linux or Windows (WSL)**: the Swift 6.4 toolchain, plus `Xcode_27.1.xip` downloaded from
    developer.apple.com with an Apple ID in a browser; xtool turns it into an iOS SDK once.
- **To install** an app that is already built, xtool needs only an Apple ID and a cable (on a Mac:
  macOS 14 or newer; on Linux: `usbmuxd`). No Xcode.
- **Free Apple ID limits** are the same as Sideloadly's: the app stops opening after **7 days** (install
  again to renew), at most **3** sideloaded apps at a time, and at most 10 new app ids a week.
  With a free Apple ID, choose "Password" when `xtool setup` asks how to log in. xtool says this uses
  Apple's private sign-in, so a spare Apple ID is the careful choice.

## Way 1: let GitHub build it (works today, any Mac)

1. On GitHub: **Actions > Build with xtool > Run workflow** (it also runs on every pull request that
   touches the app). It takes about 10 minutes.
2. Open the finished run and download **Contemporaries-xtool-ipa** (a zip with the .ipa inside).
3. Install it the usual way with Sideloadly (see the README), or with xtool (Way 2, step 3).

The normal `Contemporaries.ipa` on the **Releases** page is still built by Xcode and is the one to use
day to day. The xtool one is the same app built a second way.

## Way 2: xtool on your Mac, to install instead of Sideloadly (macOS 14 Sonoma or newer)

Check your macOS: Apple menu > **About This Mac**. If it says 14 (Sonoma) or higher:

1. Install xtool: download **xtool.app** from
   [the latest release](https://github.com/xtool-org/xtool/releases/latest), move it to Applications,
   open it, and run the command it shows to add `xtool` to Terminal.
   (With Homebrew: `brew install xtool-org/tap/xtool`.)
2. Log in once: in Terminal, type `xtool setup`, choose **1: Password**, then your Apple ID email,
   password and the 6-digit code. It will say the SDK step is skipped on macOS: that is fine.
3. Plug in the iPhone, unlock it, tap **Trust**. Then:
   ```
   xtool devices
   xtool install ~/Downloads/Contemporaries.ipa
   ```
4. On the iPhone: **Settings > General > VPN & Device Management** > your Apple ID > **Trust**
   (and Developer Mode if asked), as with Sideloadly.

If your Mac is older than macOS 14, xtool will not run on it: keep using Sideloadly.

## Way 3: build it yourself on a Windows or Linux PC

Only if you have such a PC. Follow xtool's
[Linux / Windows guide](https://xtool.sh/documentation/xtooldocs/installation-linux) (Swift 6.4, usbmuxd,
Xcode_27.1.xip), then in this repo:

```
python3 app/build.py
mkdir -p ios/HistoryMuseum/Web/art
xtool dev            # builds, signs with your Apple ID and installs on the plugged-in iPhone
```

## Known differences from the Xcode build

- The first frame before the opening animation is plain (xtool does not compile the asset catalog,
  so the `LaunchBackground` colour is not used). The icon comes from `AppIcon.png` directly.
- Keep `ios/xtool/Info.plist` in step with the `info` / `INFOPLIST_KEY_*` settings in `project.yml`.
