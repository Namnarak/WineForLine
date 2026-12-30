# WineForLine

Wine 11.23 Staging with fixes for the official Windows LINE client. LINE's binaries are not modified.
This is a draft: nothing has been released. Patches 0004 to 0006 pass the helper's tests; LINE has only been
run up to its sign-in screen on this build.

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

## Use with LINE Linux Helper

```bash
LINE_HELPER_RUNNER_DIR="$PWD/result" line-linux launch
```

This works with an `install.sh` install; the Nix package of the helper sets its own runner. The helper
replaces its downloaded runner with a link to `result` and keeps using it until you delete
`~/.local/share/line-linux-helper/runners/wine-11.23-staging-amd64-wow64`, which makes it download the stock one again.

## License

LGPL-2.1-or-later, the same as Wine. See `COPYING.LIB`.
