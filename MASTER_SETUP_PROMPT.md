# MASTER SETUP & VERIFICATION PROMPT — Cortex v2.0.0
# Copyright (c) 2024-2026 pranjal2410719 (AGPL-3.0-or-later)

> **Usage:** Paste this entire prompt into any AI coding agent to install, update, and verify the full Cortex suite on any Linux/macOS/WSL machine.

---

You are setting up, updating, and rigorously verifying **Cortex** (`cortex`, `devx`, `dev-boost`, `graphify`, `agy-auto`, and the 16-tool adapter suite) from:

`https://github.com/pranjal2410719/cortex`

Execute every phase below cleanly and report a pass/fail summary.

## PHASE 1: Clone or Update Repository

```bash
REPO_DIR="${HOME}/.cortex"
if [[ -d "$REPO_DIR/.git" ]]; then
  git -C "$REPO_DIR" pull --ff-only
else
  git clone https://github.com/pranjal2410719/cortex.git "$REPO_DIR"
fi
```

## PHASE 2: Run Installer

```bash
cd "$REPO_DIR"
chmod +x cortex install.sh agy-auto adapters/*.sh bin/* devx/bin/devx
./install.sh
```

Ensure `~/.local/bin` is in `PATH`:

```bash
grep -q '\.local/bin' "$HOME/.bashrc" 2>/dev/null || echo 'export PATH="$HOME/.local/bin:$PATH"' >> "$HOME/.bashrc"
export PATH="$HOME/.local/bin:$PATH"
```

## PHASE 3: Verify

```bash
cd "$REPO_DIR"
bash tests/run-tests.sh
cortex --version
cortex --list-tools
devx doctor
```
