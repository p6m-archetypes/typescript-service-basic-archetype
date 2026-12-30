# What the archetype renders

typescript-service-basic-archetype renders a bootable Fastify service with no domain: no entity,
no CRUD API and no backing resources. It's the starting point for a service whose model isn't
known yet. This page states what a render guarantees. The proofs in [proofs/](../../proofs/)
render this checkout and check each claim, so a change is caught before a release moves the
archetype's tag.

Each normative sentence carries a `<!-- claim: id -->` anchor. A proof names the claims it proves
with `covers`, and CI fails when a claim has no passing proof, or a proof has no claim.

The platform standards (the platform environment contract, health, metrics and structured logs
through the production image, the prompt surface, the layout vocabulary and CI parity) are held
by `proofs/standards.prova.lua`. Those tests come from prova-p6m-standards, and its own
`docs/standards.md` states their claims, so they aren't repeated here.

## The render

<!-- claim: basic-renders -->
A render lays out a complete pnpm project: `package.json`, the pnpm workspace files,
`tsconfig.json`, the Vitest config and its health test, the `src/` entry, app, settings, logging,
management and telemetry modules, both Dockerfiles under `.platform/docker/`, and the CI workflow
`.github/workflows/build.yaml`. It weaves in no resource library and no scaffold entity, so there
is no `src/api/`, `src/persistence/`, `src/plugins/` or `src/resources/`. No template marker
survives the render, and every Kubernetes manifest under `.platform/kubernetes/` parses as YAML.
