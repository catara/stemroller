# StemRoller Fork — CLI Execution & Auto-Load `.ogg`

**Authors:** catara & gemini  
**Upstream Repository:** `stemrollerapp/stemroller` (Base `v3.1.1`)

---

## Purpose of Fork
The upstream StemRoller application is designed around a manual GUI workflow (searching YouTube or dragging files into the window). The purpose of this fork is to extend StemRoller for automated and external-tool pipelines (such as karaoke/charting workflows like UltraStar) by adding:

1. **CLI Execution Support:** Allow launching and triggering stem separation directly from the command line without manual UI interaction.
2. **Automatic Opening with `.ogg` Loaded:** Support passing a local `.ogg` audio file path via CLI arguments (or macOS file-open events) so StemRoller launches with the `.ogg` track automatically loaded and queued/ready for splitting.

---

## Build & Setup Instructions
A fully commented automation script (`build-mac.sh`) is included in the root directory.

### Quick Run
```bash
chmod +x build-mac.sh
./build-mac.sh
```

### Manual Steps Summary
1. **Install Node.js:** `brew install node`
2. **Install Dependencies:** `npm i -D`
3. **Fetch Audio Binaries (Demucs, FFmpeg, yt-dlp):** `npm run download-third-party-apps`
4. **Build macOS Bundle:** `npm run build:mac`
5. **Clear Local Quarantine Flag:** `xattr -cr dist/mac/StemRoller.app`

---

## Version Control & Changelog

| Version | Date | Author(s) | Summary of Changes |
| :--- | :--- | :--- | :--- |
| `v3.1.1-fork.1` | 2026-12-07 | catara & gemini | Initial macOS build baseline verified; added commented `build-mac.sh` setup/build script and `FORK_NOTES.md` documentation. |
| *(Planned)* `v3.1.1-fork.2` | TBD | catara & gemini | Parse CLI arguments in Electron `main-src` (`process.argv` / `open-file` event) to accept an input `.ogg` file path. |
| *(Planned)* `v3.1.1-fork.3` | TBD | catara & gemini | Expose IPC bridge to `renderer-src` to auto-load the passed `.ogg` file into the StemRoller queue on startup. |
