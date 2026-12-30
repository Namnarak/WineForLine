# WineForLine

Wine 11.23 Staging with fixes for the official Windows LINE client. LINE's binaries are not modified.
This is a draft: nothing has been released. Patches 0004 to 0006 pass the helper's tests; LINE has only been
checked up to its sign-in screen.

| Patch | Fixes |
| --- | --- |
| 0001 | A window maximized on a secondary monitor jumps to the primary one |
| 0002 | Window placement is restored against the wrong monitor |
| 0003 | Drag and resize under KWin |
| 0004 | Color emoji draw as blank space |
| 0005 | The photo viewer, call window and updater do not open ([Wine bug 61040](https://bugs.winehq.org/show_bug.cgi?id=61040)) |
| 0006 | A stray `Zone.Identifier` file appears next to each download |

0001 comes from [edemir206/wine-kwin-multimonitor-fix](https://github.com/edemir206/wine-kwin-multimonitor-fix); 0003 is rebased from the same project.

## Build

With Nix (not relocatable to hosts without Nix):

```bash
nix build
```

Relocatable tarball, on Ubuntu 24.04 with the packages listed in `.github/workflows/build.yml`:

```bash
./build.sh
```

The same build runs on GitHub Actions: start the `build` workflow and download its `wineforline` artifact.

## Use with LINE Linux Helper

You need the helper from its `main` branch ([#26](https://github.com/Namnarak/line-linux-helper/pull/26),
not yet released). LINE refuses unsigned Wine DLLs (`NO_SIGNATURE`), and that version re-signs them at launch
when the Wine build changes.

With an `install.sh` install, point `repair` at the unpacked tarball or at `result`, then launch:

```bash
LINE_HELPER_RUNNER_DIR="$PWD/result" line-linux repair
```

```bash
line-linux launch
```

The Nix package of the helper sets its own runner and ignores this variable. `repair` replaces the downloaded
runner with a link to your build. To go back to the stock runner, delete
`~/.local/share/line-linux-helper/runners/wine-11.23-staging-amd64-wow64` and run `line-linux repair` again.

## License

LGPL-2.1-or-later, the same as Wine. See `COPYING.LIB`.
