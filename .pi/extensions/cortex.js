// Cortex Pi extension — injects Cortex engineering rules at session start
import fs from "node:fs";
import path from "node:path";

export default function cortexExtension(pi) {
  const rulesPath = path.resolve(import.meta.dirname, "../../core/RULES.md");
  pi.on?.("session_start", () => {
    if (fs.existsSync(rulesPath)) {
      return { systemPromptAppend: fs.readFileSync(rulesPath, "utf8") };
    }
  });
}
