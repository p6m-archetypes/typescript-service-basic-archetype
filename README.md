# typescript-service-basic-archetype

Renders a bootable TypeScript service (Fastify, pnpm, Vitest) with no domain: no entity, no CRUD
API and no backing resources. Changes land on `main` through a reviewed pull request (SOC 2 change
management), and a release moves the `v1` tag.

## Proofs

What a render guarantees is specified in [docs/design/archetype.md](docs/design/archetype.md),
one claim per rule. The Prova proofs in [proofs/](proofs/) render this checkout and check each
claim, and hold the p6m platform standards from
[prova-p6m-standards](https://github.com/p6m-archetypes/prova-p6m-standards). Run `prova` from the
repository root; the Acceptance workflow runs the same suite on every pull request, then
`prova attest` and `prova specs backfill`.
