# lightpanda

Mirror of the macOS binaries of [Lightpanda](https://github.com/lightpanda-io/browser),
the headless browser for AI and automation.

Lightpanda is licensed under AGPL-3.0. See `LICENSE-lightpanda.txt`.
Source code: https://github.com/lightpanda-io/browser/tree/1.0.9

## Files

| Mac | File | Image tag |
|---|---|---|
| Apple Silicon (arm64) | `1.0.9/lightpanda-aarch64-macos` | `1.0.9-mac` |
| Intel (x86_64) | `1.0.9/lightpanda-x86_64-macos` | `1.0.9-mac-x64` |

Each tag also has a `latest-...` form, for example `latest-mac`.
The SHA-256 values in `1.0.9/SHA256SUMS` come from the official release.

Each file is one program. It needs no installer.

## Way 1: git pull

The files are smaller than 100 MB, so git stores them whole. No merge step is needed.

```sh
git clone https://github.com/aston668334/lightpanda.git   # or: git pull
cd lightpanda/1.0.9
shasum -a 256 -c SHA256SUMS
```

## Way 2: docker pull

Each image holds only one binary. It needs no login.

```sh
docker pull ghcr.io/aston668334/lightpanda:1.0.9-mac
id=$(docker create ghcr.io/aston668334/lightpanda:1.0.9-mac x)
docker cp "$id":/lightpanda-aarch64-macos .
docker rm "$id"
```

## Way 3: Release

Download the files from the Releases page.

## Run it on a Mac

```sh
chmod +x lightpanda-aarch64-macos
xattr -d com.apple.quarantine lightpanda-aarch64-macos 2>/dev/null || true
./lightpanda-aarch64-macos serve --host 127.0.0.1 --port 9222
```

`xattr` removes the download quarantine flag, so macOS lets the program start.

## New version

1. Add a new folder with the binaries and the official `SHA256SUMS`.
2. Run **Build images** with the new tag.
3. Run **Verify** with the new tag.
