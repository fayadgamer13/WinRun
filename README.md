# WinRun

Run Windows programs and games on your Mac or Linux PC.

WinRun is a launcher for Windows programs and games. It includes Wine, so you do not install Wine separately. On macOS it is a native Swift app. On Linux (Ubuntu x86_64) it is a GTK 3 app. Drop a Windows program or folder on the window and WinRun starts it.

![Platform: macOS 12+](https://img.shields.io/badge/platform-macOS%2012%2B-blue)
![Architecture: universal](https://img.shields.io/badge/architecture-x86__64%20%7C%20arm64-lightgrey)
![Platform: Ubuntu Linux](https://img.shields.io/badge/platform-Ubuntu%2022.04%2B-orange)
![Linux architecture: x86_64](https://img.shields.io/badge/Linux%20architecture-x86__64-lightgrey)
![Wine: 11.23](https://img.shields.io/badge/Wine-11.23-8b1a1a)
![Version: 1.4.0.1](https://img.shields.io/badge/version-1.4.0.1-green)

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

- **Wine is included.** WinRun 1.4.0.1 bundles Wine 11.23 (x86_64 build). On Intel Macs, Wine runs directly. On Apple silicon, Wine runs through Rosetta 2. WinRun has a button to install Rosetta 2. On Linux, the build uses Wine 11.23 amd64 wow64 with 32-bit and 64-bit support.
- **Steam on macOS and Linux.** The Home tab has a **Steam** card with **Install Steam** and **Open Steam**. WinRun downloads Valve's Steam Setup, installs it in the bottle, downloads the Steam client files on first start, and puts the Steam web helper fix in place. Steam starts with the fix for the black CEF window and the CEF sandbox error on Wine, clears old browser lock files, and turns on the right DLL overrides for Steam and its games. Steam processes use WineD3D (not DXVK), so the Steam window loads on macOS and Linux; games started from WinRun still use DXVK. WinRun also backs up the Steam sign-in files and restores them before each launch, so Steam stays signed in after you close and open it again. You can also run `--install-steam` in the command line.
- **Choose Apps to Install.** The **Applications** tab has a **Choose Apps to Install** button. It opens a list of 24 apps with their icons: Steam, Blender, Visual Studio Code, Notepad++, 7-Zip, Firefox, Google Chrome, Brave, WinRAR, Discord, Zoom, Microsoft Teams, LibreOffice, Notion, VLC, GIMP, OBS Studio, Spotify, Audacity, Obsidian, Malwarebytes, Bitwarden, Paint.NET, and Opera. Select the apps and click **Install Selected**. WinRun downloads each installer from the vendor, runs it in the bottle, and adds the app to Applications. The list shows which apps are already installed. This works on macOS and Linux. **Microsoft Teams** uses the new Microsoft MSIX package. It needs WebView2 and package identity, so it may not start in the bottle. Some other installers may also fail under Wine; open the log if an app does not install.
- **Shared folder (off by default).** The Home tab has a **Shared Folder** card. Turn it on and choose a folder on your Mac or Linux PC. WinRun maps that folder to a free drive letter in the bottle (for example `W:`), so Windows apps and games can open files in it. Turn the switch off to remove the drive. The default is off.
- **Open installed apps.** Installed Windows apps, launchers in Applications, and Recent apps all start in the bottle on macOS and Linux. Catalog apps start with the launch options they need (for example `--disable-gpu` for Chromium-based apps).
- **App icons on launchers.** A launcher that WinRun adds to Applications shows the app's own icon. WinRun reads the icon from the Windows `.exe` and makes the launcher icon (`.icns` on macOS, `.png` on Linux). If the program has no icon, WinRun uses the catalog icon or the WinRun icon. Launchers made by an older WinRun get the app icon when you open WinRun or the Applications tab.
- **Settings.** Click **Settings**, at the right end of the tab row, to open the Settings panel. It has **Appearance** (Auto, Light, or Dark), **Start on login** (start WinRun when you log in), and **Repair**. Auto follows the light or dark look of your system. On macOS, Start on login adds `~/Library/LaunchAgents/com.winrun.launcher.plist`. On Linux, it adds `~/.config/autostart/winrun.desktop`.
- **Windows games.** WinRun 1.4.0.1 has game profiles for **Steam**, **Steam games** (folders with `steam_api.dll`, `steam_api64.dll`, or `steam_appid.txt`), **BeamNG.drive**, **Terraria**, **Minecraft launchers**, and **Unity games**. WinRun detects the profile from the `.exe` name and nearby files. You do not change the game folder. See [Steam and Windows games](#steam-and-windows-games).
- **Linux (Ubuntu) port.** The `linux/` folder has a Python 3 and GTK 3 port with the same workflow: setup wizard, Home and Applications tabs, folder scan, Steam and game profiles, full DXVK helpers, Windows fonts, Wine Tools, Log, Settings (appearance, start on login, repair), app icons on launchers, and `.desktop` launchers. The Linux window uses a flat style without gradients or glow. The Appearance setting changes WinRun's own windows and dialogs; native GTK file pickers follow the system theme. The release has a `.deb` and a portable `.tar.xz`. See [Linux (Ubuntu) build](#linux-ubuntu-build).
- **Universal app.** One `WinRun.app` has native `x86_64` and `arm64` code slices. It runs on macOS 12 or later.
- **Repair tools.** The **Settings** panel has a **Repair** card with two buttons:
  - **Repair Windows Environment…** stops open Windows apps, removes bad Wine library and graphics overrides, refreshes the bottle (or, if it is too broken, keeps it as a backup and makes a new one), puts back the graphics helpers, installs missing fonts, updates the Steam web helper fix if Steam is installed, and clears the graphics cache.
  - **Repair App…** lets you pick one `.exe`, `.msi`, `.bat`, or `.cmd` file. WinRun reports what it found (including the game profile, such as Steam, BeamNG.drive, Terraria, Minecraft, Steam game, or Unity game), puts back the helpers and fonts for that app, clears that app's DXVK cache, and shows a list of what it did. It does not change the app or its saves.
  - Both actions are also in the command line (`--repair` and `--repair-app`).
- **Add to Applications.** When you run a Windows `.exe` program, WinRun asks: **"Add to Applications?"** Installers do not get a prompt for themselves. Click **Add to Applications** to make a small launcher in your Applications folder. The launcher shows the app's own icon. You can then open the program from Finder or Launchpad.
- **Applications tab.** The **Applications** tab has two lists:
  - **Your Applications**: the launchers in your Applications folder. Run them, show them in Finder, or remove the launcher. Removal does not delete the Windows program.
  - **Installed Windows Apps**: programs found in WinRun's Windows environment, including apps installed by an installer. Run them or add them to Applications.
- **After an install.** When an installer or batch file exits, WinRun looks for new programs at once, then again 8 and 25 seconds later. It opens an Add to Applications prompt for each new program it finds, once per session. If you click **Not Now**, WinRun asks again the next time you run that program.
- **Safe launchers.** A launcher holds no copy of the Windows program. If another app already has that name, WinRun uses `<Name> (WinRun).app`. WinRun never replaces another app and never deletes a Windows program.
- **Setup wizard.** The first launch shows a 4-step guide: Welcome, Check Mac, Environment, Ready. Open it again from **Help > Setup Wizard…**.
- **Game graphics helpers.** On macOS, WinRun adds DXVK 1.10.3 (`d3d11.dll`, `d3d10core.dll`) for 32-bit and 64-bit Direct3D 11 games, plus the 64-bit IL2CPP robuffer helper. On Linux, WinRun adds the full DXVK 2.7.1 set (`d3d8.dll`, `d3d9.dll`, `dxgi.dll`, `d3d11.dll`, `d3d10core.dll`) for 64-bit and 32-bit games, plus the robuffer helper. Helpers stay in the bottle and load only for the game or launcher that needs them.
- **Unity fix for 32-bit and 64-bit games.** Unity games that use Direct3D 11 start in a window with `-force-d3d11` and the DXVK helpers. WinRun does not change the game folder.
- **32-bit game graphics fix.** WinRun replaces Wine's MoltenVK 1.4.0 with MoltenVK 1.4.2. MoltenVK 1.4.0 rejects host-memory buffers from Wine's 32-bit Vulkan layer, so 32-bit DXVK failed with "Failed to initialize graphics". MoltenVK 1.4.2 accepts them.
- **Windows fonts in the bottle.** WinRun copies macOS fonts (Arial, Arial Unicode, Tahoma, Microsoft Sans Serif, and others) and Wine's small fonts into the bottle's `drive_c/windows/Fonts` folder. Some Unity games open font files from this folder; without them, text and button labels can show as blank.
- **Local installer.** The `.pkg` puts `WinRun.app` in `/Applications` on macOS 12 or later. Bundle relocation is off, so Installer cannot put the app in another folder.

### What you can run

- Files: `.exe`, `.msi`, `.bat`, `.cmd`.
- Folders: WinRun looks two levels deep for a Windows program. If there is one program, it runs. If WinRun finds one main game `.exe` (Unity, Steam, BeamNG.drive, Terraria, or a Minecraft launcher), it runs that `.exe` (BeamNG.drive prefers the 64-bit `.exe`). If there are more programs, a picker shows a list with a recommended match and game profile labels.
- Steam: use **Install Steam** on the Home tab, then **Open Steam**. See [Steam and Windows games](#steam-and-windows-games).
- Drag and drop onto the WinRun window, use **Choose File…** or **Choose Folder…**, open a file from Finder, or use **File > Choose Game or App Folder…** (Shift-Cmd-O).

### Steam and Windows games

| Profile | How WinRun finds it | What WinRun does |
| --- | --- | --- |
| Steam | `Steam.exe` | Installs the CEF web helper wrapper, clears old lock files, restores the saved Steam sign-in files, starts Steam with `-no-cef-sandbox -cef-single-process -noverifyfiles`, and uses WineD3D for Steam processes. |
| Steam installer | `SteamSetup*.exe` | Reports it as the Steam installer. The **Install Steam** button runs it in silent mode. |
| Steam game | `steam_api.dll`, `steam_api64.dll`, or `steam_appid.txt` next to the `.exe` | macOS: DXVK for Direct3D 11. Linux: DXVK for Direct3D 8, 9, 10, and 11. |
| BeamNG.drive | `BeamNG.drive*.exe` or `beamng.exe` | DXVK Direct3D 11 and `-gfx dx11` (unless you pass `-gfx`). |
| Terraria | `Terraria.exe` or `tModLoader.exe` | Linux: DXVK Direct3D 9. macOS: WineD3D for Direct3D 9. Wine Mono provides the XNA Framework. |
| Minecraft | `MinecraftLauncher.exe`, `Minecraft.exe`, `Minecraft.Windows.exe`, `PrismLauncher.exe`, `MultiMC.exe` | Turns DXVK off (Minecraft uses OpenGL) and installs the Windows fonts. A Windows launcher needs Java in the bottle. |
| Unity game | `UnityPlayer.dll` or `<name>_Data` next to the `.exe` | DXVK Direct3D 11, windowed mode, `-force-d3d11`, and the fonts. |

**Steam notes.** **Install Steam** downloads `SteamSetup.exe` from Valve, runs it with `/S`, checks that `steam.exe` is in the bottle, starts Steam once to download the client files (the CEF web helper), then stops Wine and installs the wrapper. The first client download can take a few minutes; set `WINRUN_STEAM_BOOTSTRAP_TIMEOUT` (seconds, default 420) to change the limit. When Steam is installed, the card shows **Open Steam**. The wrapper comes from the MIT-licensed steam-on-m1-wine project; see [Third-party software](#third-party-software). Steam and its games need an Internet connection. Some games do not run because of anti-cheat, DirectX 12, or missing Windows parts. If a Steam game does not use DXVK when it starts from Steam, start the game's `.exe` with WinRun instead. On macOS and Linux, Steam processes use Wine's built-in Direct3D (WineD3D), not DXVK. This fixes the Steam window that did not load or showed a CEF error on macOS. Games started from WinRun still use DXVK. WinRun keeps a copy of the Steam sign-in files in `SteamSession` inside the WinRun data folder and puts back missing files before Steam starts. On Linux, WinRun also finds `steam.exe` without case after a Steam update changes `Steam.exe` to `steam.exe`.

**Minecraft notes.** Minecraft: Java Edition uses OpenGL, not Direct3D, so DXVK is not used. A Windows Minecraft launcher needs Java in the bottle. The native Minecraft launcher for macOS or Linux gives the best result. Minecraft: Bedrock Edition does not run with WinRun.

## Install

Download the latest release from the **Releases** page, or build it yourself (see [Build from source](#build-from-source)).

| File | What it does |
| --- | --- |
| `WinRun-1.4.0.1-macOS-universal.pkg` | Installs `WinRun.app` into `/Applications`. Needs macOS 12 or later. Has Welcome, License, and Conclusion pages. Does not include `TestApps/`. |
| `WinRun-1.4.0.1-macOS-universal.zip` | Contains `WinRun.app`, `TestApps/`, and `README.txt`. Move `WinRun.app` to your Applications folder. |
| `SHA256SUMS.txt` | SHA-256 sums for the Mac zip, the Mac pkg, and (when present) the Linux packages. |

**Check the download.** Put the release files in one folder, then run:

```bash
shasum -a 256 -c SHA256SUMS.txt
```

The 1.4.0.1 Mac packages have these SHA-256 sums (see `SHA256SUMS.txt` for the current files):

```
2ada0eaaa8c5df8c157701424875a8c5cc40b0851475210e15831490553d7e53  WinRun-1.4.0.1-macOS-universal.zip
fde81ef745c9cf90db9b6884faeb54e10c4b3c95bd5b4542a05b975d184c1cc0  WinRun-1.4.0.1-macOS-universal.pkg
```

**Signed?** `WinRun.app` has a local (ad-hoc) signature. The `.pkg` is unsigned. Neither is signed with an Apple Developer ID or notarized. If macOS blocks the first launch:

1. Right-click (Control-click) `WinRun.app` and choose **Open**. Click **Open** in the dialog.
2. For the `.pkg`, right-click it and choose **Open**.
3. If macOS says the app is damaged, run `xattr -dr com.apple.quarantine /Applications/WinRun.app` in Terminal.

## Linux (Ubuntu) build

WinRun 1.4.0.1 has a Linux port for Ubuntu 22.04 or newer on x86_64. It uses Python 3, PyGObject, and GTK 3. The scope matches the Mac version: `.exe`, `.msi`, `.bat`, `.cmd`, folder scan, Steam, game profiles, full DXVK helpers, Windows fonts, Repair Environment, Repair App, Wine Tools, Log, Applications tab, `.desktop` launchers, and the setup wizard.

| File | What it does |
| --- | --- |
| `WinRun-1.4.0.1-linux-amd64.deb` | Installs WinRun in `/opt/winrun`, adds `/usr/bin/winrun`, the **WinRun** item in the applications menu, **Open With** MIME entries for Windows files, and icons. Installs the Python, GTK, X11, audio, `xdg-utils`, and Vulkan loader dependencies with apt. Does not include `TestApps/`. |
| `WinRun-1.4.0.1-linux-x86_64.tar.xz` | Portable folder `WinRun-1.4.0.1-linux-x86_64/` with the app, bundled Wine, helpers, Steam helper, fonts, `TestApps/`, and `README.txt`. |
| `SHA256SUMS-linux.txt` | SHA-256 sums for the Linux `.tar.xz` and `.deb`. |

**Install the .deb:**

```bash
sudo apt update
sudo apt install ./WinRun-1.4.0.1-linux-amd64.deb
winrun
```

**Use the .tar.xz:**

```bash
tar -xJf WinRun-1.4.0.1-linux-x86_64.tar.xz
cd WinRun-1.4.0.1-linux-x86_64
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

The 1.4.0.1 Linux packages have these SHA-256 sums:

```
2ced416832510a2a6f8d4c80cf56eb90711eba5006454c87f33185e6890b6729  WinRun-1.4.0.1-linux-x86_64.tar.xz
06090783c8eb3e986bade6733ad5993592d796634d0b8dca148132358c433636  WinRun-1.4.0.1-linux-amd64.deb
```

**What the Linux build includes:**

| Part | Detail |
| --- | --- |
| App | Python 3 and PyGObject GTK 3. The launcher script is `winrun`; code is in `winrun_app/`. |
| Wine | Wine 11.23 amd64 wow64 build from [Kron4ek/Wine-Builds](https://github.com/Kron4ek/Wine-Builds), in `Wine/`. It runs 32-bit and 64-bit Windows programs. Build-time dev files (`include/`, `*.a`, man pages, compiler tools) are removed. |
| Graphics helpers | Full DXVK 2.7.1 set (`d3d8.dll`, `d3d9.dll`, `dxgi.dll`, `d3d11.dll`, `d3d10core.dll`) for x64 and x86, plus the x64 IL2CPP WinRT robuffer helper. x64 files go to the bottle's `system32`; x86 files go to `syswow64`. They load only for a game, Steam, or another profile that needs them. |
| Steam helper | `Steam/steamwebhelper.exe` is the MIT-licensed steam-on-m1-wine wrapper. Before Steam starts, WinRun keeps Valve's binary as `steamwebhelper_real.exe`, puts the wrapper in place, turns off `crash_reporter.cfg`, and clears old `htmlcache` lock files. |
| Steam start | `WINEDLLOVERRIDES` includes `d3d8,d3d9,d3d10core,d3d11,dxgi=b` for WineD3D in Steam processes (plus `bcrypt=b`, `ncrypt=b`, overlay and robuffer overrides), `-no-cef-sandbox -cef-single-process -noverifyfiles`, and `STEAM_DISABLE_CEF_SANDBOX=1`. Steam games started from WinRun still use DXVK. Before launch, WinRun restores the saved Steam sign-in files and sets `AutoLoginUser` if needed. **Install Steam** runs `SteamSetup.exe /S` and then starts the client once to download CEF. |
| Game profiles | Unity: DXVK Direct3D 11, windowed, `-force-d3d11`, robuffer for 64-bit. BeamNG.drive: DXVK Direct3D 11 and `-gfx dx11`. Terraria: DXVK Direct3D 9. Steam game: DXVK for Direct3D 8, 9, 10, and 11. Minecraft: no DXVK (OpenGL) and fonts only. |
| Windows fonts | 25 font files with Windows names built from Liberation Fonts 2.1.5 and DejaVu Fonts 2.37, plus 5 Wine fallback fonts (`tahomabd`, `marlett`, `symbol`, `webdings`, `wingding`). The bottle gets 30 files in `drive_c/windows/Fonts`. The self-test checks that all 30 files are there. |
| Vulkan | DXVK 2.7.1 needs the Vulkan loader (`libvulkan1`) and Vulkan 1.3 with `VK_KHR_maintenance5`, or Vulkan 1.4. On Ubuntu, `mesa-vulkan-drivers` or the NVIDIA driver. `winrun --arch` and the setup wizard check for a real device and extension, not just the loader. |
| Launchers | Each launcher is a `.desktop` file in `~/.local/share/applications` (or `$WINRUN_APPLICATIONS_DIR`). `Exec` runs `winrun --run <program>`; when `WINRUN_HOME`, `WINRUN_APPLICATIONS_DIR`, or `XDG_DATA_HOME` is set, `Exec` uses `env` to keep those values. A manifest in `shortcuts.json` tracks only launchers WinRun made. |
| Bottle | One Wine prefix at `~/.local/share/WinRun/Bottles/Default` (or `$WINRUN_HOME/Bottles/Default`). A prepared marker is `.prepared-11.23-linux-fix3`. |
| Repair environment | Stops wineserver, removes bad `DllOverrides` and `Direct3D` sections from `user.reg` (backup kept as `user.reg.winrun-backup`), runs `wineboot -u`. If that fails or the bottle is broken (missing files or a damaged `system.reg`/`user.reg`), moves the old bottle to `Bottles/Default-backup-<date>` and runs `wineboot --init`. Then it puts back helpers and fonts, updates the Steam helper if Steam is installed, clears DXVK cache files, and marks the bottle prepared. `wineboot` runs without a display so its progress window cannot cover WinRun. |
| Repair app | Checks the file type, PE kind, and game profile, reports Unity/IL2CPP or the game profile, reinstalls missing helpers and fonts, removes only that app's `*.dxvk-cache` files (in the DXVK cache folder and next to the app), and marks the bottle prepared. |
| Installed-app scan | Reads `Program Files`, `Program Files (x86)`, and `users/*/AppData/Local/Programs` (two folder levels deep), plus uninstall entries in `system.reg` and `user.reg`. |

**Linux quick start:**

1. Install the `.deb` (or extract the `.tar.xz` and run `./winrun`).
2. On the first launch, click **Get Started** in the wizard. Step 2 checks Linux, the app, Wine, and Vulkan. Step 3 prepares the bottle (about 40 seconds). Step 4 shows tips, then click **Start Using WinRun**.
3. On the Home tab, click **Install Steam** to install Steam, or drop a Windows program or game folder on the window. You can also click **Choose File…** or **Choose Folder…**.
4. When WinRun asks **Add to Applications?**, click **Add to Applications** to make a `.desktop` launcher, or **Not Now**.
5. Use the **Applications** tab to run apps, show launchers, remove launchers, or add installed Windows programs to Applications.
6. Use the **Settings** button next to the tabs to change the look, start WinRun when you log in, or repair. **Repair Windows Environment…** and **Repair App…** are in the **Repair** card in Settings.

**Linux data folders:**

```
~/.local/share/WinRun/
├── Bottles/Default/        Windows environment (drive_c, registry, DXVK cache, Fonts)
├── Bottles/Default-backup-<date>/   Old bottle (only if a repair had to make a new one)
├── winrun.log              Activity log
├── apps.json               Recent apps
├── shortcuts.json          Launchers that WinRun made
├── SteamSetup.exe          Saved Valve Steam installer (after Install Steam)
├── SteamSession/           Saved Steam sign-in files (after Steam runs)
├── shared-folder.json      Shared folder setting (off by default)
├── settings.json           Appearance and start-on-login settings
├── AppIcons/               Icons WinRun made for launchers
├── Installers/             Downloaded installers from Choose Apps to Install
├── .wizard-done            Wizard finished flag
└── .prepared-11.23-linux-fix3   Environment prepared flag

~/.local/share/applications/*.desktop   Launchers (or $WINRUN_APPLICATIONS_DIR)
/opt/winrun/                            .deb install folder
```

If `XDG_DATA_HOME` is set, the data folder is `$XDG_DATA_HOME/WinRun`. Set `WINRUN_HOME` to use a different data folder. Set `WINRUN_APPLICATIONS_DIR` to change where launchers go.

To reset the Linux app: quit WinRun and delete `~/.local/share/WinRun`. Launchers stay in `~/.local/share/applications`; remove them first with **x** in the Applications tab. To remove the `.deb` install, run `sudo apt remove winrun`; user data stays.

**Linux testing status (this build).** Built and tested on Ubuntu 22.04.5 LTS (x86_64) in a VirtualBox VM with 3 CPUs and 4 GB RAM. The self-test passed with a fresh bottle, from the extracted `.tar.xz`, and from the extracted `.deb`: Wine 11.23 started, the bottle was made, the full DXVK 2.7.1 x64+x86 helpers (d3d8, d3d9, dxgi, d3d11, d3d10core) and the IL2CPP helper were present, the Steam helper was present, 30 fonts were installed, `cmd.exe` and `7zr.exe` ran, the app catalog had 24 apps with icons, the Shared Folder was off by default and mapped and removed a drive, and the Steam login-file backup and restore worked after a simulated reset. `winrun --version` reports 1.4.0.1. The self-test also checked that a new Notepad++ launcher uses the app's own PNG icon instead of the WinRun icon, that a launcher with the old WinRun icon is updated, that appearance and startup settings are saved, and that Start on login adds and removes `~/.config/autostart/winrun.desktop`. The Home tab, the **Settings** dialog, and the **Choose Apps to Install** dialog were viewed in screenshots on Xvfb: the Home tab showed the Steam card, the Shared Folder card with its switch off, and the Settings button, with the Repair card no longer on Home; the Settings dialog showed Appearance (Auto, Light, Dark), Start on login, and Repair; the light and dark styles were both viewed, and the dark theme loaded from a saved setting at startup in the release folder. The Choose Apps dialog showed app cards with icons, Installed badges for 7-Zip and Notepad++, and the Close and Install Selected buttons. In the test window, selecting Dark changed the window to the dark style, and the Start on login switch added and removed the autostart file. With the release code, the catalog installer downloaded and silently installed 7-Zip (7 s) and Notepad++ (9 s) in a fresh bottle, and WinRun found both programs and matched them to their catalog entries. Steam was installed and its sign-in window painted in 1.4.0; in 1.4.0.1 the Steam launch plan uses WineD3D for all Steam starts (the same path that painted the sign-in window before). A real Steam sign-in and a real sign-in across a restart were not tested because the VM has no Steam account; the login-file backup and restore was tested with synthetic Steam files. Only 7-Zip and Notepad++ were installed from the 24-app catalog; the other 22 installers (including the Teams MSIX package) were not run in the VM. DXVK game rendering (Unity, BeamNG.drive, Terraria, Steam games) was not tested on a real GPU in this VM; Minecraft and BeamNG.drive were not run. Test DXVK games on a Linux desktop with a Vulkan 1.3 driver. See `Resources/linux/README-release.txt` for the full test notes.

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

If an app does not start or shows blank text, use the **Repair** card in Settings:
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
5. Copies the game helpers (`GameFixes/x64`, `GameFixes/x86`), the Steam web helper wrapper (`Resources/Steam`) and its license, license files, and test apps into the staging folder.
6. Signs the app locally and runs the bundled self-test with a fresh, isolated bottle. The self-test checks Wine, setup, the x64 and x86 helpers, the Steam web helper fix, the Windows fonts, `cmd.exe`, and `7zr.exe`.
7. Makes `WinRun-1.4.0.1-macOS-universal.zip`, unpacks it, checks the signature and slices, and runs the self-test from the unpacked copy.
8. Makes `WinRun-1.4.0.1-macOS-universal.pkg` with bundle relocation off. Then it checks the payload (including the Steam helper), expands the package, verifies the app's signature, slices, and `/Applications` install location, and runs the self-test from the app in the expanded package.
9. Writes `SHA256SUMS.txt` (and adds `SHA256SUMS-linux.txt` when that file is in `dist/`).

Outputs:

```
dist/WinRun-1.4.0.1-macOS-universal.zip
dist/WinRun-1.4.0.1-macOS-universal.pkg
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
3. Copies the full x64 and x86 DXVK set (`d3d8`, `d3d9`, `dxgi`, `d3d11`, `d3d10core`), checks every file with SHA-256, and copies the robuffer helper and licenses. The staged folder puts Wine in `Wine/`.
4. Copies the Steam web helper wrapper (`Resources/Steam`) and its license/notice, and checks its SHA-256.
5. Builds the 25 Windows-named font files from Liberation and DejaVu and copies their licenses.
6. Copies the Python app, the `winrun` launcher, the icon, the release README, and the test apps.
7. Runs the bundled self-test with a fresh, isolated bottle. The self-test checks Wine, setup, the x64 and x86 helpers, the Steam web helper fix, all 30 Windows fonts, `cmd.exe`, and `7zr.exe`.
8. Makes `WinRun-1.4.0.1-linux-x86_64.tar.xz`, extracts it, checks the full DXVK set and Steam helper, and runs the self-test from the extracted folder.
9. Makes `WinRun-1.4.0.1-linux-amd64.deb` with `/opt/winrun`, `/usr/bin/winrun`, the desktop entry (with Windows MIME types), icons, docs, licenses, and maintainer scripts. Then it checks the payload, extracts the `.deb`, validates the desktop entry, and runs the self-test from the extracted copy.
10. Writes `SHA256SUMS-linux.txt`.

Outputs:

```
dist/WinRun-1.4.0.1-linux-x86_64.tar.xz
dist/WinRun-1.4.0.1-linux-amd64.deb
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
"$APP" --install-steam
"$APP" --run /path/to/TestApps/7-Zip/7zr.exe -- i
"$APP" --run /path/to/TestApps/Notepad++/notepad++.exe
"$APP" --run /path/to/game-folder
```

- Put `--` before arguments for the Windows app.
- If a folder has more than one program, `--run` lists them with their game profile. Give the full path of the `.exe` you want.
- Set `WINRUN_HOME=/some/folder` to use a different data folder.
- Set `WINRUN_APPLICATIONS_DIR=/some/folder` to change where launchers go.
- Set `WINEDEBUG=+err` to get more Wine debug output.
- `--repair` stops open Wine apps in the selected data folder and repairs the Windows environment.
- `--repair-app <file>` checks one app and prints what it did.
- `--install-steam` downloads the Steam installer, installs Steam in the bottle, starts the first client download, and puts the web helper fix in place.

Command-line runs do not show the **Add to Applications?** dialog or the repair dialogs. They belong to the graphical app. `--repair`, `--repair-app`, and `--install-steam` print their results in the terminal.

On Linux, use `winrun` from the `.deb` install, or `./winrun` in the extracted `.tar.xz` folder:

```bash
winrun --help
winrun --version
winrun --arch
winrun --self-test TestApps/7-Zip/7zr.exe
winrun --repair
winrun --repair-app /path/to/App.exe
winrun --install-steam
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
| Game helpers | DXVK 1.10.3 (`d3d11.dll`, `d3d10core.dll`) for both x64 and x86, plus the x64 IL2CPP WinRT robuffer helper. WinRun copies x64 files into the bottle's `system32` and x86 files into `syswow64`. Steam also bundles `Steam/steamwebhelper.exe` (MIT wrapper) and `Steam/steamwebhelper-wrapper.c`. |
| Steam helper | Before Steam starts, WinRun keeps Valve's helper as `steamwebhelper_real.exe`, replaces `steamwebhelper.exe` with the wrapper, turns off `crash_reporter.cfg`, and clears old `htmlcache` lock files. **Install Steam** runs `SteamSetup.exe /S`, then starts Steam once to download the CEF client files. |
| Steam start | `WINEDLLOVERRIDES` includes `d3d11,d3d10core=n,b` (plus `d3d9,dxgi,d3d8=b`, `bcrypt`, `ncrypt`, overlay, and robuffer overrides), `-no-cef-sandbox -cef-single-process -noverifyfiles`, `STEAM_DISABLE_CEF_SANDBOX=1`, and `DXVK_STATE_CACHE_PATH`. |
| Game profiles | macOS DXVK covers Direct3D 11. Unity: `d3d11=n;d3d10core=n`, windowed, `-force-d3d11`, robuffer for 64-bit. BeamNG.drive: DXVK Direct3D 11 and `-gfx dx11`. Steam game: `d3d11,d3d10core=n,b`. Terraria: no DXVK (WineD3D Direct3D 9). Minecraft: no DXVK (OpenGL) and fonts only. |
| Unity start | For 32-bit and 64-bit Unity games: `WINEDLLOVERRIDES=d3d11=n;d3d10core=n` (plus the robuffer override for 64-bit), `-screen-fullscreen 0`, and `-force-d3d11`. DXVK's cache stays in `drive_c/users/Public/WinRun/DXVK`. |
| Windows fonts | WinRun copies 25 macOS font files (Arial family, Arial Unicode, Tahoma, Microsoft Sans Serif, Times New Roman, Courier New, Verdana, Georgia, Trebuchet MS, Comic Sans MS, Impact) and 5 Wine fallback fonts (Tahoma Bold, Marlett, Symbol, Webdings, Wingdings) into `drive_c/windows/Fonts`. It does this during setup, repair, and before a game launch. |
| Repair environment | Stops wineserver, removes bad `DllOverrides` and `Direct3D` sections from `user.reg` (a backup is kept as `user.reg.winrun-backup`), runs `wineboot -u`. If the refresh fails or the bottle files are missing, moves the old bottle to `Bottles/Default-backup-<date>` and runs `wineboot --init`. Then it reinstalls the helpers, installs fonts, updates the Steam helper if Steam is installed, clears DXVK cache files, and marks the bottle prepared. |
| Repair app | Checks the file type, PE kind, and game profile, reports Unity/IL2CPP or the game profile, reinstalls missing helpers and fonts, removes only that app's `*.dxvk-cache` files (in the DXVK cache folder and next to the app), and marks the bottle prepared. |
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
├── SteamSetup.exe          Saved Valve Steam installer (after Install Steam)
├── SteamSession/           Saved Steam sign-in files (after Steam runs)
├── shared-folder.json      Shared folder setting (off by default)
├── settings.json           Appearance and start-on-login settings
├── GeneratedIcons/         Icons WinRun made for launchers
├── Installers/             Downloaded installers from Choose Apps to Install
└── .prepared-11.23-fix3    Environment prepared flag
```

Launchers go in `/Applications` (or `~/Applications`). Inside the bottle, Steam is at `Bottles/Default/drive_c/Program Files (x86)/Steam` and the DXVK cache is at `Bottles/Default/drive_c/users/Public/WinRun/DXVK`.

To reset WinRun: quit it and delete `~/Library/Application Support/WinRun`. Launchers stay in your Applications folder. Remove them first with **x** in the Applications tab if you do not want them. Try **Repair Windows Environment…** first; it keeps installed apps when it can.

On Linux, WinRun keeps data in `~/.local/share/WinRun` (or `$XDG_DATA_HOME/WinRun`; set `WINRUN_HOME` to override). Launchers go to `~/.local/share/applications` (or `$WINRUN_APPLICATIONS_DIR`). The `.deb` installs app files in `/opt/winrun`. See [Linux (Ubuntu) build](#linux-ubuntu-build).

## Project layout

```
Sources/
├── main.swift              Entry point: CLI options or GUI
├── ContentView.swift       Main window, Home/Applications tabs, menus, log sheet, app delegate
├── SettingsView.swift      Settings panel: Appearance, Start on login, Repair
├── AppSettings.swift       Saved settings and the macOS login item
├── AppIconExtractor.swift  Reads the app icon from a Windows .exe for launchers
├── ApplicationsView.swift  Applications tab, rows, and the Add to Applications dialog
├── SetupWizardView.swift   4-step first-run wizard and shared brand icon helper
├── FolderChoiceSheet.swift Picker sheet for folders with several programs
├── AppModel.swift          UI state, recent apps, queues, prompts, tabs, wizard, Rosetta 2, repair actions
├── WineRuntime.swift       Wine paths, bottle, helpers, fonts, game profiles, Steam install and launch, DXVK cache, repair, logging
├── FolderScanner.swift     Folder scan (depth 2) and candidate ranking (with game profile bonus)
├── InstalledApps.swift     Installed app scanner, installer detector, shortcut manager
├── Models.swift            AppEntry, PE inspector, game profiles and detector, ActiveSheet, MainTab, AlertInfo, WineTool, HostInfo
└── CLI.swift               --self-test, --run, --repair, --repair-app, --install-steam, --arch, --version, --help
Resources/
├── Info.plist
├── AppIcon.icns, AppIcon-1024.png
├── README-release.txt      Copied to README.txt in the output zip
├── Steam/
│   ├── steamwebhelper.exe  Built MIT wrapper (x86-64 Windows)
│   ├── steamwebhelper-wrapper.c
│   ├── LICENSE-MIT.txt
│   └── NOTICE.txt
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
    ├── cli.py              --self-test, --run, --repair, --repair-app, --install-steam, --arch, --version, --help
    ├── ui.py               GTK 3 interface: wizard, Home (Steam card), Applications, dialogs, log, tools
    ├── app_model.py        UI state, recent apps, queues, prompts, tabs, wizard, Steam, repair actions
    ├── runtime.py          Wine paths, bottle, helpers, fonts, game profiles, Steam install and launch, DXVK cache, repair, logging
    ├── folder_scanner.py   Folder scan (depth 2) and candidate ranking
    ├── installed_apps.py   Installed app scanner, installer detector, prompt data
    ├── shortcuts.py        .desktop launcher manager and manifest
    └── models.py           AppEntry, PE inspector, game profiles and detector, alert data, WineTool, HostInfo (Vulkan check), formatting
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
- On macOS, DXVK covers Direct3D 11 games (Unity, BeamNG.drive, and Steam games). Terraria uses WineD3D for Direct3D 9. Direct3D 12, OpenGL Core, and newer Vulkan renderers are not covered. 32-bit games need Metal on your Mac.
- The 32-bit fix depends on MoltenVK 1.4.2. Do not replace `WinRun.app/Contents/Resources/Wine/lib/libMoltenVK.dylib` with an older copy.
- Steam and Steam games need an Internet connection. Some games do not run because of anti-cheat, DirectX 12, or missing Windows parts. If a Steam game does not use DXVK when started from Steam, start the game's `.exe` with WinRun instead.
- Windows Minecraft launchers need Java in the bottle; the native Minecraft launcher gives the best result. Minecraft: Bedrock Edition does not run. BeamNG.drive may need extra Wine settings or a fast graphics card. Terraria needs Wine Mono's XNA support (included in the bottle's Wine Mono).
- The font fix copies macOS and Wine fonts into the bottle. Games that draw text with their own embedded font assets, or that need fonts not in the list, may still have missing text.
- If a repair must make a new bottle, the old bottle is kept as a backup, but apps installed in the old bottle do not move to the new bottle. Install those apps again.
- Installed Windows Apps covers the usual program folders and the bottle's registry uninstall entries. Portable apps and apps with no entry in those places do not show in the list. Run them with **Choose File…** or **Choose Folder…**. They still get the Add to Applications prompt.
- If an installer keeps working more than about 25 seconds after its launcher exits, or installs silently outside the usual folders and registry, the new app may need **Refresh** in the Applications tab.
- The Add to Applications dialog shows in the graphical app only. It asks about normal `.exe` runs and about new apps found after an installer or batch program exits. Installers and `.msi`, `.bat`, and `.cmd` files do not get a prompt for themselves.
- A launcher points to the current location of `WinRun.app`. If you move `WinRun.app` later, remove the launcher in the Applications tab and add the program again.
- On Linux, the build is for x86_64 only (no ARM64 build). Wine does not run every Windows app. DXVK 2.7.1 needs Vulkan 1.3 with `VK_KHR_maintenance5`, or Vulkan 1.4; software rendering (lavapipe) is slow. On Wayland, Wine windows use XWayland. A `.desktop` launcher points to the WinRun folder that made it; if you move an extracted `.tar.xz` folder, remove the launcher and add the program again. The `.deb` install stays in `/opt/winrun`. See [Linux (Ubuntu) build](#linux-ubuntu-build).

**Testing status.** WinRun is built and tested on an Intel Mac with macOS 13.7.8. The `arm64` slice and the Rosetta 2 path are built and checked with `lipo`, but were not run on Apple silicon hardware. The WinRun window was not viewed on the build Mac; its logic was checked with command-line tests, a test harness, and live logs. For 1.4.0.1, the `.pkg` was checked with `pkgutil` and its expanded app passed the self-test; a full `.pkg` install and upgrades over an older WinRun version were not tested in this release. The self-test passed with a fresh bottle, from the unzipped app, and from the expanded `.pkg`: Wine 11.23, DXVK 1.10.3 for 64-bit and 32-bit apps, the Steam web helper wrapper, the main Windows fonts, `cmd.exe`, `7zr.exe`, the 24-app catalog with icons, the Shared Folder off-by-default mapping test, the Steam login-file backup and restore test, the app-icon launcher check (a Notepad++ test launcher got an `.icns` icon that is not the WinRun icon), the settings data check (appearance and start on login encode and decode), and the Start on login check (adds and removes `com.winrun.launcher.plist` in a test LaunchAgents folder) were checked. The Mac WinRun window and Settings panel were not viewed in this build; check the Settings button, Appearance (Auto, Light, Dark), and Start on login on screen. `--repair-app` passed on test files for BeamNG.drive, Terraria, Minecraft, a Steam game, and Steam. In 1.4.0.1, `--install-steam` was run on the Mac: WinRun downloaded `SteamSetup.exe` (2.4 MB), installed Steam in the bottle, and downloaded the Steam client files; Steam updated itself to `bin/cef/cef.win64`, and WinRun put the web helper wrapper in `cef.win7x64` and `cef.win64`. Steam then started with WineD3D and the wrapper ran `steamwebhelper_real.exe` with `--disable-gpu --single-process`. Steam's log says `STARTUP login window painted at +30610ms after launch`, the "Sign in to" window (700x440) appeared, and Steam stayed open. Sign-in was not completed because the test Mac has no Steam account, so a real sign-in across a restart was not tested; the login-file backup and restore was tested with synthetic Steam files. On the Mac, 7-Zip installed from the catalog in 16 s and WinRun found it; the other 23 catalog apps were not installed on the Mac. The Shared Folder stayed off by default, mapped a test folder to drive W:, and removed the link when turned off. The other catalog installers (including the Teams MSIX package) may need changes; test them on a Mac before you rely on them. Rolling Sky Remake 1.3.0r (32-bit Unity) and Infinity Innovation Engine 2.7.2f1 (64-bit Unity) made a Direct3D 11 device and stayed open in the 1.3.0 test; the IIE window was not viewed, so its text should be checked on screen. For the Linux build, see the testing status in [Linux (Ubuntu) build](#linux-ubuntu-build).

## Troubleshooting

**Wine stops working, or "The Windows environment did not start".**
Click **Repair Windows Environment…** in Settings. WinRun stops open Windows apps, removes bad Wine overrides, refreshes the bottle, puts back the graphics helpers and fonts, and clears the graphics cache. If the bottle is too broken, WinRun keeps it as `Bottles/Default-backup-<date>` and makes a new bottle. If it still fails, open **Log** and read the last lines. As a last step, quit WinRun and delete `~/Library/Application Support/WinRun`.

**A game shows blank text or blank button labels.**
Click **Repair App…** in Settings and choose the game's `.exe`. WinRun installs the Windows fonts and checks the Unity helpers. Then run the game again. If the text is still blank, the game may use its own font assets or a font that is not in the list. Open **Log** and read the last lines.

**Rolling Sky Remake or another 32-bit Unity game shows "Failed to initialize graphics".**
Use WinRun 1.4.0.1. Click **Repair App…** and choose the game's `.exe`. Check that the `.exe`, `UnityPlayer.dll`, and the `*_Data` folder are together. Your Mac needs Metal. Open **Log** and look for the DXVK and D3D11 lines.

**Steam shows a black window or does not load.**
Click **Repair Windows Environment…** in Settings. This puts the Steam web helper fix back if Steam is installed, clears old browser lock files, and updates the game helpers. Then click **Open Steam**. Open **Log** and look for "Updated the Steam web helper". If Steam did not finish its first download, open Steam again to continue. Set `WINRUN_STEAM_BOOTSTRAP_TIMEOUT=900` for a longer first download.

**A Steam game does not start or has no picture.**
Start the game's `.exe` with WinRun (**Choose File…** or **Open With**). WinRun sees the Steam API files in the game folder and turns on DXVK. Check the log for "Steam game detected". If the game needs DirectX 12 or a kernel anti-cheat driver, it may not run. On Linux, check `winrun --arch` for the Vulkan requirement.

**A BeamNG.drive or Terraria game does not start.**
Click **Repair App…** and choose the game's `.exe`. BeamNG.drive starts with DXVK Direct3D 11 and `-gfx dx11`. Terraria uses Direct3D 9: DXVK on Linux, WineD3D on macOS. Look at **Log** for the game profile line and the last Wine messages.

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
| Steam web helper wrapper (notpop/steam-on-m1-wine) | current `main` | MIT | https://github.com/notpop/steam-on-m1-wine |
| DXVK (Linux release) | 2.7.1 | zlib/libpng | https://github.com/doitsujin/dxvk |
| Liberation Fonts (Linux Windows-named fonts) | 2.1.5 | SIL OFL-1.1 | https://github.com/liberationfonts/liberation-fonts |
| DejaVu Fonts (Linux Windows-named fonts) | 2.37 | Bitstream Vera / DejaVu | https://dejavu-fonts.github.io |

DXVK's license text is in `Resources/GameFixes/LICENSE-DXVK.txt`. MoltenVK's license text is in `Resources/GameFixes/LICENSE-MoltenVK.txt`. The helper and MoltenVK notice with SHA-256 sums is in `Resources/GameFixes/NOTICE.txt`. The Steam wrapper license and notice are in `Resources/Steam/LICENSE-MIT.txt` and `Resources/Steam/NOTICE.txt`. The Linux notices and font licenses are in `Resources/linux/NOTICE.txt`, `GameFixes/LICENSE-DXVK.txt`, `Fonts/LICENSE-Liberation.txt`, and `Fonts/LICENSE-DejaVu.txt` (or under `/usr/share/doc/winrun/` in the `.deb`).

WinRun is not affiliated with WineHQ, CodeWeavers, DXVK, Khronos, Valve, Liberation Fonts, DejaVu Fonts, Notepad++, or 7-Zip.

## License

WinRun's own code has no license file in this repository yet. Until a `LICENSE` file is added, the code has no open-source license. The bundled third-party components keep their own licenses; see [Third-party software](#third-party-software).
