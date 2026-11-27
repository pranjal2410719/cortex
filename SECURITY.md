# Security Policy

## Supported Versions

| Version | Supported |
|---|---|
| 2.0.x (`cortex`) | ✅ |
| 1.x (`agy-tools`) | ❌ (upgrade to 2.0.x) |

## Safety & Confinement Guarantees

Cortex enforces the following guardrails by default:
- **Project Root Validation:** Refuses execution from `/`, `/home`, or `$HOME`.
- **Directory Confinement:** Ensures current working directory is inside `CORTEX_PROJECT_ROOT`.
- **Permission Guardrails:** Never passes auto-approve/skip-permission flags unless explicitly requested via `CORTEX_AUTO_APPROVE=1` or `--auto-approve`.

## Reporting a Vulnerability

Please report security issues privately via GitHub Security Advisories at:
https://github.com/pranjal2410719/cortex/security/advisories/new

Do not open public issues for security vulnerabilities.
