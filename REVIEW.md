# REVIEW.md

What a failure looks like in this repository. A reviewer, an agent's or a person's, reads it before
a diff. Style is not a finding here: `swift format` (`mise run lint:format`) and the layout and
naming laws (`mise run lint:structure`, `mise run lint:naming`) own it.

## What breaks parity

- **A capability with neither a runner nor a scope sentence.** `everyCapabilityIsRunOrScoped`
  (`mise run ci:coverage`) fails on it; a scope is a bullet of `SPEC.md` §11 that
  `Tests/ConformanceTests/Harness/Scope.swift` names by its bold opening.
- **A runner that answers less than its case asks.** An input the case states and the runner never
  hands the engine can still match the expected value: `map.camera.fit-options` framed a collection
  for its box cases until 6e641b4. Every key of a case's input reaches the rule.
- **A fixture edited to pass, or a printed file edited by hand.** `Sources/*/Generated/` and
  `THIRD-PARTY-NOTICES.txt` are what `mise run generate:check` prints; the defect is in
  `../schemas` or in `Tools/ClientPrinter`.
- **A published name changed without its baseline.** A renamed declaration or argument label with no
  `mise run api:update`, or with no move of the registry's `swift` column: `PublicAPITests`,
  `everyPublishedNameIsDeclared`. A line removed or changed in `Tests/BoundaryTests/Baseline/` is a
  break, which the version and `CHANGELOG.md` carry (`SPEC.md` §10).
- **A contract value copied into prose.** A literal no gate reads goes stale when the contract moves,
  as the model digest `CONTRACT-GAPS.md` states did; compare such a value after every contract change.

## What only a device catches

- **A renderer or voice change run on the host alone.** `Renderer/` and `Speech/` compile only for
  iOS, and CI never runs them: without `mise run test:device` the change is untested (f9817e3, a
  marker placed past latitude 90 and a `Double` compared with a `CGFloat` inside `#expect`).
- **A shape MapLibre on iOS cannot read.** A GeometryCollection handed to MapLibre ends the app; every
  GeoJSON source goes through `mapLibreFeatures`, held by `MapLibreFeaturesTests` (9c632f9).
- **A trait-gated pin lost.** A `Package.resolved` written by `swift package update`, or a manifest
  edited with its `originHash` left stale: `ConsumerPackageTests` (`SPEC.md` §2).

## What holds on one machine only

- **A wait counted in turns.** A script settled by a count of main-actor turns, or a simulation whose
  end waits on the shared pool, passes at rest and fails on a busy machine: `Quiescence` (`SPEC.md`
  §9), `Tools/Simulation` (8019aa5).
- **The environment read outside a seam.** `Date()`, `UUID()`, `Locale.current` or `TimeZone.current`
  in a shipped target (`determinism`), or in a conformance runner (the Swift conventions skill).
- **A suppression without its sentence.** `@unchecked Sendable`, `nonisolated(unsafe)` or
  `@preconcurrency` with no ledger entry: `suppressionsAreCounted`, whose ledger is empty.

## What an app pays for

- **A hot path without its budget test, or a budget raised to pass.** `HotPathBudgetTests` holds
  every path `sdk/hot-paths.yaml` lists for Swift (`SPEC.md` §7).
- **A size share grown past tolerance, or a baseline recorded without finding the growth.**
  `mise run size:check` against `Tests/BoundaryTests/Size/ios.json`.
- **The admin unit reached from an app's products.** `noFileCrossesItsBoundary`, and the size gate,
  which holds Trail's share of `MountayaAdmin` at 0.

## What a reader copies

- **A README or skill snippet that no longer compiles,** or the printed snippets edited instead of
  the README: `ConsumerPackageTests`, `SkillSnippetTests`. The skill is fixed in `../ai`.
- **A floor's number outside `Package.swift` and the README's floors table**: `ConsumerPackageTests`
  through `ReadmeFloors`.
- **Trail behind the API it calls**, a step with no `// trail: <id>` marker, or a key-shaped value
  under `Examples/`: `TrailScenarioTests`, `mise run test:trail`.
- **A name in `CHANGELOG.md` no product publishes**: `ChangelogTests`.

## What a release trusts

- **A git step a fake accepts and the remote refuses.** Entire takes no atomic push (61a27e4), and
  `scripts/release.test.sh` runs against fakes: a new step of `scripts/release.sh` is proven against
  the remote, never by a dry run alone.
