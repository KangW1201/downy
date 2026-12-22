# Contributing to Downy

Bug reports, fixes and docs are welcome. Issues labelled [good first issue](https://github.com/konik-yt/downy/labels/good%20first%20issue) name the files to change and how to check the result. For a larger feature, open an issue or a [discussion](https://github.com/konik-yt/downy/discussions) first, so nobody builds something that won't be merged.

## Set up

You need Windows 10 or 11, Git and Node.js 22.2 or later. Videos also need `yt-dlp` and `ffmpeg`, which Downy offers to install when it starts.

```
git clone https://github.com/konik-yt/downy
cd downy/app
npm install
npm start
```

Run from source, Downy uses the same settings folder and port as an installed copy. To keep the two apart, set these in PowerShell before `npm start`:

```powershell
$env:DOWNY_USER_DATA = "$env:TEMP\downy-dev"
$env:DOWNY_PORT = "9700"
npm start
```

The Chrome extension only talks to port 9614, so quit the installed Downy and leave `DOWNY_PORT` unset when you work on the extension.

## Where things are

| Folder | What it holds |
| --- | --- |
| `app/src/main` | The Electron main process: the downloader (`segmented.js`), the queue (`manager.js`), the local API (`server.js`) |
| `app/src/renderer` | The windows, in plain HTML, CSS and JavaScript with no build step |
| `app/src/cli` | The `downy` command |
| `app/test` | Tests, run with Node's own test runner |
| `extension` | The Chrome extension |
| `formal` | The TLA+ model of the download queue |
| `site` | The website |

The README's "How the downloader works" section explains the segments and the resume logic.

## Before you open a pull request

Run these in `app`. GitHub runs them too, and both must pass.

```
npm run lint
npm test
```

- Add a test for a bug you fix or behavior you add.
- If you change how downloads move between queued, running, paused and done in `manager.js`, update `formal/JobLifecycle.tla` and run `bash formal/check.sh`. It needs Java.
- If a change shows in a window, add a screenshot to the pull request.
- Keep one topic per pull request, and say in the description what changes for the user.
- Add a line under an Unreleased heading in `CHANGELOG.md` when users will notice the change.

By contributing, you agree that your work is released under the [MIT license](LICENSE).
