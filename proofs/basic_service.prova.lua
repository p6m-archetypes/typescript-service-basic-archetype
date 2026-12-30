--- Render-verification suite for the TypeScript basic service archetype (docs/design/archetype.md):
--- the render lays out a complete, bootable service with no domain and no resources, fully
--- rendered, with manifests that parse.
---
--- The rendering comes from `p6m.spec{}` + `p6m.render`, the shape harness, so the paths this file
--- expects are built from the same identity the archetype was answered with.
---
--- The BEHAVIORAL bar (the platform env contract, health, metrics and structured logs through the
--- production image, both name shapes) and S10 CI parity live in proofs/standards.prova.lua. No
--- host toolchain is invoked here (S8b).

local p6m = require("p6m")

-- The claims these proofs back.
local D = "docs/design/archetype.md#"

local spec = p6m.spec{
  language = "typescript", shape = "basic",
  project = "example-service", solution = "acme-platform", registry = "ghcr.io/acme",
}

archetect.verify(p6m.render(spec), {
  name = spec.label,
  project_dir = spec.project_dir,
  expected_files = {
    "package.json",
    "pnpm-workspace.yaml",
    ".npmrc",
    "tsconfig.json",
    "vitest.config.ts",
    "tests/health.test.ts",
    "src/index.ts",
    "src/app.ts",
    "src/settings.ts",
    "src/logging.ts",
    "src/management.ts",
    "src/otel.ts",
    ".platform/docker/local/Dockerfile",
    ".platform/docker/prd/Dockerfile",
    ".github/workflows/build.yaml",
  },
  -- A basic service weaves in no resource library and no scaffold entity.
  absent_files = {
    "src/api",
    "src/persistence",
    "src/plugins",
    "src/resources",
  },
  yaml_globs = { ".platform/kubernetes/**/*.yaml" },
  covers = D .. "basic-renders",
})
