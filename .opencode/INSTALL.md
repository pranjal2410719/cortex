# Installing Cortex for OpenCode

1. Clone Cortex:
   ```bash
   git clone https://github.com/pranjal2410719/cortex.git ~/.cortex
   cd ~/.cortex && ./install.sh
   ```
2. Run OpenCode through Cortex:
   ```bash
   cortex --tool opencode "your prompt"
   ```
   Or copy `core/RULES.md` to your project's `AGENTS.md` via `cortex --inject-rules`.
