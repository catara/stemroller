# StemRoller Fork — CLI Execution & Auto-Load `.ogg`

**Authors:** catara & gemini  
**Upstream Repository:** `stemrollerapp/stemroller` (Base `v3.1.1`)

---

## Purpose of Fork
The upstream StemRoller application is designed around a manual GUI workflow (searching YouTube or dragging files into the window). The purpose of this fork is to extend StemRoller for automated and external-tool pipelines (such as karaoke/charting workflows like UltraStar) by adding:

1. **CLI Execution Support:** Allow launching and triggering stem separation directly from the command line without manual UI interaction.
2. **Automatic Opening with `.ogg` Loaded:** Support passing a local `.ogg` audio file path via CLI arguments (or macOS `open-file` events) so StemRoller launches with the `.ogg` track automatically loaded and queued for splitting.

---

## Modified Files Overview
* `build-mac.sh` — Commented macOS setup, dependency check, binary verification, build, and Gatekeeper bypass script.
* `FORK_NOTES.md` — Fork purpose, CLI usage instructions, modified file map, and version history.
* `main-src/main.js` — Parses CLI audio arguments (`process.argv`), handles `second-instance` and macOS `open-file` events.
* `main-src/preload.cjs` — Exposes `getPendingOpenFiles` and `setOpenLocalFileHandler` over Electron's `contextBridge`.
* `renderer-src/routes/+page.svelte` — Automatically queues incoming `.ogg`/local audio files into `handleFileSelected` on mount.
* `download-third-party-apps.js` — Replaces dead `evermeet.cx` URL with local Homebrew `ffmpeg`/`ffprobe` provisioning and uses native macOS `ditto` extraction.

---

## CLI Usage (macOS)

### Direct Binary Execution
```bash
./dist/mac/StemRoller.app/Contents/MacOS/StemRoller "/path/to/song.ogg"
```

### Via macOS `open` Command
```bash
open -a /Applications/StemRoller.app "/path/to/song.ogg"
```
*(If StemRoller is already running, passing a new `.ogg` file focuses the window and automatically appends the track to the active split queue).*

---

## Build & Setup Instructions
A fully commented automation script (`build-mac.sh`) is included in the root directory.

### Quick Run
```bash
chmod +x build-mac.sh
./build-mac.sh
```

---

## Version Control & Changelog

| Version | Date | Author(s) | Summary of Changes |
| :--- | :--- | :--- | :--- |
| `v3.1.1-fork.1` | 2026-12-07 | catara & gemini | Initial macOS build baseline verified; added commented `build-mac.sh` setup/build script and `FORK_NOTES.md` documentation. |
| `v3.1.1-fork.2` | 2026-12-07 | catara & gemini | Added CLI argument parsing (`process.argv`), `second-instance` forwarding, macOS `open-file` listener, IPC bridge in `preload.cjs`, and auto-load/split trigger in `+page.svelte` for `.ogg` and local audio files. |
| `v3.1.1-fork.3` | 2026-12-07 | catara & gemini | Replaced dead `evermeet.cx` FFmpeg download in `download-third-party-apps.js` with Homebrew `ffmpeg`/`ffprobe` provisioning into `mac-extra-files/ThirdPartyApps/ffmpeg/bin/` and updated `build-mac.sh`. |
| `v3.1.1-fork.4` | 2026-12-07 | catara & gemini | Updated `build-mac.sh` to verify extracted `demucs-cxfreeze`, `yt-dlp`, and `deno` executables before skipping `download-third-party-apps`. |
| `v3.1.1-fork.5` | 2026-12-07 | catara & gemini | Switched macOS `.zip` extraction in `download-third-party-apps.js` to native `ditto -xk` (fixing `extract-zip` truncation on Node 26) and added inline author comments across all modified source files. |

| `v3.1.1-fork.6` | 2026-12-07 | catara & gemini | Removed unused `electron-connect` devDependency (eliminating critical lodash advisory) and applied non-breaking security overrides (`ws`, `cookie`, `tar`) in `package.json`. |

| `v3.1.1-fork.6` | 2026-12-07 | catara & gemini | Removed unused `electron-connect` devDependency (eliminating critical lodash advisory) and applied non-breaking security overrides (`ws`, `cookie`, `tar`) in `package.json`. |
