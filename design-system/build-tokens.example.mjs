#!/usr/bin/env node
/**
 * Optional Token Build Script (DTCG JSON -> Generated CSS Variables)
 *
 * Guidance:
 * - Start with manual CSS tokens (`tokens.starter.css`) while learning or on
 *   small projects.
 * - Adopt this build script once you export tokens from Figma Variables (or
 *   Tokens Studio) and want a single repeatable JSON -> CSS pipeline.
 * - Once adopted, treat the generated CSS as read-only (never hand-edit it).
 *
 * Usage:
 *   node design-system/build-tokens.example.mjs --dry-run
 *   node design-system/build-tokens.example.mjs --in tokens/figma-tokens.json --out src/styles/tokens.css
 */

import fs from "node:fs";
import path from "node:path";
import { fileURLToPath } from "node:url";

const __dirname = path.dirname(fileURLToPath(import.meta.url));
const args = process.argv.slice(2);

function getArg(flag, fallback) {
  const index = args.indexOf(flag);
  if (index !== -1 && args[index + 1]) return args[index + 1];
  return fallback;
}

const dryRun = args.includes("--dry-run");
const inputPath = path.resolve(
  getArg("--in", path.join(__dirname, "tokens.dtcg.example.json"))
);
const outputPath = path.resolve(
  getArg("--out", path.join(process.cwd(), "src/styles/tokens.css"))
);

const raw = JSON.parse(fs.readFileSync(inputPath, "utf8"));

/**
 * Resolve DTCG alias references like `{color.primitive.neutral.950}` into CSS var() or raw value.
 */
function lookupPath(obj, dotPath) {
  return dotPath.split(".").reduce((acc, key) => (acc ? acc[key] : undefined), obj);
}

function resolveValue(val, depth = 0) {
  if (depth > 8) {
    throw new Error(`Circular token reference detected while resolving: ${val}`);
  }
  if (typeof val !== "string") return String(val);
  const match = val.match(/^\{(.+)\}$/);
  if (!match) return val;
  const target = lookupPath(raw, match[1]);
  if (!target || target.$value === undefined) {
    throw new Error(`Unresolved token reference: ${val}`);
  }
  return resolveValue(target.$value, depth + 1);
}

function flattenGroup(obj, prefix = []) {
  const entries = [];
  for (const [key, value] of Object.entries(obj)) {
    if (key.startsWith("$")) continue;
    if (value && typeof value === "object" && "$value" in value) {
      entries.push({
        name: [...prefix, key].join("-"),
        value: resolveValue(value.$value),
      });
    } else if (value && typeof value === "object") {
      entries.push(...flattenGroup(value, [...prefix, key]));
    }
  }
  return entries;
}

const primitiveColors = flattenGroup(raw.color?.primitive ?? {});
const lightSemantics = flattenGroup(raw.color?.semantic?.light ?? {});
const darkSemantics = flattenGroup(raw.color?.semantic?.dark ?? {});
const dimensions = flattenGroup(raw.dimension ?? {});
const durations = flattenGroup(raw.duration ?? {});

const lines = [
  "/* ==========================================================================",
  "   GENERATED FILE — DO NOT HAND-EDIT",
  `   Source: ${path.basename(inputPath)}`,
  "   Regenerate via: pnpm tokens:build",
  "   ========================================================================== */",
  "",
  ":root {",
  "  /* Primitive colors */",
  ...primitiveColors.map((t) => `  --${t.name}: ${t.value};`),
  "",
  "  /* Dimensions & motion */",
  ...dimensions.map((t) => `  --${t.name}: ${t.value};`),
  ...durations.map((t) => `  --${t.name}: ${t.value};`),
  "",
  "  /* Semantic tokens (Light) */",
  ...lightSemantics.map((t) => `  --${t.name}: ${t.value};`),
  "}",
  "",
  '[data-theme="dark"] {',
  "  /* Semantic tokens (Dark) */",
  ...darkSemantics.map((t) => `  --${t.name}: ${t.value};`),
  "}",
  "",
];

const css = lines.join("\n");

if (dryRun) {
  console.log(css);
  console.log(
    `[dry-run] Validated ${primitiveColors.length} primitives, ${lightSemantics.length} light semantics, ${darkSemantics.length} dark semantics, ${dimensions.length + durations.length} scale tokens.`
  );
} else {
  fs.mkdirSync(path.dirname(outputPath), { recursive: true });
  fs.writeFileSync(outputPath, css, "utf8");
  console.log(`Generated ${outputPath}`);
}
