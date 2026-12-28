# WinRun

Run Windows programs and games on your Mac or Linux PC.

WinRun is a launcher for Windows programs and games. It includes Wine, so you do not install Wine separately. On macOS it is a native Swift app. On Linux (Ubuntu x86_64) it is a GTK 3 app. Drop a Windows program or folder on the window and WinRun starts it.

<img height="128" alt="AppIcon-1024" src="https://github.com/user-attachments/assets/c7fd3f71-e282-4e14-9fe2-2a01f48c3735" />


![Platform: macOS 12+](https://img.shields.io/badge/platform-macOS%2012%2B-blue)
![Architecture: universal](https://img.shields.io/badge/architecture-x86__64%20%7C%20arm64-lightgrey)
![Platform: Ubuntu Linux](https://img.shields.io/badge/platform-Ubuntu%2022.04%2B-orange)
![Linux architecture: x86_64](https://img.shields.io/badge/Linux%20architecture-x86__64-lightgrey)
![Wine: 11.23](https://img.shields.io/badge/Wine-11.23-8b1a1a)
![Version: 1.3.0](https://img.shields.io/badge/version-1.3.0-green)

## Contents

- [Features](#features)
- [Install](#install)
- [Linux (Ubuntu) build](#linux-ubuntu-build)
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

- **Wine is included.** WinRun 1.3.0 bundles Wine 11.23 (x86_64 build). On Intel Macs, Wine runs directly. On Apple silicon, Wine runs through Rosetta 2. WinRun has a button to install Rosetta 2. On Linux, the build uses Wine 11.23 amd64 wow64 with 32-bit and 64-bit support.
- **Linux (Ubuntu) port.** The `linux/` folder has a Python 3 and GTK 3 port with the same workflow: setup wizard, Home and Applications tabs, folder scan, Unity DXVK helpers, Windows fonts, Wine Tools, Log, Repair buttons, and `.desktop` launchers. The release has a `.deb` and a portable `.tar.xz`. See [Linux (Ubuntu) build](#linux-ubuntu-build).
- **Universal app.** One `WinRun.app` has native `x86_64` and `arm64` code slices. It runs on macOS 12 or later.
- **Repair tools.** The Home tab has a **Repair** card with two buttons:
  - **Repair Windows Environment…** stops open Windows apps, removes bad Wine library and graphics overrides, refreshes the bottle (or, if it is too broken, keeps it as a backup and makes a new one), puts back the graphics helpers, installs missing fonts, and clears the graphics cache.
  - **Repair App…** lets you pick one `.exe`, `.msi`, `.bat`, or `.cmd` file. WinRun reports what it found, puts back the helpers and fonts for that app, clears that app's DXVK cache, and shows a list of what it did. It does not change the app or its saves.
  - Both actions are in the **Help** menu and in the command line too.
- **Add to Applications.** When you run a Windows `.exe` program, WinRun asks: **"Add to Applications?"** Installers do not get a prompt for themselves. Click **Add to Applications** to make a small launcher in your Applications folder. You can then open the program from Finder or Launchpad.
- **Applications tab.** The **Applications** tab has two lists:
  - **Your Applications**: the launchers in your Applications folder. Run them, show them in Finder, or remove the launcher. Removal does not delete the Windows program.
  - **Installed Windows Apps**: programs found in WinRun's Windows environment, including apps installed by an installer. Run them or add them to Applications.
- **After an install.** When an installer or batch file exits, WinRun looks for new programs at once, then again 8 and 25 seconds later. It opens an Add to Applications prompt for each new program it finds, once per session. If you click **Not Now**, WinRun asks again the next time you run that program.
- **Safe launchers.** A launcher holds no copy of the Windows program. If another app already has that name, WinRun uses `<Name> (WinRun).app`. WinRun never replaces another app and never deletes a Windows program.
- **Setup wizard.** The first launch shows a 4-step guide: Welcome, Check Mac, Environment, Ready. Open it again from **Help > Setup Wizard…**.
- **Unity fix for 32-bit and 64-bit games.** For Unity games that use Direct3D 11, WinRun adds DXVK 1.10.3 helpers and starts the game in a window. It does not change the game folder.
- **32-bit game graphics fix.** WinRun replaces Wine's MoltenVK 1.4.0 with MoltenVK 1.4.2. MoltenVK 1.4.0 rejects host-memory buffers from Wine's 32-bit Vulkan layer, so 32-bit DXVK failed with "Failed to initialize graphics". MoltenVK 1.4.2 accepts them.
- **Windows fonts in the bottle.** WinRun copies macOS fonts (Arial, Arial Unicode, Tahoma, Microsoft Sans Serif, and others) and Wine's small fonts into the bottle's `drive_c/windows/Fonts` folder. Some Unity games open font files from this folder; without them, text and button labels can show as blank.
- **Local installer.** The `.pkg` puts `WinRun.app` in `/Applications` on macOS 12 or later. Bundle relocation is off, so Installer cannot put the app in another folder.

### What you can run

- Files: `.exe`, `.msi`, `.bat`, `.cmd`.
- Folders: WinRun looks two levels deep for a Windows program. If there is one program, it runs. If there are more, a picker shows a list with a recommended match.
- Drag and drop onto the WinRun window, use **Choose File…** or **Choose Folder…**, open a file from Finder, or use **File > Choose Game or App Folder…** (Shift-Cmd-O).

## Install

Download the latest release from the **Releases** page, or build it yourself (see [Build from source](#build-from-source)).

| File | What it does |
| --- | --- |
| `WinRun-1.3.0-macOS-universal.pkg` | Installs `WinRun.app` into `/Applications`. Needs macOS 12 or later. Has Welcome, License, and Conclusion pages. Does not include `TestApps/`. |
| `WinRun-1.3.0-macOS-universal.zip` | Contains `WinRun.app`, `TestApps/`, and `README.txt`. Move `WinRun.app` to your Applications folder. |
| `SHA256SUMS.txt` | SHA-256 sums for the zip and the pkg. |

**Check the download.** Put the release files in one folder, then run:

```bash
shasum -a 256 -c SHA256SUMS.txt
```

The 1.3.0 package has this SHA-256:

```
333543ee896ed7c775a6d949fc02b545554d1ba5985dcfbb7cb03e15ccd9a9e1  WinRun-1.3.0-macOS-universal.pkg
```

**Signed?** `WinRun.app` has a local (ad-hoc) signature. The `.pkg` is unsigned. Neither is signed with an Apple Developer ID or notarized. If macOS blocks the first launch:

1. Right-click (Control-click) `WinRun.app` and choose **Open**. Click **Open** in the dialog.
2. For the `.pkg`, right-click it and choose **Open**.
3. If macOS says the app is damaged, run `xattr -dr com.apple.quarantine /Applications/WinRun.app` in Terminal.

## Linux (Ubuntu) build

WinRun 1.3.0 has a Linux port for Ubuntu 22.04 or newer on x86_64. It uses Python 3, PyGObject, and GTK 3. The scope matches the Mac version: `.exe`, `.msi`, `.bat`, `.cmd`, folder scan, Unity 32/64-bit DXVK fix, Windows fonts, Repair Environment, Repair App, Wine Tools, Log, Applications tab, `.desktop` launchers, and the setup wizard.

| File | What it does |
| --- | --- |
| `WinRun-1.3.0-linux-amd64.deb` | Installs WinRun in `/opt/winrun`, adds `/usr/bin/winrun`, the **WinRun** item in the applications menu, and icons. Installs the Python, GTK, X11, audio, and Vulkan loader dependencies with apt. Does not include `TestApps/`. |
| `WinRun-1.3.0-linux-x86_64.tar.xz` | Portable folder `WinRun-1.3.0-linux-x86_64/` with the app, bundled Wine, helpers, fonts, `TestApps/`, and `README.txt`. |
| `SHA256SUMS-linux.txt` | SHA-256 sums for the Linux `.tar.xz` and `.deb`. |

**Install the .deb:**

```bash
sudo apt update
sudo apt install ./WinRun-1.3.0-linux-amd64.deb
winrun
```

**Use the .tar.xz:**

```bash
tar -xJf WinRun-1.3.0-linux-x86_64.tar.xz
cd WinRun-1.3.0-linux-x86_64
./winrun
```

For the `.tar.xz`, install these packages first if they are missing:

```bash
sudo apt install python3-gi gir1.2-gtk-3.0 libgtk-3-0 libvulkan1 mesa-vulkan-drivers xdg-utils desktop-file-utils
```

**Check the download.** Put the Linux release files in one folder, then run:

```bash
sha256sum -c SHA256SUMS-linux.txt
```

The 1.3.0 Linux packages have these SHA-256 sums:

```
b52631b862a2ba512177dd17383af6223e47f2c183e286e728d2dc17aac9b22a  WinRun-1.3.0-linux-x86_64.tar.xz
d67333f8dbdd8ebc16f7717839595367ba43325bffa725a5969e65fd2d4d73c0  WinRun-1.3.0-linux-amd64.deb
```

**What the Linux build includes:**

| Part | Detail |
| --- | --- |
| App | Python 3 and PyGObject GTK 3. The launcher script is `winrun`; code is in `winrun_app/`. |
| Wine | Wine 11.23 amd64 wow64 build from [Kron4ek/Wine-Builds](https://github.com/Kron4ek/Wine-Builds), in `Wine/`. It runs 32-bit and 64-bit Windows programs. Build-time dev files (`include/`, `*.a`, man pages, compiler tools) are removed. |
| Graphics helpers | DXVK 2.7.1 (`d3d11.dll`, `d3d10core.dll`) for x64 and x86, plus the x64 IL2CPP WinRT robuffer helper. x64 files go to the bottle's `system32`; x86 files go to `syswow64`. They load only for Unity game launches. |
| Unity start | For 32-bit and 64-bit Unity games: `WINEDLLOVERRIDES=d3d11=n;d3d10core=n` (plus the robuffer override for 64-bit), `-screen-fullscreen 0`, `-force-d3d11`, and `DXVK_STATE_CACHE_PATH=C:\\users\\Public\\WinRun\\DXVK`. |
| Windows fonts | 25 font files with Windows names built from Liberation Fonts 2.1.5 and DejaVu Fonts 2.37, plus 5 Wine fallback fonts (`tahomabd`, `marlett`, `symbol`, `webdings`, `wingding`). The bottle gets 30 files in `drive_c/windows/Fonts`. |
| Vulkan | DXVK needs the Vulkan loader (`libvulkan1`) and a Vulkan 1.3 driver. On Ubuntu, `mesa-vulkan-drivers` or the NVIDIA driver. |
| Launchers | Each launcher is a `.desktop` file in `~/.local/share/applications` (or `$WINRUN_APPLICATIONS_DIR`). `Exec` runs `winrun --run <program>`. A manifest in `shortcuts.json` tracks only launchers WinRun made. |
| Bottle | One Wine prefix at `~/.local/share/WinRun/Bottles/Default` (or `$WINRUN_HOME/Bottles/Default`). A prepared marker is `.prepared-11.23-linux-fix2`. |
| Repair environment | Stops wineserver, removes bad `DllOverrides` and `Direct3D` sections from `user.reg` (backup kept as `user.reg.winrun-backup`), runs `wineboot -u`. If that fails or the bottle is broken (missing files or a damaged `system.reg`/`user.reg`), moves the old bottle to `Bottles/Default-backup-<date>` and runs `wineboot --init`. Then it puts back helpers and fonts, clears DXVK cache files, and marks the bottle prepared. `wineboot` runs without a display so its progress window cannot cover WinRun. |
| Repair app | Checks the file type and PE kind, reports Unity/IL2CPP status, reinstalls missing helpers and fonts, removes only that app's `*.dxvk-cache` files (in the DXVK cache folder and next to the app), and marks the bottle prepared. |
| Installed-app scan | Reads `Program Files`, `Program Files (x86)`, and `users/*/AppData/Local/Programs` (two folder levels deep), plus uninstall entries in `system.reg` and `user.reg`. |

**Linux quick start:**

1. Install the `.deb` (or extract the `.tar.xz` and run `./winrun`).
2. On the first launch, click **Get Started** in the wizard. Step 2 checks Linux, the app, Wine, and Vulkan. Step 3 prepares the bottle (about 40 seconds). Step 4 shows tips, then click **Start Using WinRun**.
3. Drop a Windows program or game folder on the Home tab, or click **Choose File…** or **Choose Folder…**.
4. When WinRun asks **Add to Applications?**, click **Add to Applications** to make a `.desktop` launcher, or **Not Now**.
5. Use the **Applications** tab to run apps, show launchers, remove launchers, or add installed Windows programs to Applications.
6. Use **Repair Windows Environment…** or **Repair App…** on the Home tab when an app does not start or shows blank text. Both are in the **Help** menu too.

**Linux data folders:**

```
~/.local/share/WinRun/
├── Bottles/Default/        Windows environment (drive_c, registry, DXVK cache, Fonts)
├── Bottles/Default-backup-<date>/   Old bottle (only if a repair had to make a new one)
├── winrun.log              Activity log
├── apps.json               Recent apps
├── shortcuts.json          Launchers that WinRun made
├── .wizard-done            Wizard finished flag
└── .prepared-11.23-linux-fix2   Environment prepared flag

~/.local/share/applications/*.desktop   Launchers (or $WINRUN_APPLICATIONS_DIR)
/opt/winrun/                            .deb install folder
```

If `XDG_DATA_HOME` is set, the data folder is `$XDG_DATA_HOME/WinRun`. Set `WINRUN_HOME` to use a different data folder. Set `WINRUN_APPLICATIONS_DIR` to change where launchers go.

To reset the Linux app: quit WinRun and delete `~/.local/share/WinRun`. Launchers stay in `~/.local/share/applications`; remove them first with **x** in the Applications tab. To remove the `.deb` install, run `sudo apt remove winrun`; user data stays.

**Linux testing status (this build).** Built and tested on Ubuntu 22.04.5 LTS (x86_64) in a VirtualBox VM with 3 CPUs and 4 GB RAM. The self-test passed with a fresh bottle, from the extracted `.tar.xz`, and from the extracted `.deb`: Wine 11.23 started, the bottle was made, 64-bit and 32-bit helpers were present, 30 fonts were installed, `cmd.exe` ran, and 32-bit `7zr.exe` ran. The `.deb` was installed with apt; `/usr/bin/winrun`, the desktop entry, the icon, and the installed GUI were checked. The GUI was checked with screenshots under Xvfb (setup wizard, Home, Applications, folder picker, Add to Applications, Log, Repair dialogs, Wine Tools menu). A real window manager and a physical display were not used. The installed-app scan was checked with a silent 7-Zip install into the bottle: 7-Zip showed in **Installed Windows Apps**, and **Add to Applications** made a valid `7zFM.desktop` launcher. The command line was checked for `--repair` (healthy bottle, bad `DllOverrides`/`Direct3D` registry sections, and a corrupt `system.reg` that made a backup and a new bottle) and `--repair-app` (non-Unity 32-bit app, Unity 32-bit IL2CPP game, missing file, unsupported file, and per-app DXVK cache removal). The VM has no hardware 3D acceleration and its software Vulkan driver (llvmpipe on Ubuntu 22.04) does not support the Vulkan 1.3 feature `VK_KHR_maintenance5` that DXVK 2.7.1 needs. A test run confirmed that WinRun detects the Unity game, asks Unity for Direct3D 11, and loads the 32-bit DXVK 2.7.1 helpers, but the game could not make a DXVK device in the VM. Unity game rendering was not tested on a real GPU in this build. Please test Unity games on your Linux desktop with a Vulkan 1.3 driver.

**Linux limits.** x86_64 only (no ARM64 build). Wine does not run every Windows app; kernel drivers, some anti-cheat and copy-protection systems, and ARM64-only Windows apps do not run. DXVK needs a Vulkan 1.3 driver; software rendering (lavapipe) is slow. On Wayland, Wine windows use XWayland. A launcher points to the WinRun folder that made it; if you move an extracted `.tar.xz` folder, remove the launcher and add the program again. The `.deb` install stays in `/opt/winrun`.

## Quick start

1. Install or unzip WinRun, then open `WinRun.app`.
2. On the first launch, the setup wizard opens. Click **Get Started**.
3. **Check your Mac:** on Apple silicon, if the wizard says Rosetta 2 is not installed, click **Install Rosetta 2…** and enter your password. **Continue** stays disabled until Rosetta 2 is ready. Then click **Continue**.
4. **Prepare the Windows environment:** wait for the green check mark. The first setup takes about 40 seconds. Click **Continue**.
5. **Ready:** click **Start Using WinRun**.
6. On the **Home** tab, drop a Windows program or folder on the window, or click **Choose File…**.
7. When WinRun asks **"Add to Applications?"**, click **Add to Applications** to make a launcher, or **Not Now** to skip. WinRun asks again the next time you run that program.
8. Open the **Applications** tab to see your launchers and the Windows apps installed in WinRun's environment.

If an app does not start or shows blank text, use the **Repair** card on the Home tab:
- **Repair Windows Environment…** for Wine or bottle problems.
- **Repair App…** and choose the app's `.exe` for one app.

To try the app, use `TestApps/` from the zip: `Notepad++/notepad++.exe` (text editor), `7-Zip/7zr.exe` (command-line tool), and `7-Zip/7z2301-x64.exe` (installer).

## Build from source

### Requirements

- macOS 12 or later.
- Xcode Command Line Tools: `swiftc`, `swift`, `lipo`, `codesign`, `iconutil`, `ditto`, `plutil`, `pkgbuild`, `productbuild`, `pkgutil`.
- Internet access on the first build. The script downloads Wine, MoltenVK, DXVK, the IL2CPP helper, and the test apps into `.cache/` and checks each file with SHA-256.

### Build

```bash
./scripts/build.sh
```

or

```bash
make build
```

The script does these steps:

1. Downloads and verifies the pinned dependencies: Wine 11.23, MoltenVK 1.4.2, DXVK 1.10.3 (x64 and x86), the x64 IL2CPP helper, and the test apps.
2. Draws the app icon.
3. Compiles the `x86_64` and `arm64` slices and joins them with `lipo`.
4. Copies Wine and replaces its `libMoltenVK.dylib` (1.4.0) with MoltenVK 1.4.2. Updates the MoltenVK ICD version to 1.4.2.
5. Copies the game helpers (`GameFixes/x64`, `GameFixes/x86`), license files, and test apps into the staging folder.
6. Signs the app locally and runs the bundled self-test with a fresh, isolated bottle. The self-test checks Wine, setup, the x64 and x86 helpers, the Windows fonts, `cmd.exe`, and `7zr.exe`.
7. Makes `WinRun-1.3.0-macOS-universal.zip`, unpacks it, checks the signature and slices, and runs the self-test from the unpacked copy.
8. Makes `WinRun-1.3.0-macOS-universal.pkg` with bundle relocation off. Then it checks the payload, expands the package, verifies the app's signature, slices, and `/Applications` install location, and runs the self-test from the app in the expanded package.
9. Writes `SHA256SUMS.txt`.

Outputs:

```
dist/WinRun-1.3.0-macOS-universal.zip
dist/WinRun-1.3.0-macOS-universal.pkg
dist/SHA256SUMS.txt
```

These files are build outputs. `.gitignore` excludes `dist/`, so they stay out of Git. Put them on the GitHub Releases page.

Other make targets:

```bash
make icon       # redraw Resources/AppIcon.icns and AppIcon-1024.png
make test       # build, then run the self-test again
make clean      # remove build/ and dist/
make distclean  # also remove build/ and .cache/
```

### Linux build (Ubuntu)

Requirements: Ubuntu 22.04 or newer on x86_64, internet access on the first build, and these packages:

```bash
sudo apt install build-essential curl xz-utils bzip2 python3 imagemagick dpkg-dev desktop-file-utils gzip
```

For the GUI checks: `python3-gi gir1.2-gtk-3.0 libgtk-3-0 xdg-utils` (and `xvfb` plus ImageMagick for headless screenshots).

```bash
./scripts/build-linux.sh
# or
make build-linux
```

The script does these steps:

1. Downloads and verifies the pinned dependencies: Wine 11.23 amd64 wow64 (Kron4ek build), DXVK 2.7.1, Liberation Fonts 2.1.5, DejaVu Fonts 2.37, the x64 IL2CPP helper, and the test apps.
2. Unpacks Wine and removes build-time files (`include/`, `*.a`, man pages, and compiler tools).
3. Copies the x64 and x86 DXVK files, the robuffer helper, and their licenses. The staged folder puts Wine in `Wine/`.
4. Builds the 25 Windows-named font files from Liberation and DejaVu and copies their licenses.
5. Copies the Python app, the `winrun` launcher, the icon, the release README, and the test apps.
6. Runs the bundled self-test with a fresh, isolated bottle. The self-test checks Wine, setup, the x64 and x86 helpers, the 30 Windows fonts, `cmd.exe`, and `7zr.exe`.
7. Makes `WinRun-1.3.0-linux-x86_64.tar.xz`, extracts it, and runs the self-test from the extracted folder.
8. Makes `WinRun-1.3.0-linux-amd64.deb` with `/opt/winrun`, `/usr/bin/winrun`, the desktop entry, icons, docs, licenses, and maintainer scripts. Then it checks the payload, extracts the `.deb`, validates the desktop entry, and runs the self-test from the extracted copy.
9. Writes `SHA256SUMS-linux.txt`.

Outputs:

```
dist/WinRun-1.3.0-linux-x86_64.tar.xz
dist/WinRun-1.3.0-linux-amd64.deb
dist/SHA256SUMS-linux.txt
```

```bash
make test-linux  # build Linux packages, then run the self-test again
```

The Linux build runs on Linux, not on macOS (it needs `dpkg-deb` and GNU tar). Build outputs go to `build/linux/`. Logs from the last build are `build/linux/self-test.log`, `tar-self-test.log`, and `deb-self-test.log`.

## Command line

```bash
APP=/Applications/WinRun.app/Contents/MacOS/WinRun

"$APP" --help
"$APP" --version
"$APP" --arch
"$APP" --self-test /path/to/TestApps/7-Zip/7zr.exe
"$APP" --repair
"$APP" --repair-app /path/to/App.exe
"$APP" --run /path/to/TestApps/7-Zip/7zr.exe -- i
"$APP" --run /path/to/TestApps/Notepad++/notepad++.exe
"$APP" --run /path/to/game-folder
```

- Put `--` before arguments for the Windows app.
- If a folder has more than one program, `--run` lists them. Give the full path of the `.exe` you want.
- Set `WINRUN_HOME=/some/folder` to use a different data folder.
- Set `WINRUN_APPLICATIONS_DIR=/some/folder` to change where launchers go.
- Set `WINEDEBUG=+err` to get more Wine debug output.
- `--repair` stops open Wine apps in the selected data folder and repairs the Windows environment.
- `--repair-app <file>` checks one app and prints what it did.

Command-line runs do not show the **Add to Applications?** dialog or the repair dialogs. They belong to the graphical app. `--repair` and `--repair-app` print their results in the terminal.

On Linux, use `winrun` from the `.deb` install, or `./winrun` in the extracted `.tar.xz` folder:

```bash
winrun --help
winrun --version
winrun --arch
winrun --self-test TestApps/7-Zip/7zr.exe
winrun --repair
winrun --repair-app /path/to/App.exe
winrun --run TestApps/7-Zip/7zr.exe -- i
winrun --run TestApps/Notepad++/notepad++.exe
winrun --run /path/to/game-folder
```

The same `WINRUN_HOME`, `WINRUN_APPLICATIONS_DIR`, and `WINEDEBUG` variables work on Linux. The `.deb` also has the `winrun` command in `/usr/bin` (a link to `/opt/winrun/winrun`).

## How it works

| Part | Detail |
| --- | --- |
| App binary | Swift 5.8.1 / AppKit + SwiftUI. Built for `x86_64` and `arm64`, joined with `lipo`. |
| Wine | Wine 11.23, x86_64 build from [Gcenx/macOS_Wine_builds](https://github.com/Gcenx/macOS_Wine_builds), inside `WinRun.app/Contents/Resources/Wine`. |
| Vulkan driver | MoltenVK 1.4.2 replaces Wine's bundled MoltenVK 1.4.0. 1.4.2 accepts host-memory buffers that Wine's 32-bit Vulkan layer uses. |
| Windows environment | One bottle at `~/Library/Application Support/WinRun/Bottles/Default`. |
| `.exe` | Starts the `.exe` directly. |
| `.msi` | Runs through `msiexec /i`. |
| `.bat` / `.cmd` | Runs through `cmd /c`. |
| Working folder | The program's own folder, for GUI and command-line programs. |
| Game helpers | DXVK 1.10.3 (`d3d11.dll`, `d3d10core.dll`) for both x64 and x86, plus the x64 IL2CPP WinRT robuffer helper. WinRun copies x64 files into the bottle's `system32` and x86 files into `syswow64`. |
| Unity start | For 32-bit and 64-bit Unity games: `WINEDLLOVERRIDES=d3d11=n;d3d10core=n` (plus the robuffer override for 64-bit), `-screen-fullscreen 0`, and `-force-d3d11`. DXVK's cache stays in `drive_c/users/Public/WinRun/DXVK`. |
| Windows fonts | WinRun copies 25 macOS font files (Arial family, Arial Unicode, Tahoma, Microsoft Sans Serif, Times New Roman, Courier New, Verdana, Georgia, Trebuchet MS, Comic Sans MS, Impact) and 5 Wine fallback fonts (Tahoma Bold, Marlett, Symbol, Webdings, Wingdings) into `drive_c/windows/Fonts`. It does this during setup, repair, and before a Unity launch. |
| Repair environment | Stops wineserver, removes bad `DllOverrides` and `Direct3D` sections from `user.reg` (a backup is kept as `user.reg.winrun-backup`), runs `wineboot -u`. If the refresh fails or the bottle files are missing, moves the old bottle to `Bottles/Default-backup-<date>` and runs `wineboot --init`. Then it reinstalls the helpers, installs fonts, clears DXVK cache files, and marks the bottle prepared. |
| Repair app | Checks the file type and PE kind, reports Unity/IL2CPP status, reinstalls missing helpers and fonts, removes only that app's `*.dxvk-cache` files (in the DXVK cache folder and next to the app), and marks the bottle prepared. |
| Installed-app scan | Reads `Program Files`, `Program Files (x86)`, and `users/*/AppData/Local/Programs` (two folder levels deep). Also reads uninstall entries in the bottle's registry (`system.reg` and `user.reg`). Hidden entries, updates, system parts, helper programs, and Wine's Mono/Gecko are skipped. |
| Launchers | Each launcher is a small `.app`: `Contents/Info.plist`, a `/bin/sh` script that runs `/usr/bin/open -a <WinRun.app> <program>`, and the WinRun icon. WinRun signs it ad-hoc with `codesign`. |
| Launcher list | `~/Library/Application Support/WinRun/shortcuts.json` records the launchers WinRun made. |
| Applications folder | `/Applications` when you can write there, otherwise `~/Applications`. |

## Where WinRun keeps data

```
~/Library/Application Support/WinRun/
├── Bottles/Default/        Windows environment (drive_c, registry, DXVK cache, Fonts)
├── Bottles/Default-backup-<date>/   Old bottle (only if a repair had to make a new one)
├── winrun.log              Activity log
├── apps.json               Recent apps
├── shortcuts.json          Launchers that WinRun made
└── .prepared-11.23-fix2    Environment prepared flag
```

Launchers go in `/Applications` (or `~/Applications`).

To reset WinRun: quit it and delete `~/Library/Application Support/WinRun`. Launchers stay in your Applications folder. Remove them first with **x** in the Applications tab if you do not want them. Try **Repair Windows Environment…** first; it keeps installed apps when it can.

On Linux, WinRun keeps data in `~/.local/share/WinRun` (or `$XDG_DATA_HOME/WinRun`; set `WINRUN_HOME` to override). Launchers go to `~/.local/share/applications` (or `$WINRUN_APPLICATIONS_DIR`). The `.deb` installs app files in `/opt/winrun`. See [Linux (Ubuntu) build](#linux-ubuntu-build).

## Project layout

```
Sources/
├── main.swift              Entry point: CLI options or GUI
├── ContentView.swift       Main window, Home/Applications tabs, Repair card, menus, log sheet, app delegate
├── ApplicationsView.swift  Applications tab, rows, and the Add to Applications dialog
├── SetupWizardView.swift   4-step first-run wizard and shared brand icon helper
├── FolderChoiceSheet.swift Picker sheet for folders with several programs
├── AppModel.swift          UI state, recent apps, queues, prompts, tabs, wizard, Rosetta 2, repair actions
├── WineRuntime.swift       Wine paths, bottle, helpers, fonts, launch plan, DXVK cache, repair, logging
├── FolderScanner.swift     Folder scan (depth 2) and candidate ranking
├── InstalledApps.swift     Installed app scanner, installer detector, shortcut manager
├── Models.swift            AppEntry, PE inspector, ActiveSheet, MainTab, AlertInfo, WineTool, HostInfo
└── CLI.swift               --self-test, --run, --repair, --repair-app, --arch, --version, --help
Resources/
├── Info.plist
├── AppIcon.icns, AppIcon-1024.png
├── README-release.txt      Copied to README.txt in the output zip
├── GameFixes/
│   ├── NOTICE.txt
│   ├── LICENSE-DXVK.txt
│   └── LICENSE-MoltenVK.txt
└── pkg/
    ├── Distribution.xml    Installer layout (version filled in by build.sh)
    ├── welcome.html
    ├── license.txt
    └── conclusion.html
linux/
├── winrun                  Python 3 entry script for Linux
└── winrun_app/
    ├── main.py             CLI/GUI entry
    ├── cli.py              --self-test, --run, --repair, --repair-app, --arch, --version, --help
    ├── ui.py               GTK 3 interface: wizard, Home, Applications, dialogs, log, tools
    ├── app_model.py        UI state, recent apps, queues, prompts, tabs, wizard, repair actions
    ├── runtime.py          Wine paths, bottle, helpers, fonts, launch plan, DXVK cache, repair, logging
    ├── folder_scanner.py   Folder scan (depth 2) and candidate ranking
    ├── installed_apps.py   Installed app scanner, installer detector, prompt data
    ├── shortcuts.py        .desktop launcher manager and manifest
    └── models.py           AppEntry, PE inspector, alert data, WineTool, HostInfo, formatting
Resources/linux/
├── winrun.desktop          Desktop entry for the .deb
├── README-release.txt      Copied to README.txt in the tar.xz and the .deb docs
├── NOTICE.txt              Game helpers, Wine, and font notices
└── debian/
    ├── control.in          Debian control template (version and size filled by build-linux.sh)
    ├── copyright
    ├── changelog
    └── postinst, prerm, postrm
scripts/
├── build.sh                macOS build, self-test, and package
├── build-linux.sh          Linux build, self-test, tar.xz, and .deb
└── make_icon.swift
Makefile
```

## Known limits

- Wine does not run every Windows app. Kernel drivers, some anti-cheat and copy-protection systems, and ARM64-only Windows apps do not run.
- The Unity fix covers Unity games that use Direct3D 11, in 32-bit and 64-bit builds. Vulkan, OpenGL Core, and Direct3D 12 are not covered. 32-bit games need Metal on your Mac.
- The 32-bit fix depends on MoltenVK 1.4.2. Do not replace `WinRun.app/Contents/Resources/Wine/lib/libMoltenVK.dylib` with an older copy.
- The font fix copies macOS and Wine fonts into the bottle. Games that draw text with their own embedded font assets, or that need fonts not in the list, may still have missing text.
- If a repair must make a new bottle, the old bottle is kept as a backup, but apps installed in the old bottle do not move to the new bottle. Install those apps again.
- Installed Windows Apps covers the usual program folders and the bottle's registry uninstall entries. Portable apps and apps with no entry in those places do not show in the list. Run them with **Choose File…** or **Choose Folder…**. They still get the Add to Applications prompt.
- If an installer keeps working more than about 25 seconds after its launcher exits, or installs silently outside the usual folders and registry, the new app may need **Refresh** in the Applications tab.
- The Add to Applications dialog shows in the graphical app only. It asks about normal `.exe` runs and about new apps found after an installer or batch program exits. Installers and `.msi`, `.bat`, and `.cmd` files do not get a prompt for themselves.
- A launcher points to the current location of `WinRun.app`. If you move `WinRun.app` later, remove the launcher in the Applications tab and add the program again.
- On Linux, the build is for x86_64 only (no ARM64 build). Wine does not run every Windows app. DXVK needs a Vulkan 1.3 driver; software rendering (lavapipe) is slow. On Wayland, Wine windows use XWayland. A `.desktop` launcher points to the WinRun folder that made it; if you move an extracted `.tar.xz` folder, remove the launcher and add the program again. The `.deb` install stays in `/opt/winrun`. See [Linux (Ubuntu) build](#linux-ubuntu-build).

**Testing status.** WinRun is built and tested on an Intel Mac with macOS 13.7.8. The `arm64` slice and the Rosetta 2 path are built and checked with `lipo`, but were not run on Apple silicon hardware. The user interface was not viewed on the build Mac because screen recording permission was not available; its logic was checked with command-line tests and live logs. The `.pkg` was installed with Apple's `installer` tool; installation through the Installer window and upgrades over an older WinRun version were not tested. Rolling Sky Remake 1.3.0r (32-bit Unity) and Infinity Innovation Engine 2.7.2f1 (64-bit Unity) both made a Direct3D 11 device and stayed open; the IIE window was not viewed, so its text should be checked on screen. For the Linux build, see the testing status in [Linux (Ubuntu) build](#linux-ubuntu-build).

## Troubleshooting

**Wine stops working, or "The Windows environment did not start".**
Click **Repair Windows Environment…** on the Home tab. WinRun stops open Windows apps, removes bad Wine overrides, refreshes the bottle, puts back the graphics helpers and fonts, and clears the graphics cache. If the bottle is too broken, WinRun keeps it as `Bottles/Default-backup-<date>` and makes a new bottle. If it still fails, open **Log** and read the last lines. As a last step, quit WinRun and delete `~/Library/Application Support/WinRun`.

**A game shows blank text or blank button labels.**
Click **Repair App…** on the Home tab and choose the game's `.exe`. WinRun installs the Windows fonts and checks the Unity helpers. Then run the game again. If the text is still blank, the game may use its own font assets or a font that is not in the list. Open **Log** and read the last lines.

**Rolling Sky Remake or another 32-bit Unity game shows "Failed to initialize graphics".**
Use WinRun 1.3.0 or later. Click **Repair App…** and choose the game's `.exe`. Check that the `.exe`, `UnityPlayer.dll`, and the `*_Data` folder are together. Your Mac needs Metal. Open **Log** and look for the DXVK and D3D11 lines.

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

**A Unity game closes at once or shows a black window.**
Open **Log** and look for "Unity game detected". Click **Repair App…** and choose the game. Check that the `.exe`, `UnityPlayer.dll`, and the `*_Data` folder are together.

**An app does not start.**
Click **Repair App…** and choose the app. Then open **Log** and read the last lines. Wine prints the reason there. Some apps need extra Windows parts or DLL files.

**No sound or graphics in a Windows app.**
Wine uses your Mac's graphics and sound. Open **Wine Tools > Wine Configuration** to change libraries and graphics settings.

**macOS says "WinRun.app is damaged" or blocks a downloaded copy.**
Run `xattr -dr com.apple.quarantine /Applications/WinRun.app` in Terminal, then open the app again. If macOS still blocks it, right-click the app and choose **Open**. For the `.pkg`, right-click it and choose **Open**.

## Third-party software

| Component | Version | License | Source |
| --- | --- | --- | --- |
| Wine (packaged by Gcenx) | 11.23 | LGPL-2.1-or-later | https://github.com/Gcenx/macOS_Wine_builds |
| MoltenVK | 1.4.2 | Apache-2.0 | https://github.com/KhronosGroup/MoltenVK |
| DXVK (Gcenx macOS repack) | 1.10.3-20230507 | zlib/libpng | https://github.com/Gcenx/DXVK-macOS |
| IL2CPP WinRT robuffer helper (synion/mac-wine-games) | current `main` | MIT | https://github.com/synion/mac-wine-games |
| Notepad++ portable (test app) | 8.9.9.1 | GPL-3.0-or-later | https://notepad-plus-plus.org |
| 7-Zip (test apps: 7zr, installer) | 26.04, 23.01 | LGPL-2.0-or-later | https://www.7-zip.org |
| Wine (packaged by Kron4ek, Linux) | 11.23 (amd64 wow64) | LGPL-2.1-or-later | https://github.com/Kron4ek/Wine-Builds |
| DXVK (Linux release) | 2.7.1 | zlib/libpng | https://github.com/doitsujin/dxvk |
| Liberation Fonts (Linux Windows-named fonts) | 2.1.5 | SIL OFL-1.1 | https://github.com/liberationfonts/liberation-fonts |
| DejaVu Fonts (Linux Windows-named fonts) | 2.37 | Bitstream Vera / DejaVu | https://dejavu-fonts.github.io |

DXVK's license text is in `Resources/GameFixes/LICENSE-DXVK.txt`. MoltenVK's license text is in `Resources/GameFixes/LICENSE-MoltenVK.txt`. The helper and MoltenVK notice with SHA-256 sums is in `Resources/GameFixes/NOTICE.txt`. The Linux notices and font licenses are in `Resources/linux/NOTICE.txt`, `GameFixes/LICENSE-DXVK.txt`, `Fonts/LICENSE-Liberation.txt`, and `Fonts/LICENSE-DejaVu.txt` (or under `/usr/share/doc/winrun/` in the `.deb`).

WinRun is not affiliated with WineHQ, CodeWeavers, DXVK, Khronos, Liberation Fonts, DejaVu Fonts, Notepad++, or 7-Zip.

## License

WinRun's own code has no license file in this repository yet. Until a `LICENSE` file is added, the code has no open-source license. The bundled third-party components keep their own licenses; see [Third-party software](#third-party-software).
