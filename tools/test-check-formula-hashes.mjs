import assert from "node:assert/strict";
import { spawnSync } from "node:child_process";
import fs from "node:fs";
import os from "node:os";
import path from "node:path";
import test from "node:test";
import { fileURLToPath } from "node:url";

const script = fileURLToPath(
  new URL("./check-formula-hashes.sh", import.meta.url),
);
const real = "a".repeat(64);

function check(t, sha) {
  const root = fs.mkdtempSync(path.join(os.tmpdir(), "formula hashes "));
  t.after(() => fs.rmSync(root, { recursive: true, force: true }));
  const file = path.join(root, "example.rb");
  fs.writeFileSync(file, `class Example < Formula\n  sha256 "${sha}"\nend\n`);
  return spawnSync("sh", [script, file], { encoding: "utf8" });
}

test("accepts a real sha256", (t) => {
  assert.equal(check(t, real).status, 0);
});

test("rejects an all-zero sha256", (t) => {
  const result = check(t, "0".repeat(64));
  assert.equal(result.status, 1);
  assert.match(result.stderr, /placeholder sha256/);
});

test("rejects a PLACEHOLDER sha256", (t) => {
  assert.equal(check(t, "PLACEHOLDER_SHA256").status, 1);
});

test("requires at least one argument", () => {
  assert.equal(spawnSync("sh", [script]).status, 2);
});
