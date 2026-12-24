# WinRun

Run Windows programs and games on your Mac.

WinRun is a native macOS launcher. It includes Wine, so you do not install Wine separately. Drop a Windows program or folder on the window and WinRun starts it.

<img height="128" alt="AppIcon-1024" src="https://github.com/user-attachments/assets/795fde0a-d5d7-4862-8a72-08627b780dff" />

![Platform: macOS 12+](https://img.shields.io/badge/platform-macOS%2012%2B-blue)
![Architecture: universal](https://img.shields.io/badge/architecture-x86__64%20%7C%20arm64-lightgrey)
![Wine: 11.23](https://img.shields.io/badge/Wine-11.23-8b1a1a)
![Version: 1.2.0](https://img.shields.io/badge/version-1.2.0-green)

## Contents

- [Features](#features)
- [Install](#install)
- [Quick start](#quick-start)
- [Build from source](#build-from-source)
- [Command line](#command-line)
- [How it works](#how-it-works)
- [Where WinRun keeps data](#where-winrun-keeps-data)
- [Project layout](#project-layout)
- [Known limits](#known-limits)
- [Troubleshooting](#troubleshooting)
- [Third-party software](#third-party-software)
- [License](#license)

## Features

- **Wine is included.** WinRun 1.2.0 bundles Wine 11.23 (x86_64 build). On Intel Macs, Wine runs directly. On Apple silicon, Wine runs through Rosetta 2. WinRun has a button to install Rosetta 2.
- **Universal app.** One `WinRun.app` has native `x86_64` and `arm64` code slices. It runs on macOS 12 or later.
- **Add to Applications.** When you run a Windows `.exe` program, WinRun asks: **"Add to Applications?"** Installers do not get a prompt for themselves. Click **Add to Applications** to make a small launcher in your Applications folder. You can then open the program from Finder or Launchpad.
- **Applications tab.** The **Applications** tab has two lists:
  - **Your Applications**: the launchers in your Applications folder. Run them, show them in Finder, or remove the launcher. Removal does not delete the Windows program.
  - **Installed Windows Apps**: programs found in WinRun's Windows environment, including apps installed by an installer. Run them or add them to Applications.
- **After an install.** When an installer or batch file exits, WinRun looks for new programs at once, then again 8 and 25 seconds later. It opens an Add to Applications prompt for each new program it finds, once per WinRun session. If you click **Not Now**, WinRun asks again the next time you run that program.
- **Safe launchers.** A launcher holds no copy of the Windows program. If another app already has that name, WinRun uses `<Name> (WinRun).app`. WinRun never replaces another app and never deletes a Windows program.
- **Setup wizard.** The first launch shows a 4-step guide: Welcome, Check Mac, Environment, Ready. Open it again from **Help > Setup Wizard…**.
- **Unity fix.** For 64-bit Unity games that use Direct3D 11, WinRun adds DXVK 1.10.3 and a small IL2CPP helper to its own Windows environment. It does not change the game folder. The game starts in a window.
- **Local installer.** The `.pkg` puts `WinRun.app` in `/Applications` on macOS 12 or later. Bundle relocation is off, so Installer cannot put the app in another folder.

### What you can run

- Files: `.exe`, `.msi`, `.bat`, `.cmd`.
- Folders: WinRun looks two levels deep for a Windows program. If there is one program, it runs. If there are more, a picker shows a list with a recommended match.
- Drag and drop onto the WinRun window, use **Choose File…** or **Choose Folder…**, open a file from Finder, or use **File > Choose Game or App Folder…** (Shift-Cmd-O).

## Install

Download the latest release from the **Releases** page, or build it yourself (note: the project folder is out yet).

| File | What it does |
| --- | --- |
| `WinRun-1.2.0-macOS-universal.pkg` | Installs `WinRun.app` into `/Applications`. Needs macOS 12 or later. Has Welcome, License, and Conclusion pages. Does not include `TestApps/`. |
| `WinRun-1.2.0-macOS-universal.zip` | Contains `WinRun.app`, `TestApps/`, and `README.txt`. Move `WinRun.app` to your Applications folder. |
| `SHA256SUMS.txt` | SHA-256 sums for the zip and the pkg. |

**Check the download.** Put the release files in one folder, then run:

```bash
shasum -a 256 -c SHA256SUMS.txt
```

The fixed 1.2.0 package has this SHA-256:

```
5773e07c52baaeba0d28f43b81e8e9da824c370e73c1f6da10fbc0c824947d9b  WinRun-1.2.0-macOS-universal.pkg
```

An earlier 1.2.0 package has a different sum. It could install over another copy of `WinRun.app` and leave `/Applications` empty. If your sum does not match, delete the file and download it again.

**Signed?** `WinRun.app` has a local (ad-hoc) signature. The `.pkg` is unsigned. Neither is signed with an Apple Developer ID or notarized. If macOS blocks the first launch:

1. Right-click (Control-click) `WinRun.app` and choose **Open**. Click **Open** in the dialog.
2. For the `.pkg`, right-click it and choose **Open**.
3. If macOS says the app is damaged, run `xattr -dr com.apple.quarantine /Applications/WinRun.app` in Terminal.

## Quick start

1. Install or unzip WinRun, then open `WinRun.app`.
2. On the first launch, the setup wizard opens. Click **Get Started**.
3. **Check your Mac:** on Apple silicon, if the wizard says Rosetta 2 is not installed, click **Install Rosetta 2…** and enter your password. **Continue** stays disabled until Rosetta 2 is ready. Then click **Continue**.
4. **Prepare the Windows environment:** wait for the green check mark. The first setup takes about 40 seconds. Click **Continue**.
5. **Ready:** click **Start Using WinRun**.
6. On the **Home** tab, drop a Windows program or folder on the window, or click **Choose File…**.
7. When WinRun asks **"Add to Applications?"**, click **Add to Applications** to make a launcher, or **Not Now** to skip. WinRun asks again the next time you run that program.
8. Open the **Applications** tab to see your launchers and the Windows apps installed in WinRun's environment.

To try the app, use `TestApps/` from the zip: `Notepad++/notepad++.exe` (text editor), `7-Zip/7zr.exe` (command-line tool), and `7-Zip/7z2301-x64.exe` (installer).

## Build from source

### Requirements

- macOS 12 or later.
- Xcode Command Line Tools: `swiftc`, `swift`, `lipo`, `codesign`, `iconutil`, `ditto`, `plutil`, `pkgbuild`, `productbuild`, `pkgutil`.
- Internet access on the first build. The script downloads Wine, DXVK, the IL2CPP helper, and the test apps into `.cache/` and checks each file with SHA-256.

### Build

```bash
./scripts/build.sh
```

or

```bash
make build
```

The script does these steps:

1. Downloads and verifies the pinned dependencies.
2. Draws the app icon.
3. Compiles the `x86_64` and `arm64` slices and joins them with `lipo`.
4. Copies Wine, the game helpers, and the test apps into the staging folder.
5. Signs the app locally and runs the bundled self-test with a fresh, isolated bottle.
6. Makes `WinRun-1.2.0-macOS-universal.zip`, unpacks it, checks the signature and slices, and runs the self-test from the unpacked copy.
7. Makes `WinRun-1.2.0-macOS-universal.pkg` with bundle relocation off. Then it checks the payload, expands the package, and verifies the app's signature, slices, and `/Applications` install location.
8. Writes `SHA256SUMS.txt`.

Outputs:

```
dist/WinRun-1.2.0-macOS-universal.zip
dist/WinRun-1.2.0-macOS-universal.pkg
dist/SHA256SUMS.txt
```

These files are build outputs. `.gitignore` excludes `dist/`, so they stay out of Git. Put them on the GitHub Releases page.

Other make targets:

```bash
make icon       # redraw Resources/AppIcon.icns and AppIcon-1024.png
make test       # build, then run the self-test again
make clean      # remove build/ and dist/
make distclean  # also remove .cache/
```

## Command line

```bash
APP=/Applications/WinRun.app/Contents/MacOS/WinRun

"$APP" --help
"$APP" --version
"$APP" --arch
"$APP" --self-test /path/to/TestApps/7-Zip/7zr.exe
"$APP" --run /path/to/TestApps/7-Zip/7zr.exe -- i
"$APP" --run /path/to/TestApps/Notepad++/notepad++.exe
"$APP" --run /path/to/game-folder
```

- Put `--` before arguments for the Windows app.
- If a folder has more than one program, `--run` lists them. Give the full path of the `.exe` you want.
- Set `WINRUN_HOME=/some/folder` to use a different data folder.
- Set `WINRUN_APPLICATIONS_DIR=/some/folder` to change where launchers go.
- Set `WINEDEBUG=+err` to get more Wine debug output.

Command-line runs do not show the **Add to Applications?** dialog. That dialog belongs to the graphical app.

## How it works

| Part | Detail |
| --- | --- |
| App binary | Swift 5.8.1 / AppKit + SwiftUI. Built for `x86_64` and `arm64`, joined with `lipo`. |
| Wine | Wine 11.23, x86_64 build from [Gcenx/macOS_Wine_builds](https://github.com/Gcenx/macOS_Wine_builds), inside `WinRun.app/Contents/Resources/Wine`. |
| Windows environment | One bottle at `~/Library/Application Support/WinRun/Bottles/Default`. |
| `.exe` | Starts the `.exe` directly. |
| `.msi` | Runs through `msiexec /i`. |
| `.bat` / `.cmd` | Runs through `cmd /c`. |
| Working folder | The program's own folder, for GUI and command-line programs. |
| Game helpers | DXVK 1.10.3 (`d3d11.dll`, `d3d10core.dll`) and the IL2CPP WinRT robuffer helper. WinRun copies them into the bottle's `system32` folder. |
| Unity start | For 64-bit Unity games: `WINEDLLOVERRIDES=d3d11=n;d3d10core=n;api-ms-win-core-winrt-robuffer-l1-1-0=n`, `-screen-fullscreen 0`, and `-force-d3d11`. DXVK's cache stays in `drive_c/users/Public/WinRun/DXVK`. |
| Installed-app scan | Reads `Program Files`, `Program Files (x86)`, and `users/*/AppData/Local/Programs` (two folder levels deep). Also reads uninstall entries in the bottle's registry (`system.reg` and `user.reg`). Hidden entries, updates, system parts, helper programs, and Wine's Mono/Gecko are skipped. |
| Launchers | Each launcher is a small `.app`: `Contents/Info.plist`, a `/bin/sh` script that runs `/usr/bin/open -a <WinRun.app> <program>`, and the WinRun icon. WinRun signs it ad-hoc with `codesign`. |
| Launcher list | `~/Library/Application Support/WinRun/shortcuts.json` records the launchers WinRun made. |
| Applications folder | `/Applications` when you can write there, otherwise `~/Applications`. |

## Where WinRun keeps data

```
~/Library/Application Support/WinRun/
├── Bottles/Default/        Windows environment (drive_c, registry, DXVK cache)
├── winrun.log              Activity log
├── apps.json               Recent apps
├── shortcuts.json          Launchers that WinRun made
└── .wizard-done            Setup wizard finished flag
```

Launchers go in `/Applications` (or `~/Applications`).

To reset WinRun: quit it and delete `~/Library/Application Support/WinRun`. Launchers stay in your Applications folder. Remove them first with **x** in the Applications tab if you do not want them.

## Project layout

```
Sources/
├── main.swift              Entry point: CLI options or GUI
├── ContentView.swift       Main window, Home/Applications tabs, menus, log sheet, app delegate
├── ApplicationsView.swift  Applications tab, rows, and the Add to Applications dialog
├── SetupWizardView.swift   4-step first-run wizard and shared brand icon helper
├── FolderChoiceSheet.swift Picker sheet for folders with several programs
├── AppModel.swift          UI state, recent apps, queues, prompts, tabs, wizard, Rosetta 2
├── WineRuntime.swift       Wine paths, bottle, game helpers, launch plan, logging
├── FolderScanner.swift     Folder scan (depth 2) and candidate ranking
├── InstalledApps.swift     Installed app scanner, installer detector, shortcut manager
├── Models.swift            AppEntry, PE inspector, ActiveSheet, MainTab, AlertInfo, WineTool, HostInfo
└── CLI.swift               --self-test, --run, --arch, --version, --help
Resources/
├── Info.plist
├── AppIcon.icns, AppIcon-1024.png
├── README-release.txt      Copied to README.txt in the output zip
├── GameFixes/
│   ├── NOTICE.txt
│   └── LICENSE-DXVK.txt
└── pkg/
    ├── Distribution.xml    Installer layout (version filled in by build.sh)
    ├── welcome.html
    ├── license.txt
    └── conclusion.html
scripts/
├── build.sh                Build, self-test, and package
└── make_icon.swift
Makefile
```

## Known limits

- Wine does not run every Windows app. Kernel drivers, some anti-cheat and copy-protection systems, and ARM64-only Windows apps do not run.
- The Unity fix covers 64-bit Unity games that use Direct3D 11. 32-bit Unity games, other graphics APIs, and anti-cheat systems are not covered. The fix was tested in 1.1.0 with one game (Infinity Innovation Engine 2.7.1, Unity 2021.3.45f2c1). It was not run again on 1.2.0.
- Installed Windows Apps covers the usual program folders and the bottle's registry uninstall entries. Portable apps and apps with no entry in those places do not show in the list. Run them with **Choose File…** or **Choose Folder…**. They still get the Add to Applications prompt.
- If an installer keeps working more than about 25 seconds after its launcher exits, or installs silently outside the usual folders and registry, the new app may need **Refresh** in the Applications tab.
- The Add to Applications dialog shows in the graphical app only. It asks about normal `.exe` runs and about new apps found after an installer or batch program exits. Installers and `.msi`, `.bat`, and `.cmd` files do not get a prompt for themselves.
- A launcher points to the current location of `WinRun.app`. If you move `WinRun.app` later, remove the launcher in the Applications tab and add the program again.

**Testing status.** WinRun is built and tested on an Intel Mac with macOS 13.7.8. The `arm64` slice and the Rosetta 2 path are built and checked with `lipo`, but were not run on Apple silicon hardware. The user interface was not viewed on the build Mac because screen recording permission was not available; its logic was checked with test programs and live logs. The `.pkg` was installed with Apple's `installer` tool; installation through the Installer window and upgrades over an older WinRun version were not tested.

## Troubleshooting

**I do not see "Add to Applications?".**
The dialog shows in the WinRun app window after you run a normal `.exe`, or after an installer finishes and adds a new program. Installers do not ask about the installer file itself, and `.msi`, `.bat`, and `.cmd` files do not get a prompt for themselves. If you clicked **Not Now**, run the program again. You can also open the Applications tab and click **Add to Applications** on an installed app.

**No installed apps show in the Applications tab.**
Click **Refresh**. A new Windows environment has no installed apps until you install one. If an app sits in a custom folder and has no registry uninstall entry, run it with **Choose File…** or **Choose Folder…**.

**A launcher in Applications does not open the program.**
`WinRun.app` may have moved, or the Windows program may have moved. Remove the launcher with **x** in the Applications tab, then run and add the program again.

**"Rosetta 2 is required" on Apple silicon.**
Click **Install Rosetta 2…** in WinRun, or run:

```bash
softwareupdate --install-rosetta --agree-to-license
```

**"The Windows environment did not start" or "Setup failed".**
Quit WinRun. Delete `~/Library/Application Support/WinRun` (see [Where WinRun keeps data](#where-winrun-keeps-data)). Open WinRun again. If it still fails, open **Log** and read the last lines.

**A Unity game closes at once or shows a black window.**
Open **Log** and look for "Unity graphics fix". Check that the game is 64-bit, and that the `.exe`, `UnityPlayer.dll`, and the `*_Data` folder are together.

**An app does not start.**
Open **Log** and read the last lines. Wine prints the reason there. Some apps need extra Windows parts or DLL files.

**No sound or graphics in a Windows app.**
Wine uses your Mac's graphics and sound. Open **Wine Tools > Wine Configuration** to change libraries and graphics settings.

**macOS says "WinRun.app is damaged" or blocks a downloaded copy.**
Run `xattr -dr com.apple.quarantine /Applications/WinRun.app` in Terminal, then open the app again. If macOS still blocks it, right-click the app and choose **Open**. For the `.pkg`, right-click it and choose **Open**.

## Third-party software

| Component | Version | License | Source |
| --- | --- | --- | --- |
| Wine (packaged by Gcenx) | 11.23 | LGPL-2.1-or-later | https://github.com/Gcenx/macOS_Wine_builds |
| DXVK (Gcenx macOS repack) | 1.10.3-20230507 | zlib/libpng | https://github.com/Gcenx/DXVK-macOS |
| IL2CPP WinRT robuffer helper (synion/mac-wine-games) | current `main` | MIT | https://github.com/synion/mac-wine-games |
| Notepad++ portable (test app) | 8.9.9.1 | GPL-3.0-or-later | https://notepad-plus-plus.org |
| 7-Zip (test apps: 7zr, installer) | 26.04, 23.01 | LGPL-2.0-or-later | https://www.7-zip.org |

DXVK's license text is in `Resources/GameFixes/LICENSE-DXVK.txt`. The robuffer helper notice is in `Resources/GameFixes/NOTICE.txt`.

WinRun is not affiliated with WineHQ, CodeWeavers, DXVK, Notepad++, or 7-Zip.

## License

WinRun's own code has no license file in this repository yet. Until a `LICENSE` file is added, the code has no open-source license. The bundled third-party components keep their own licenses; see [Third-party software](#third-party-software).

# Linux Support?

WinRun will soon be available for Linux around 2027
