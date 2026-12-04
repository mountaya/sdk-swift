# AGENTS.md

`sdk-swift` is Mountaya's Swift SDK: five SwiftPM products, `MountayaClient`, `MountayaAdmin`,
`MountayaGeo`, `MountayaNavigation` and `MountayaElements`, whose SwiftUI map sits behind the
`Elements` trait, written against the contract in `mountaya/schemas`, with Trail, the sample app,
under `Examples/Trail`. `README.md` says what each product does.

## Read first

- **`SPEC.md` is what to build**, and it runs to hundreds of kilobytes: list its sections with
  `grep -n '^## \|^### ' SPEC.md`, then read the one you touch. Do the same with the contract's
  `../schemas/sdk/SPEC.md`.
- **`mountaya-sdk-parity`** (`.agents/skills/`) is the parity workflow: the contract, the runner or
  scope sentence each capability owes, the published names, the report, and `CONTRACT-GAPS.md`,
  which lives here for the three native SDKs. **`mountaya-swift-conventions`** is the Swift style.
- **`REVIEW.md`** is what a failure looks like here.

## Commands

`mise tasks` describes every task, and the README's Commands table says more. The ones that gate a
change:

```bash
mise run ci:quick        # pre-commit: the format check, the layout and naming laws
mise run test            # every suite on the host, the coverage tests among them
mise run ci:coverage     # the coverage tests alone
mise run conformance     # the contract's fixtures; MOUNTAYA_CONFORMANCE_ONLY=<id prefix> narrows them
mise run generate:check  # the printed files against the contract; `mise run generate` prints them
mise run test:device     # the iOS simulator suites: the voice, the renderer, Trail's journey
mise run ci              # the whole gate: ci:local on macOS with Xcode, then ci:linux
swift test --disable-xctest --filter <suite or test>   # one suite or test, on the host
```

No failure is expected: every case passes on macOS, the iOS simulator and both Linux containers.
CI runs `ci:linux` alone. What needs Xcode (the Apple builds, the simulator suites, the API
baselines, the naming law over the iOS build, the skill's iOS snippets, the size gate) runs only in
`mise run ci` on macOS, so a change is done when that passes.

After a deliberate change, a write switch prints the record again, and the diff is the review:
`mise run api:update` (the API baselines, on macOS);
`MOUNTAYA_README=write swift test --disable-xctest --filter ConsumerPackageTests` (the README's
snippets); `MOUNTAYA_GOLDEN=write swift test --disable-xctest --filter "ClientPrinterTests|ElementsPrinterTests"`
(the printer's golden files); `MOUNTAYA_SIZE_BASELINE=write mise run size:check` (the size baseline).
A plain run never writes into `../schemas`: only `mise run conformance:report`, from macOS, does.

## Invariants

- **What only an iOS build compiles, only the simulator tests.** `Sources/MountayaElements/Renderer/`
  (the `Elements` trait) and `Sources/MountayaNavigation/Speech/` build and run their tests only in
  `mise run test:ios:elements` and `mise run test:ios`. Linux never turns the trait on (SPEC.md §2).
- **A manifest edit moves its `originHash`.** After editing any of the six `Package.swift` files, a
  comment included, write `shasum -a 256 <dir>/Package.swift` into that package's
  `Package.resolved`, its pins kept. Resolve with `swift package --traits Elements resolve`, never
  `update` (SPEC.md §2).
- **A capability is a rule, its test and its runner.** The rule under
  `Sources/<Product>/<Topic>/<Kind>/` with the names its registry entry publishes, its test at the
  mirrored path under `Tests/`, its runner in `Tests/ConformanceTests/Runners/Public/` for an
  `api: true` entry, `Internal/` otherwise (SPEC.md §6, §9).
- **A published name is the registry's `swift` column, in `schemas`.** A declaration or a label
  renamed moves it there, and `mise run api:update` here. Never silence a coverage test, and never
  add a runner that proves nothing (SPEC.md §5, §9).
- **An `operationId` is the method name, verbatim**: there is no rename table (SPEC.md §5).
- **The scope table reads `SPEC.md` §11**, so the section keeps its number and each scope bullet its
  bold opening (`Tests/ConformanceTests/Harness/Scope.swift`). Every `studio.*` entry and
  `transport.browser.secret-key` are scoped, and nothing else.
- **The admin unit is a server's.** No product of the core imports `MountayaAdmin`, which reaches
  the core's transport through `package` declarations; the boundary scan holds it, and the size
  gate holds Trail's share of it at 0 (SPEC.md §2, §7).
- **A main-actor conformance script settles in `Quiescence`'s rounds**, never by a count of turns
  (SPEC.md §9).
- **A hot-path budget that fails is work that grew**: fix the work, or argue the new number in
  review (SPEC.md §7). So is a size share: find what grew before recording it.
- **Trail follows the API it calls** in the same change: `size:check` and `test:trail` build it
  (SPEC.md §7).
- **The skill `mountaya-sdk-swift` lives in `../ai`**: a snippet of it that fails is fixed there.
- **A floor's number** is written in `Package.swift` and the README's floors table alone; elsewhere
  prose names its reason (SPEC.md §2).

## Key rules

- **Git is strictly read-only.** `git diff`, `git log`, `git blame`, `git show` and `git status`
  only; every mutating command is the person's, and so are `mise run release` and
  `mise run clean:toolchains`.
- **Never hand-edit a generated file**: `Sources/*/Generated/`, `THIRD-PARTY-NOTICES.txt`, the
  printed README snippets, the API baselines. The defect is in the contract or the printer.
- **Never edit a fixture to make a test pass.**
- **Ask before deciding.** Where `SPEC.md` is silent, ask, then write the answer into it: this SDK
  ships to consumers who cannot be refactored.
- **No suppression without its sentence.** `@unchecked Sendable`, `nonisolated(unsafe)` and
  `@preconcurrency` are counted by `suppressionsAreCounted`; the count is zero.

<!-- mountaya-ai:tooling:begin -->
<!-- Generated by mountaya/ai (scripts/apply.mjs). Edit .agents/manifest.json instead. -->

## Agent tooling

`entire` and `mise` are required; `CONTRIBUTING.md` says how to install them and what else helps. `sh .agents/setup --check` reports what is missing (running it without `--check` is the person's).

- **Skills** are in `.agents/skills/`, where Codex and Cursor read them and Claude Code reads them through `.claude/skills/`. `mountaya-sdk-parity`, `mountaya-swift-conventions` are rendered from mountaya/ai's `conventions/`: change them there, never here.
- **Code structure:** `entire graph query --profile full "<the task in one sentence>"` finds the code for a task, and `entire graph impact --symbol <name>` shows what a change to a symbol reaches, before you search by hand.

<!-- entire-agent:begin -->
### Memory of past work

- Start a substantial task with `entire brain brief "<task>" --json`, and look for earlier work with `entire search "<topic>" --compact` (across every Mountaya repository: `entire brain workspace query mountaya "<query>"`).
- Before editing a file, `entire brain recall --locus <file>` lists what Brain knows about it (Claude Code is shown it on its own). Before changing a line you do not understand, ask `entire why <file>:<line>`.
- Record a durable decision, gotcha or invariant the code cannot show with `entire brain remember "<fact>" --kind decision|gotcha|invariant`, naming the file or symbol it is about so it surfaces there. `--path` takes a taxonomy path (`architecture.billing.decision`), never a file. Facts about a repository go to Brain, which every agent shares; an agent's own memory holds only the person's preferences.
- Brain and Entire record in the repository a command or session runs in: change a sibling from inside it (`cd ../<repo>`), after reading its AGENTS.md, and record a fact about it from there.
- Brain and checkpoints say what was decided and what failed before. Current source and a passing test outrank both.
<!-- entire-agent:end -->

### Review and CI

- Before you report a change done, run `sh .agents/siblings gate`. It runs the quick gate (`mise run ci:quick`) of every repository checked out beside this one that the change reaches, one at a time, with the render check of each one ai renders where ai changed and `mise run generate:check` where a sibling it reads changed; `sh .agents/siblings impact` lists them first, and why. A change to ai or schemas is done once every repository it reaches passes.
- CI runs on Depot for every push to Entire (`.depot/workflows/ci.yml`): `mise run ci:linux`, part of the gate, as one job, a check on the commit. The whole gate, `mise run ci` (tests and the build), runs only where you work. Pre-commit runs formatting and linting (`mise run ci:quick`). Run the gate yourself before you report a change done. `depot ci run list` and `depot ci logs <run>` read CI's runs, and `depot ci run --workflow .depot/workflows/ci.yml` runs CI's part on your uncommitted changes, with the Depot CLI `mise.toml` pins (an older one finds no repository behind an `entire://` remote).
- CI builds against the sibling commits `siblings.lock` pins. Pre-commit pins each sibling whose HEAD moved forward, and stops while a sibling has uncommitted work or a HEAD no remote branch holds, so a sibling's change is pushed before the commit that needs it; `CONTRIBUTING.md` says the rest, and `sh .agents/siblings status` shows the pins.
- A release of this repository runs with the rest of the workspace's, from ../platform (`mise run release`), and is a person's. `mise run version <X.Y.Z>` writes it into the files, and an agent may run it; `mise run ci:local` is the part of the gate CI cannot run, which the release runs on the commit it tags; `mise run release <X.Y.Z>` tags the pushed commit CI passed, publishes what a registry lacks and waits for the mirror, and run again it resumes where it stopped.
- Every push of `main` and of a release tag (`v*`) also reaches the read-only public mirror, https://github.com/mountaya/sdk-swift, which Depot CI pushes (`.depot/workflows/mirror.yml`); where it cannot, a person runs `bash .agents/mirror` from a clone, and nothing else writes it. Published metadata and links for readers name the mirror; contributors clone, push and review here.
- Review happens on Entire trails. Read one with `entire trail show <number>` and answer its findings with `entire trail finding` (the `address-findings` skill). Creating, approving and merging a trail is the person's.
- Entire's repository, trail, login and setup commands are the person's too: suggest them, never run them.

Claude Code runs `claude-opus-5-5` at effort `xhigh` with the plugins `mountaya-core@mountaya`, `entire@entire-skills`, `swift-lsp@claude-plugins-official`, all set in `.claude/settings.json`. Entire's own skills (search, recall, explain, review, address-findings) come with `entire@entire-skills` there, and `.agents/setup` installs them for Codex and Cursor.

<!-- mountaya-ai:tooling:end -->
