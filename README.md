# goGit

goGit is a native desktop Git client for macOS, Linux and Windows. Stage individual lines, review diffs, browse history and manage branches or worktrees. Choose from five palettes in **Settings → Appearance**, including Orange Light and Orange Dark.

## Download goGit 0.1.0

You can run goGit without a developer account. Install Git and check `git --version` first. Each command below downloads the archive and verifies its SHA-256 against the manifest on the [official release page](https://github.com/swsarancodes/goGit/releases/tag/v0.1.0).

### macOS · Apple silicon

Paste into Terminal to install in your Applications folder. The build is ad-hoc signed. Intel Mac users can use the Cargo instructions below.

```sh
(
  set -eu
  base=https://github.com/swsarancodes/goGit/releases/download/v0.1.0
  archive=gogit-macos-arm64.zip
  tmp=$(mktemp -d)
  trap 'rm -rf "$tmp"' EXIT
  cd "$tmp"
  curl -fLO "$base/$archive"
  curl -fLO "$base/SHA256SUMS"
  grep -E '^[0-9a-f]{64}  gogit-macos-arm64[.]zip$' SHA256SUMS > archive.sha256
  shasum -a 256 -c archive.sha256
  ditto -x -k "$archive" .
  codesign --verify --deep --strict goGit.app
  mkdir -p "$HOME/Applications"
  ditto goGit.app "$HOME/Applications/goGit.app"
  codesign --verify --deep --strict "$HOME/Applications/goGit.app"
  open "$HOME/Applications/goGit.app"
)
```

**If macOS asks for developer verification**, try opening the app once, then use **System Settings → Privacy & Security → Open Anyway**. For the copy you verified above, you can also remove its download quarantine attribute in Terminal. A managed Mac may require administrator approval. [Apple’s per-app approval instructions](https://support.apple.com/en-us/102445)

```sh
(
  set -eu
  app="$HOME/Applications/goGit.app"
  codesign --verify --deep --strict "$app"
  if xattr -p com.apple.quarantine "$app" >/dev/null 2>&1; then
    xattr -d com.apple.quarantine "$app"
  fi
  open "$app"
)
```

### Linux · x86-64

The binary targets Ubuntu 24.04 and compatible desktops with a graphical session and a Vulkan-capable driver. On Ubuntu 24.04, install the runtime libraries first.

```sh
sudo apt-get install git libgtk-3-0t64 libasound2t64 libdbus-1-3 libfontconfig1 libudev1 libxkbcommon0 libwayland-client0 libvulkan1
```

```sh
(
  set -eu
  base=https://github.com/swsarancodes/goGit/releases/download/v0.1.0
  archive=gogit-linux-x86_64.tar.gz
  tmp=$(mktemp -d)
  trap 'rm -rf "$tmp"' EXIT
  cd "$tmp"
  curl -fLO "$base/$archive"
  curl -fLO "$base/SHA256SUMS"
  grep -E '^[0-9a-f]{64}  gogit-linux-x86_64[.]tar[.]gz$' SHA256SUMS > archive.sha256
  sha256sum -c archive.sha256
  tar -xzf "$archive"
  install -Dm755 gogit "$HOME/.local/bin/gogit"
) && "$HOME/.local/bin/gogit"
```

The install command sets the executable permission. If a file manager dropped that permission on a verified copy, restore it and launch goGit with:

```sh
chmod u+x "$HOME/.local/bin/gogit" && "$HOME/.local/bin/gogit"
```

### Windows · x64

Run in PowerShell with [Git for Windows](https://git-scm.com/downloads/win) installed. After verifying the archive, this clears the Internet download marker on the extracted unsigned executable. Managed devices may still require administrator approval. [Microsoft’s Unblock-File reference](https://learn.microsoft.com/en-us/powershell/module/microsoft.powershell.utility/unblock-file)

```powershell
& {
    $ErrorActionPreference = 'Stop'
    $base = 'https://github.com/swsarancodes/goGit/releases/download/v0.1.0'
    $name = 'gogit-windows-x86_64.zip'
    $zip = Join-Path $env:TEMP $name
    $app = Join-Path $env:LOCALAPPDATA 'Programs\goGit'
    Invoke-WebRequest "$base/$name" -OutFile $zip -UseBasicParsing
    $sums = (Invoke-WebRequest "$base/SHA256SUMS" -UseBasicParsing).Content
    if ($sums -is [byte[]]) { $sums = [Text.Encoding]::ASCII.GetString($sums) }
    $entry = [regex]::Match($sums, '(?m)^([a-f0-9]{64})  gogit-windows-x86_64\.zip\r?$')
    if (!$entry.Success -or (Get-FileHash -LiteralPath $zip -Algorithm SHA256).Hash -ne $entry.Groups[1].Value) {
        throw 'goGit download failed checksum verification.'
    }
    Expand-Archive -LiteralPath $zip -DestinationPath $app -Force
    $exe = Join-Path $app 'gogit.exe'
    Unblock-File -LiteralPath $exe
    & $exe
}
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


