// Secret-scan hook for opencode.
//
// Blocks `write` / `edit` tool calls whose NEW content matches high-confidence
// secret patterns (API keys, tokens, private keys). Patterns adapted from ECC's
// security-audit tool (~/ECC/.opencode/tools/security-audit.ts).
//
// Auto-loaded from ~/.config/opencode/plugins/ — no build step, no deps.
// Source of truth: ~/dotfiles/opencode/plugins/secret-scan.js

const PATTERNS = [
  { name: "OpenAI API key", re: /sk-(proj-)?[A-Za-z0-9_-]{20,}/ },
  { name: "GitHub token", re: /gh[pousr]_[A-Za-z0-9]{30,}/ },
  { name: "AWS access key", re: /AKIA[0-9A-Z]{16}/ },
  {
    name: "AWS secret key",
    re: /aws[_-]?secret[_-]?access[_-]?key\s*[:=]\s*['"]?[A-Za-z0-9/+=]{20,}['"]?/i,
  },
  { name: "Private key", re: /-----BEGIN (?:RSA )?PRIVATE KEY-----/ },
  {
    name: "JWT",
    re: /eyJ[A-Za-z0-9_-]{10,}\.[A-Za-z0-9_-]{10,}\.[A-Za-z0-9_-]{10,}/,
  },
  {
    name: "API key assignment",
    re: /api[_-]?key\s*[:=]\s*['"][^'"]{20,}['"]/i,
  },
  {
    name: "Password assignment",
    re: /password\s*[:=]\s*['"][^'"]{8,}['"]/i,
  },
  {
    name: "Secret assignment",
    re: /secret\s*[:=]\s*['"][^'"]{10,}['"]/i,
  },
];

// Paths that legitimately contain key-like placeholders.
const SKIP = [
  "node_modules",
  ".git/",
  "dist/",
  "build/",
  ".example",
  ".template",
  "package-lock.json",
  "bun.lock",
  "lazy-lock.json",
];

function scan(content) {
  const hits = [];
  for (const { name, re } of PATTERNS) {
    re.lastIndex = 0;
    if (re.test(content)) hits.push(name);
  }
  return hits;
}

export const SecretScan = async () => {
  return {
    "tool.execute.before": async (input, output) => {
      if (input.tool !== "write" && input.tool !== "edit") return;
      const args = output.args ?? input.args ?? {};
      const filePath = String(args.filePath ?? "");
      if (SKIP.some((s) => filePath.includes(s))) return;
      // `edit` only introduces newString — the rest of the file may already
      // contain secrets (e.g. shell env files), which is not this call's fault.
      const content =
        input.tool === "edit"
          ? String(args.newString ?? "")
          : String(args.content ?? "");
      if (!content) return;
      const hits = scan(content);
      if (hits.length > 0) {
        throw new Error(
          `[secret-scan] Blocked ${input.tool} to ${filePath}: potential ${hits.join(", ")} detected. ` +
            `Move secrets to env vars / a gitignored .env instead. ` +
            `If this is a false positive (docs, placeholders), split or mask the value.`
        );
      }
    },
  };
};
