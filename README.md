# nvim Config

## Structure

```text
~/.config/nvim/
├── init.lua              # Config entry
├── .stylua.toml          # Lua formatter rules
└── lua/
    ├── config/           # nvim settings (no plugin deps)
    │   ├── options.lua
    │   ├── keymaps.lua
    │   ├── autocmds.lua
    │   └── lazy.lua
    └── plugins/          # lazy.nvim plugins
        ├── colorscheme.lua
        ├── mini.lua
        ├── editor.lua
        ├── treesitter.lua
        ├── completion.lua
        ├── lsp.lua
        ├── formatting.lua
        ├── debug.lua     # shared DAP (Flutter & Rust)
        ├── flutter.lua
        └── rust.lua
```

## Key Note

| Symbol | Meaning | Example |
| :--- | :--- | :--- |
| `<leader>` | **Spacebar** (press `Space`, then the next keys) | `<leader>w` = `Space` then `w` |
| `<C-...>` | **Ctrl** + key | `<C-b>` = `Ctrl + b` |
| `<S-...>` | **Shift** + key | `<S-h>` = `Shift + h` |
| `<CR>` | **Enter / Return** | |
| `<Esc>` | **Escape** | |

---

## Keybindings Cheat Sheet

### General & Windows

| Key | Mode | Action |
| :--- | :--- | :--- |
| `<leader>w` | Normal | Save file |
| `<leader>qq` | Normal | Force quit all |
| `<Esc>` | Normal | Clear search highlight |
| `<C-v>` | Normal / Insert | Paste from system clipboard |
| `<C-h>` / `<C-j>` / `<C-k>` / `<C-l>` | Normal | Move focus between left / lower / upper / right splits |
| `<Esc><Esc>` | Terminal | Exit terminal insert mode |
| `q` | Normal | Close help, quickfix, checkhealth, or info popups |

### Buffers

| Key | Mode | Action |
| :--- | :--- | :--- |
| `<S-h>` | Normal | Previous buffer |
| `<S-l>` | Normal | Next buffer |
| `<leader>bd` | Normal | Close current buffer |

### File Explorer & Search (`nvim-tree` & `fzf-lua`)

| Key | Mode | Action |
| :--- | :--- | :--- |
| `<C-b>` | Normal | Toggle file explorer |
| `<leader>e` | Normal | Focus file explorer |
| `<leader>ff` | Normal | Find files |
| `<C-p>` | Normal | Find Git tracked files |
| `<leader>fg` | Normal | Live grep across project |
| `<leader>fb` | Normal | Switch open buffers |
| `<leader>fw` / `<leader>fW` | Normal | Grep word / WORD under cursor |
| `<leader>fd` | Normal | List workspace diagnostics |
| `<leader>fk` / `<leader>fh` | Normal | Search keymaps / help tags |

### LSP & Code Navigation

| Key | Mode | Action |
| :--- | :--- | :--- |
| `K` | Normal | Show hover documentation |
| `gl` | Normal | Open line diagnostics in float |
| `gd` | Normal | Go to definition |
| `gD` | Normal | Go to declaration |
| `gr` | Normal | Find references |
| `gI` | Normal | Go to implementation |
| `<leader>D` | Normal | Type definition |
| `<leader>ds` / `<leader>ws` | Normal | Document symbols / Workspace symbols |
| `<leader>cr` | Normal | Rename symbol |
| `<leader>ca` | Normal / Visual | Code actions |
| `<leader>th` | Normal | Toggle inlay hints |

### Autocompletion (`blink.cmp`)

| Key | Mode | Action |
| :--- | :--- | :--- |
| `<C-l>` | Insert | Manually trigger completion menu |
| `<C-j>` / `<C-k>` | Insert | Next / previous completion item |
| `<C-y>` | Insert | Accept selected completion |
| `<C-e>` | Insert | Dismiss completion menu |

### Flutter Android (`flutter-tools.nvim`)

*Loaded when opening `.dart` files or triggering anything below.*

| Key | Mode | Action |
| :--- | :--- | :--- |
| `<leader>Fr` | Normal | Run Flutter app (`:FlutterRun`) |
| `<leader>Fd` | Normal | Select target device (`:FlutterDevices`) |
| `<leader>Fe` | Normal | Launch Android emulator (`:FlutterEmulators`) |
| `<leader>Fh` | Normal | Hot reload |
| `<leader>FR` | Normal | Hot restart |
| `<leader>Fo` | Normal | Toggle widget outline |
| `<leader>Fl` | Normal | Toggle dev log split |
| `<leader>Fp` | Normal | Run `flutter pub get` |
| `<leader>Fq` | Normal | Quit running Flutter session |
| `<leader>Fb` / `<leader>FB` | Normal | `build_runner` watch / build once |
| `<leader>Fg` | Normal | Run `flutter gen-l10n` |
| `<leader>Ft` | Normal | Run `flutter test` |
| `<leader>Fa` | Normal | Run `flutter analyze` |

### Rust (`rustaceanvim` & `crates.nvim`)

*rust-analyzer starts when opening `.rs` files. Clippy lints show as diagnostics. In `Cargo.toml`, crate versions and completion come from `crates.nvim`.*

| Key | Mode | Action |
| :--- | :--- | :--- |
| `<leader>Rr` | Normal | Pick and run a runnable (`cargo run`, examples, ...) |
| `<leader>Rt` | Normal | Pick and run a test |
| `<leader>Rd` | Normal | Pick and debug a target (codelldb) |
| `<leader>Rm` | Normal | Expand macro under cursor |
| `<leader>Re` | Normal | Explain error under cursor |
| `<leader>RD` | Normal | Render full diagnostic |
| `<leader>Rc` | Normal | Open `Cargo.toml` |
| `<leader>Rp` | Normal | Go to parent module |
| `<leader>Rb` | Normal | Run `cargo build` in a bottom split |
| `<leader>Rl` | Normal | Run `cargo clippy` in a bottom split |

### Debugger / DAP (`nvim-dap` & `nvim-dap-ui`)

*Shared by Flutter and Rust. Start Rust sessions with `<leader>Rd`; after that the keys below work the same.*

| Key | Mode | Action |
| :--- | :--- | :--- |
| `<leader>db` | Normal | Toggle breakpoint |
| `<leader>dc` | Normal | Start or continue debugging |
| `<leader>di` | Normal | Step into |
| `<leader>do` | Normal | Step over |
| `<leader>dO` | Normal | Step out |
| `<leader>du` | Normal | Toggle debug UI panels |
| `<leader>dt` | Normal | Terminate debug session |

### Formatting (`conform.nvim`)

*Files are formatted automatically on save.*

| Key | Mode | Action |
| :--- | :--- | :--- |
| `<leader>bf` | Normal | Format current buffer manually |
| `<leader>br` | Normal | Save and run current file with `bun run %` |
| `<leader>bt` | Normal | Run `bun test` in a bottom split |
| `<leader>bi` | Normal | Run `bun install` in a bottom split |

---

## Setup on a New Device

Steps below assume Arch Linux. On other distros, install the same packages with your package manager.

### 1. Base requirements

```sh
sudo pacman -S --needed neovim git base-devel ripgrep fzf unzip curl nodejs npm \
  wl-clipboard ttf-jetbrains-mono-nerd
```

| Package | Why |
| :--- | :--- |
| `neovim` | Must be **0.12 or newer** (`nvim --version`) |
| `base-devel` | C compiler for Treesitter parsers |
| `ripgrep`, `fzf` | Backends for `fzf-lua` search |
| `nodejs`, `npm` | Mason installs `ts_ls` and `biome` through npm, and `ts_ls` runs on Node. Needed even for Bun projects |
| `wl-clipboard` | System clipboard on Wayland (use `xclip` on X11) |
| Nerd Font | Icons; set it as your terminal font. On WSL, install the font on Windows and select it in Windows Terminal |

### 2. Clone the config

```sh
# back up any existing config first
mv ~/.config/nvim ~/.config/nvim.bak 2>/dev/null
mv ~/.local/share/nvim ~/.local/share/nvim.bak 2>/dev/null

git clone git@github.com:krangganese/nvim-config.git ~/.config/nvim
# without an SSH key: git clone https://github.com/krangganese/nvim-config.git ~/.config/nvim
```

### 3. Install plugins at the locked versions

```sh
nvim --headless "+Lazy! restore" +qa
```

Then install the Mason tools (`lua_ls`, `ts_ls`, `biome`, `stylua`, `codelldb`):

```sh
nvim --headless "+MasonToolsInstallSync" +qa
```

Mason also installs missing tools whenever a file is opened, but not on a bare `nvim` start. Treesitter parsers compile in the background the first time you open a file. Restart once they are done.

### 4. Language toolchains

Install only the stacks you need on that device.

**Bun / TypeScript**

```sh
curl -fsSL https://bun.sh/install | bash
```

**Rust**

```sh
# rustup conflicts with the `rust` package; remove that first if it is installed
sudo pacman -S rustup
rustup default stable
# rust-analyzer must come from rustup (not Mason) so it matches the toolchain
rustup component add rust-analyzer rustfmt clippy
```

**Flutter / Android**

The SDK paths are hardcoded in `lua/config/options.lua`. Use these exact locations, or edit that file:

| SDK | Path |
| :--- | :--- |
| Flutter | `~/development/flutter` |
| Android SDK | `~/development/android-sdk` |

```sh
mkdir -p ~/development
git clone https://github.com/flutter/flutter.git -b stable ~/development/flutter

# Android: download "Command line tools only" from developer.android.com/studio,
# then extract it so this path exists:
#   ~/development/android-sdk/cmdline-tools/latest/bin/sdkmanager
export ANDROID_HOME=~/development/android-sdk
# Gradle downloads the needed platforms & build-tools itself once licenses are accepted
$ANDROID_HOME/cmdline-tools/latest/bin/sdkmanager "platform-tools" "emulator"

~/development/flutter/bin/flutter config --android-sdk ~/development/android-sdk
~/development/flutter/bin/flutter doctor --android-licenses
~/development/flutter/bin/flutter doctor
```

### 5. Verify

Inside Neovim:

| Check | Expected |
| :--- | :--- |
| `:checkhealth` | No errors for `lazy`, `mason`, `nvim-treesitter`, `vim.lsp` |
| `:Mason` | All five tools installed |
| Open a `.rs` file, then `:LspInfo` | `rust-analyzer` attached |
| `:checkhealth rustaceanvim` | `rust-analyzer`, `cargo` and `codelldb` found |
| Open a `Cargo.toml` | Crate versions shown next to dependencies |
| Open a `.dart` file, then `:FlutterDevices` | Device list appears |
| Open a `.ts` file, then `:LspInfo` | `ts_ls` and `biome` attached |
