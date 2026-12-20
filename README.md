# Sound Garden

QuietByte’s offline, teacher-led phonics app opens in the default web browser.
Teach **s, a, t, i, p, n** with illustrated stories, picture recognition,
animated handwriting, blending, segmenting and six printable worksheets.
No account, server or internet connection is needed for the downloaded HTML.

## Lesson previews and screenshots

![A sock in the sun](docs/s.svg)
![An ant and an apple](docs/a.svg)

These are scenes exported directly from the app. Each successful Actions test
job captures the Story and Find screens at 1280 × 720 in the screenshots artifact.

## Try a lesson

Open src/index.html in a recent browser. Start with Story and read aloud.
Select Find to sort pictures and Write to demonstrate strokes. The first two
lessons use oral games. From t onwards the word bank uses introduced letters.
Open Guide before projecting to check the dictation order. Use the arrow keys,
Page Up or Page Down to change activities. For worksheet task 3, dictate the
first word in the list. Print on A4 portrait paper.

Where storage is available the browser saves one bookmark per location and
profile. A changed package path can reset it. There are no pupil records,
recorded voices, cloud authentication or synchronisation in this edition.

## Installation

Open the HTML directly, or choose a package from
[Releases](https://github.com/quietbytehq/sound-garden/releases) when available.
Compare downloads against SHA256SUMS. All packages launch the local lesson
in the default browser. A graphical desktop is required.

- **Snap** — Once registered and released, run `sudo snap install sound-garden --edge`
  and launch with `snap run sound-garden`. Edge is a development channel.
- **AppImage** — On x86-64 Linux, make the downloaded AppImage executable
  and launch it. FUSE and xdg-open are required. It copies the page to the
  user's local data directory so it remains available after unmounting.
- **Debian or Ubuntu** — In a directory containing one downloaded version,
  run `sudo apt install ./sound-garden-*-all.deb`, then `sound-garden`.
- **Windows** — Run the per-user Windows installer and select Sound Garden
  in Start. The build is unsigned. Use the HTML if local policy blocks installers.

## Build from source

Open a terminal in the repository root. No npm packages are used. Node.js 22
runs the source checks using only built-in modules.

- Quick check on any platform with Node.js — `node tests/check.cjs`.
- Linux with Bash, Node.js and dpkg — `./build.sh` tests the lesson data,
  exports the previews, packages the HTML and builds and checks the deb in dist.
- For AppImage, install appimagetool on PATH and run `./build.sh --appimage`.
- For Snap, use Snapcraft with a supported build provider and run `snapcraft pack`.
- On Windows with Inno Setup 6 installed, run in PowerShell

```powershell
$env:GARDEN_VERSION = (Get-Content VERSION -Raw).Trim()
& "${env:ProgramFiles(x86)}\Inno Setup 6\ISCC.exe" packaging\windows.iss
```

## Maintainer checklist

Main builds and tests. For each new installable build, run
`./version.sh X.Y.Z` on Linux with a higher semantic version. This updates
VERSION and snapcraft.yaml. Other packages read VERSION. Commit the changes,
then tag that commit with v followed by the matching version. A version mismatch
blocks tag builds. Never commit generated packages.

Before any tag, configure the **snap-edge** environment with a required reviewer
and restrict deployments to release tags. Set the Actions secret
**SNAPCRAFT_STORE_CREDENTIALS** to a scoped publishing credential. The owner
must first secure the Snap name. Approve the edge job only after checking the
Store has no revision awaiting review. If one is pending, leave the job waiting.
Concurrency serialises jobs but cannot check external review status.

Tag jobs package Linux and Windows, publish release assets with checksums,
then upload the snap to edge after approval. No automatic stable promotion.

## License

Apache-2.0. See [LICENSE](LICENSE) and [NOTICE](NOTICE).
