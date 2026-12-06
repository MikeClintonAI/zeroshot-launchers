<!-- zeroshot-brand-header:start -->
<div align="center">
  <a href="https://zeroshot.now">
    <img src="https://zeroshot.now/logo-512.png" alt="Zero Shot" width="88" height="88" />
  </a>
  <h1>zeroshot-launchers</h1>
  <p>
    <a href="https://zeroshot.now"><img src="https://api.zeroshot.now/badge/lenses.svg" alt="Zero Shot 996 Lenses" /></a>
    <a href="https://zeroshot.now/demo"><img src="https://img.shields.io/badge/Try_Live_Demo-zeroshot.now-00e5ff?style=flat&labelColor=0b0f17" alt="Try Live Demo" /></a>
    <a href="https://api.zeroshot.now/mcp"><img src="https://img.shields.io/badge/MCP-Streamable_HTTP-ff2bd6?style=flat&labelColor=0b0f17" alt="Zero Shot MCP" /></a>
  </p>
  <p>
    <a href="https://zeroshot.now"><strong>zeroshot.now</strong></a> ·
    <a href="https://zeroshot.now/demo">Live Demo</a> ·
    <a href="https://zeroshot.now/lenses">996 Lenses</a> ·
    <a href="https://zeroshot.now/setup">Setup</a> ·
    <a href="https://zeroshot.now/agents">MCP &amp; Agents</a>
  </p>
  <p>
    <a href="https://zeroshot.now">
      <img src="https://zeroshot.now/og-zeroshot.png" alt="Zero Shot — Transform text anywhere with one hotkey (Alt+Shift+Z)" width="760" />
    </a>
  </p>
</div>
<!-- zeroshot-brand-header:end -->

Official **Raycast Script Commands** and **Alfred Workflow** for **[Zero Shot](https://zeroshot.now)** — rewrite clipboard text, soften blunt drafts, generate PR descriptions, and search all 996 lenses straight from your macOS launcher.

## Raycast Script Commands

1. Clone this repository:
   ```bash
   git clone https://github.com/MikeClintonAI/zeroshot-launchers.git ~/.local/share/zeroshot-launchers
   ```
2. Open **Raycast → Settings → Extensions → Script Commands → Add Directories**.
3. Select `~/.local/share/zeroshot-launchers/raycast`.

Included commands:

| Script | Command | Mode | Description |
|---|---|---|---|
| `raycast/polish.sh` | **Zero Shot: Polish** | `silent` | Polish text or clipboard & copy back |
| `raycast/diplomat.sh` | **Zero Shot: Diplomat** | `silent` | Soften blunt messages into constructive wording |
| `raycast/concise.sh` | **Zero Shot: Concise** | `silent` | Trim fluff while keeping exact meaning |
| `raycast/pr-description.sh` | **Zero Shot: PR Description** | `fullOutput` | Turn rough notes or diff into a GitHub PR description |
| `raycast/search-lenses.sh` | **Zero Shot: Search Lenses** | `fullOutput` | Search all 996 Zero Shot lenses |

## Alfred Workflow (`ZeroShot.alfredworkflow`)

1. Download **`ZeroShot.alfredworkflow`** from the [latest GitHub Release](https://github.com/MikeClintonAI/zeroshot-launchers/releases/latest) (or build from source with `./scripts/build-alfred-workflow.sh`).
2. Double-click `ZeroShot.alfredworkflow` to import into Alfred 5.
3. Open Alfred and type:
   ```text
   zs diplomat
   zs pr
   zs concise
   ```
   Press **Enter** to rewrite your clipboard with the selected lens and copy the result back automatically.

## CLI Bootstrap & Offline Ollama Mode

All scripts automatically use `zs` if installed (via `brew install MikeClintonAI/tap/zs` or `curl -fsSL https://zeroshot.now/install.sh | ZEROSHOT_CLI_ONLY=1 sh`) and auto-bootstrap `https://zeroshot.now/download/zs.mjs` on first run if `zs` isn't on your `PATH`.

- Sign in for 50 free transforms: `zs login`
- Run 100% offline with local Ollama ($0): set `ZS_LOCAL=1` (and optional `ZS_MODEL=llama3.2`).

## License

MIT — see [LICENSE](./LICENSE).
