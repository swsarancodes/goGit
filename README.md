# goGit

goGit is a native desktop Git client for macOS, Linux and Windows. Stage individual lines, review diffs, browse history and manage branches or worktrees. Choose from five palettes in **Settings → Appearance**, including Orange Light and Orange Dark.

## Download goGit 0.1.0

Install Git and make sure `git --version` works. The commands below download the release into a temporary or per-user directory. You can also download the archives and their SHA-256 checksums from the [release page](https://github.com/swsarancodes/goGit/releases/tag/v0.1.0).

### macOS · Apple silicon

```sh
tmp=$(mktemp -d)
curl -fL https://github.com/swsarancodes/goGit/releases/download/v0.1.0/gogit-macos-arm64.zip -o "$tmp/goGit.zip" &&
mkdir -p "$HOME/Applications" &&
ditto -x -k "$tmp/goGit.zip" "$HOME/Applications" &&
open "$HOME/Applications/goGit.app"
```

The app is ad-hoc signed. If Gatekeeper requires a review, open **System Settings → Privacy & Security** after the first launch attempt. Intel Mac users can build from source with Cargo below.

### Linux · x86-64

The packaged binary targets Ubuntu 24.04 and compatible desktop distributions. It requires a graphical session and a Vulkan-capable graphics driver. On Ubuntu 24.04, install the runtime libraries first.

```sh
sudo apt-get install git libgtk-3-0t64 libasound2t64 libdbus-1-3 libfontconfig1 libudev1 libxkbcommon0 libwayland-client0 libvulkan1
tmp=$(mktemp -d)
curl -fL https://github.com/swsarancodes/goGit/releases/download/v0.1.0/gogit-linux-x86_64.tar.gz -o "$tmp/goGit.tar.gz" &&
tar -xzf "$tmp/goGit.tar.gz" -C "$tmp" &&
install -Dm755 "$tmp/gogit" "$HOME/.local/bin/gogit" &&
"$HOME/.local/bin/gogit"
```

### Windows · x64

Run in PowerShell with [Git for Windows](https://git-scm.com/downloads/win) installed.

```powershell
$zip = Join-Path $env:TEMP 'gogit-windows-x86_64.zip'
$app = Join-Path $env:LOCALAPPDATA 'Programs\goGit'
Invoke-WebRequest 'https://github.com/swsarancodes/goGit/releases/download/v0.1.0/gogit-windows-x86_64.zip' -OutFile $zip -ErrorAction Stop
Expand-Archive -LiteralPath $zip -DestinationPath $app -Force -ErrorAction Stop
& (Join-Path $app 'gogit.exe')
```

## Install from source with Cargo

Install [stable Rust](https://rustup.rs/) and the native build tools for your platform.

- **macOS** — Install the Xcode Command Line Tools with `xcode-select --install`.
- **Windows** — Install Visual Studio Build Tools with **Desktop development with C++** and a Windows SDK. Use the stable MSVC Rust toolchain.
- **Ubuntu 24.04** — Install the build dependencies with the command below.

```sh
sudo apt-get install build-essential cmake clang git pkg-config libasound2-dev libdbus-1-dev libfontconfig1-dev libgtk-3-dev libudev-dev libxkbcommon-dev libwayland-dev
```

On any of the three platforms, install the tagged source with Cargo, then run goGit from your repository directory.

```sh
cargo install --locked --git https://github.com/swsarancodes/goGit.git --tag v0.1.0 gogit
gogit .
```

Cargo fetches the pinned Rune UI dependencies from GitHub. This release is distributed through GitHub. A crates.io release would require registry-compatible versions of the Git engine, Rune libraries and their patched dependencies.

## Build a local checkout

```sh
git clone https://github.com/swsarancodes/goGit.git
cd goGit
cargo run --locked --release -p gogit
```

On macOS, `./scripts/package-macos.sh` builds the Finder app at `target/release/goGit.app`.

## Credits and license

goGit is based on [Graft](https://github.com/anomalyco/graft) by Anomaly and uses [Rune](https://github.com/anomalyco/rune). The upstream MIT copyright and permission notice is in [LICENSE](LICENSE).
