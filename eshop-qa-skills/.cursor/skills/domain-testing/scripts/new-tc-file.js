#!/usr/bin/env node
/**
 * Scaffold the next TC-[PREFIX]-NNN.md file for a module, using the shared template.
 * Usage (run from the project ROOT of eshop-tests, i.e. where tests/ lives):
 *   node .cursor/skills/domain-testing/scripts/new-tc-file.js <module-slug> <PREFIX>
 * Example:
 *   node .cursor/skills/domain-testing/scripts/new-tc-file.js forgot-password-reset PWRESET
 */
const fs = require("fs");
const path = require("path");

const [, , moduleSlug, prefix] = process.argv;

if (!moduleSlug || !prefix) {
  console.error("Usage: new-tc-file.js <module-slug> <PREFIX>");
  console.error("See .cursor/skills/testing-index/SKILL.md for the FR -> module-slug -> PREFIX table.");
  process.exit(1);
}

const tcDir = path.resolve(process.cwd(), "tests", "test-cases", moduleSlug);
fs.mkdirSync(tcDir, { recursive: true });

const existing = fs
  .readdirSync(tcDir)
  .filter((f) => f.startsWith(`TC-${prefix}-`) && f.endsWith(".md"))
  .map((f) => {
    const m = f.match(new RegExp(`^TC-${prefix}-(\\d+)\\.md$`));
    return m ? parseInt(m[1], 10) : 0;
  });

const next = (existing.length ? Math.max(...existing) : 0) + 1;
const nextId = `TC-${prefix}-${String(next).padStart(3, "0")}`;
const outPath = path.join(tcDir, `${nextId}.md`);

if (fs.existsSync(outPath)) {
  console.error(`File already exists: ${outPath}`);
  process.exit(1);
}

const templatePath = path.resolve(
  __dirname,
  "..",
  "assets",
  "tc-template.md"
);
let template = fs.readFileSync(templatePath, "utf8");
template = template.replace(/TC-\[PREFIX\]-NNN/g, nextId);

fs.writeFileSync(outPath, template, "utf8");
console.log(`Created ${path.relative(process.cwd(), outPath)}`);
console.log(`Next free ID after this one will be: TC-${prefix}-${String(next + 1).padStart(3, "0")}`);
