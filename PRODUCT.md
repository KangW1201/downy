# Product

<!-- impeccable:product-schema 1 -->

## Platform

web

## Stack

Zero-build static HTML, CSS, and vanilla JS in `site/` deployed to GitHub Pages via GitHub Actions.

## Users

Windows desktop users and power downloaders who want fast, resilient, IDM-style multi-connection downloads and effortless video, playlist, clip, and archive capture from Chrome without bloated subscription software.

## Product Purpose

Downy is an open-source Windows download manager (Electron desktop app + bundled Chrome extension) that accelerates downloads over multiple connections, survives crashes and restarts with 1-second disk checkpoints, takes over Chrome downloads with signed-in cookies, and handles videos, clips, subtitles, playlists, and selective ZIP extraction in one calm desktop window. The website introduces Downy, proves how its segmented engine works, walks through setup, and directs visitors to the latest Windows installer on GitHub Releases.

## Positioning

Unlike browser download bars or closed-source shareware managers, Downy combines true 8-connection HTTP Range splitting with live work stealing (idle connections split the largest remaining segment so one slow lane never stalls the finish), crash-proof 1-second checkpointing, TLA+ model-checked queue lifecycle guarantees, selective remote ZIP extraction via central-directory Range reads, keyframe-accurate video trimming without re-encoding, and seamless Chrome cookie handover inside a fast, free, open-source Windows app.

## Operating Context

- Desktop app runs on Windows (Electron 45, NSIS installer `Downy-Setup-<version>.exe` published via GitHub Releases at `https://github.com/konik-yt/downy/releases/latest`).
- Bundled Chrome extension connects to Downy's local tokenized HTTP API on `127.0.0.1:9614`, hands over Chrome downloads, adds a "Download this video" overlay on YouTube and yt-dlp-supported sites, and offers a one-click page link grabber.
- Dependencies (`yt-dlp`, `ffmpeg`, `Deno`) are detected and auto-installed via `winget` on first launch; `yt-dlp` auto-upgrades daily when installed via `winget`.
- Lives in the Windows system tray, supports start-with-Windows, auto-updates via `electron-updater`, and organizes finished files cleanly (`Downloads\`, `YouTube\<format>\`, `Videos\<format>\`).

## Capabilities and Constraints

- Segmented HTTP downloader (`app/src/main/segmented.js`): 8 connections default, up to 10 MB Range requests per chunk, live work stealing down to 1 MB halves, 8 retries with exponential backoff up to 15 s (429/5xx), automatic expired-link refresh (403/410), 1-second progress persistence to disk, single-connection fallback when Range is unsupported.
- Shared global + per-download token-bucket speed limits applied live (including `yt-dlp` fragment threads).
- Scheduler: once or daily start time, optional stop time (pauses unfinished downloads keeping progress), optional sleep/shutdown Windows with cancellable 60-second countdown, survives restarts.
- Video & media: yt-dlp format discovery with Downy's own segmented HTTP downloader and ffmpeg merge/MP3/M4A conversion; visual filmstrip clip trimmer fetching only covering byte fragments; soft-embedded or `.srt` subtitles; YouTube playlists & channels (`--flat-playlist`, sequential batch); multi-URL paste or `.txt` drop picker; page link grabber categorized by file type.
- Selective ZIP downloads: reads central directory from the end of a remote ZIP via Range requests, renders a file tree, fetches only selected byte ranges, verifies size and CRC32, guards against path traversal and Windows device names.
- Duplicate detection (by URL, name+size, or YouTube ID) with amber warning before redownloading; Ctrl+F search over Finished list.
- Formal verification: TLA+ & TLC model-checking of the download queue lifecycle in `formal/`.
- Constraint: Windows-only desktop installer (unsigned exe; Windows SmartScreen requires "More info" -> "Run anyway"); Chrome extension must be loaded unpacked via Developer mode from Downy's managed copy.

## Brand Commitments

- Name: Downy.
- Visual world: Extends Downy's existing Nyx pixel-sky desktop identity (`app/src/renderer/theme.css`, `sky.png` pixel aurora over a 4px pixel grid, pixel-mosaic download arrow `icon.png`, Original / Ice / Rose themes, glass-over-sky surfaces, segmented progress bars, and physical motion cues from `motion.js`).
- Voice: Direct, plainspoken, honest engineering prose matching `README.md` (no hype, no fabricated stats or testimonials).
- Attribution: Credit Deepu (`@Deepusleepy`) for the Nyx pixel sky background, grid, and glass styles from T3 Code.

## Evidence on Hand

- `README.md`: Complete verified feature documentation, architecture breakdown, build instructions, and credits.
- `app/package.json`: Current version (`3.4.1`), repository (`konik-yt/downy`), Electron/dependency stack.
- `app/src/renderer/theme.css`, `styles.css`, `motion.js`, `icons.js`: Canonical visual tokens, Nyx sky system, three themes, and motion curves.
- `app/src/renderer/assets/sky.png` & `icon.png`: Official pixel-sky aurora artwork and pixel-mosaic app icon.
- `docs/setup/*.webp` (7 animated clips): Real recorded installation and first-run walkthroughs (`download.webp`, `install.webp`, `first-start.webp`, `chrome-extensions.webp`, `load-unpacked.webp`, `connected.webp`, `try-it.webp`).
- No third-party press quotes, user testimonials, or synthetic benchmark numbers exist; do not fabricate them.

## Product Principles

1. Show the real mechanics — let visitors see segmented splitting, work stealing, trimming, and selective ZIP reads in action instead of abstract claims.
2. Match the desktop app's calm, nocturnal precision — the website should feel like opening Downy itself, including live Original / Ice / Rose theming.
3. Be upfront about Windows realities — SmartScreen warning, unpacked Chrome extension setup, and winget tool installation belong clearly in the walkthrough, not hidden in fine print.
4. Keep motion purposeful and respectful — animate to explain data flow and user actions, pause offscreen loops, and honor `prefers-reduced-motion`.
