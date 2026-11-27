# skillsmd

A collection of Claude Code skills — self-contained markdown files that give Claude specialized knowledge for specific tools, platforms, and workflows.

## Documentation layout

Repository-wide and skillset documentation lives in this root `README.md`.
Every independent skill keeps its installation and usage overview in a
`README.md` at its own root. This convention applies to all skills and suites.

Agent workflows stay in `SKILL.md`; focused references, examples and executable
resources stay with the skill that uses them. Bundled upstream reference
snapshots retain their original layout and attribution.

## Third-party submodules

| Collection | Upstream | License |
|------------|----------|---------|
| [ai-design-skills](ai-design-skills/) | [elayadesign/ai-design-skills](https://github.com/elayadesign/ai-design-skills) | [MIT](ai-design-skills/LICENSE), copyright retained by upstream |
| [obsidian-skills](obsidian-skills/) — includes [defuddle](obsidian-skills/skills/defuddle/SKILL.md) | [kepano/obsidian-skills](https://github.com/kepano/obsidian-skills) | [MIT](obsidian-skills/LICENSE), copyright retained by upstream |
| [anthropics-skills](anthropics-skills/) — includes [webapp-testing](anthropics-skills/skills/webapp-testing/SKILL.md) | [anthropics/skills](https://github.com/anthropics/skills) | Per skill; [webapp-testing](anthropics-skills/skills/webapp-testing/LICENSE.txt) is Apache-2.0, copyright retained by upstream |
| [vibe-skills](vibe-skills/) — includes [citation-management](vibe-skills/bundled/skills/citation-management/SKILL.md) | [foryourhealth111-pixel/Vibe-Skills](https://github.com/foryourhealth111-pixel/Vibe-Skills) | [Apache-2.0](vibe-skills/LICENSE) repository license, copyright retained by upstream; `citation-management` declares MIT in its frontmatter |
| [modern-web-guidance](modern-web-guidance/) — includes [modern-web-guidance](modern-web-guidance/skills/modern-web-guidance/SKILL.md) | [GoogleChrome/modern-web-guidance](https://github.com/GoogleChrome/modern-web-guidance) | [Apache-2.0](modern-web-guidance/LICENSE), copyright retained by upstream |
| [google-colab-cli](google-colab-cli/) — vendored as [colab-operator](colab-operator/) | [googlecolab/google-colab-cli](https://github.com/googlecolab/google-colab-cli) | [Apache-2.0](colab-operator/LICENSE), copyright retained by upstream |

These collections are maintained upstream, not authored by this repository. Git always records each submodule at a specific commit; `obsidian-skills`, `anthropics-skills`, and `modern-web-guidance` also track upstream `main` for explicit updates.

After cloning this repository, fetch its contents with:

```bash
git submodule update --init --recursive
```

To update `obsidian-skills`, `anthropics-skills`, or `modern-web-guidance` to the latest upstream `main`:

```bash
git submodule update --init --remote obsidian-skills anthropics-skills modern-web-guidance
```

Commit the updated submodule pointer to share that version. Ordinary submodule initialization uses the recorded commit, not the latest branch tip.

### Vendored submodule skills

`npx skills add` shallow-clones this repository without submodules, so skills inside a submodule are invisible to it. `scripts/sync-submodule-skills.sh` copies selected submodule skills (plus the upstream `LICENSE`) into tracked directories at the repository root.

Hooks live in the versioned [`.githooks/`](.githooks/) directory. `.githooks/pre-commit` runs `scripts/sync-submodule-skills.sh --check` and blocks a commit when a tracked copy differs from its checked-out submodule.

**One-time setup per clone** (Git never installs hooks from a clone):

```bash
git submodule update --init --recursive
git config core.hooksPath .githooks
```

**Vendor a new submodule skill:**

1. Add the submodule: `git submodule add -b main <url> <submodule>`.
2. Append `"<submodule> <skill-dir-inside-submodule> <destination>"` to the `SKILLS` list in `scripts/sync-submodule-skills.sh`; the submodule must have a root `LICENSE`.
3. Run `scripts/sync-submodule-skills.sh`.
4. Add rows to the submodule and skill tables above and below, then `git add` the submodule, the script, the destination directory and `README.md`, and commit.

**Update vendored skills:**

- **Automatic:** `.github/workflows/sync-submodule-skills.yml` runs weekly (or via *Actions → Sync Submodule Skills → Run workflow*), bumps every submodule to upstream, re-syncs the copies and opens a PR. It requires *Settings → Actions → General → Allow GitHub Actions to create and approve pull requests*.
- **Manual:** `git submodule update --init --remote <submodule> && scripts/sync-submodule-skills.sh`, then commit the submodule pointer and the destination directory together.

## Skills

| Skill | Description |
|-------|-------------|
| [agentic-spec-driven-development](agentic-spec-driven-development/) | Risk-proportionate agentic SDD — scoped authority, behavioral contracts, brownfield amendments, handoffs and evidence-based completion |
| [architect-greenfield-codebase](architect-greenfield-codebase/) | Greenfield architecture scaled by consequence tiers T0-T2 — reversibility classes, ADR-lite, gates, stack/data/policy decisions, validation, repo foundations and a walking skeleton |
| [citation-management](vibe-skills/bundled/skills/citation-management/) | Upstream skill via `vibe-skills` — resolve DOI/PMID/arXiv IDs to BibTeX, validate metadata, deduplicate references, and format citations for scientific writing |
| [codeql](codeql/) | CodeQL security analysis — interprocedural taint tracking, database build, data extensions, SARIF processing across 10 languages |
| [colab-operator](colab-operator/) | Upstream skill vendored from `google-colab-cli` — operate Google Colab GPU/TPU sessions via the `colab` CLI: run code, sync files, export notebooks |
| [cook](cook/) | Composable agent orchestration — review loops, repeat passes, parallel races, vs comparisons, ralph task-list progression |
| [ctfd](ctfd/) | Develop, debug, deploy CTFd platform — plugins, themes, Docker stack, testing |
| [debate](debate/) | Bounded multi-agent debate for contested 2–4 position decisions — pinned debaters, steelman swap, judge synthesis |
| [defuddle](obsidian-skills/skills/defuddle/) | Upstream skill via `obsidian-skills` — extract clean Markdown from HTML pages with Defuddle CLI |
| [ds-data-compute](ds-data-compute/) | Data engineering, out-of-core scaling & GPU/cloud compute — Polars, Dask, Vaex, Zarr, CUDA/RAPIDS (`optimize-for-gpu`), Modal, host resource planning, DataLad (MIT, scientific-agent-skills) |
| [ds-eda-explainability](ds-eda-explainability/) | EDA, dimensionality reduction, explainability & graphs — exploratory profiling/audits, UMAP, SHAP, NetworkX (MIT, scientific-agent-skills) |
| [ds-ml-discovery](ds-ml-discovery/) | ML discovery, iteration & hypothesis search — Hugging Science, Arbor hypothesis tree refinement, HypoGeniC (MIT, scientific-agent-skills) |
| [ds-ml-frameworks](ds-ml-frameworks/) | Core ML & deep learning frameworks — scikit-learn, PyTorch Lightning, Hugging Face Transformers, PyTorch Geometric (MIT, scientific-agent-skills) |
| [ds-specialized-ml](ds-specialized-ml/) | Specialized ML paradigms — aeon, TimesFM, scikit-survival, Stable Baselines3, PufferLib, pymoo, PennyLane (MIT, scientific-agent-skills) |
| [ds-stats-bayesian](ds-stats-bayesian/) | Statistical modeling, Bayesian inference & experimentation — statsmodels, PyMC, statistical analysis, power analysis, experimental design (MIT, scientific-agent-skills) |
| [ds-visualization](ds-visualization/) | Data & scientific visualization — Matplotlib, Seaborn, publication-ready multi-panel figures and audits (MIT, scientific-agent-skills) |
| [webapp-testing](anthropics-skills/skills/webapp-testing/) | Upstream skill via `anthropics-skills` — drive and inspect a running local web app with Playwright (screenshots, DOM, console logs); pairs with test-engineering |
| [evaluating-enhancing-vulnerability-reasoning](evaluating-enhancing-vulnerability-reasoning/) | DAG-structured vulnerability reasoning (DAGVul) — causal fact/inference/sink graphs instead of linear chain-of-thought |
| [feature-engineering](feature-engineering/) | Time series feature engineering — calendar features, cyclical encoding, rolling stats, differencing |
| [fuzzgpt](fuzzgpt/) | History-driven LLM fuzzing (FuzzGPT-derived, arXiv:2304.02014) — mine bug history, auto-label buggy APIs, few-shot/zero-shot/retrieval edge-case generation, crash + differential oracles; target-agnostic, pairs with vuln-research |
| [bug-bounty-reporting](bug-bounty-reporting/) | Write concise, human-sounding bug bounty reports with direct-impact PoCs, claim-to-evidence gates, transactional cleanup, and frozen-snapshot independent verification |
| [bugbounty-poc-video-runner](bugbounty-poc-video-runner/) | Provisional — design a one-command, triager-friendly live security PoC video runner with staged evidence, expected-versus-actual output, negative control, optional UI pause, and cleanup proof |
| [glitchtip](glitchtip/) | Deploy, configure, integrate GlitchTip error tracking and uptime monitoring |
| [go-idiomatic](go-idiomatic/) | Everyday Go — value/storage semantics, errors, resources, loop captures, modules and tooling |
| [go-algorithms](go-algorithms/) | Go collections and 14 algorithm families — invariants, complexity, Unicode, overflow and mutation boundaries |
| [go-api-design](go-api-design/) | Generics, interface contracts, Go-native SOLID and consolidated creation/composition/behavior patterns |
| [go-concurrency](go-concurrency/) | Goroutines, channels, synchronization, bounded pipelines, cancellation, shutdown and race diagnosis |
| [go-stdlib](go-stdlib/) | Standard-library boundaries — I/O/files, text/encoding, time/networking, logging, flags, crypto and SQL |
| [go-tdd](go-tdd/) | Test-first Go — table/subtests, real boundaries, properties/fuzzing, synctest, benchmarks and test CI |
| [go-system-design](go-system-design/) | Go application architecture — packages/modules, CLI/services, configuration, transactions and lifecycle |
| [joern](joern/) | Joern CPG analysis — interprocedural dataflow, blast-radius mapping, sink hunting, callgraph queries across 14+ languages |
| [hermes-mr-watch](hermes-mr-watch/) | Safely configure remote Hermes GitLab MR lifecycle watchers over SSH |
| [hermes-self-evolution](hermes-self-evolution/) | Hermes Agent-style self-evolving loop — memory, session recall, skill creation, and skill patching |
| [huggingface](huggingface/) | Hugging Face Hub — condensed `hf` CLI reference and benchmark-driven best-model finder with device-fit filtering (derived from huggingface/skills, Apache-2.0) |
| [jev](jev/) | Write Jev judgment-model programs — noul/choice/score selection, instruction and criteria craft, minimal state, full HTTP API (POST /v1/systemone), confidence-gated composition, symptom-to-fix revision table |
| [llm-domain-speedrun](llm-domain-speedrun/) | LLM-assisted domain speedrun learning — structured protocol for rapidly bridging knowledge gaps |
| [ml-agents-rag-structured](ml-agents-rag-structured/) | ML agents, RAG & structured prompting — LangChain, LlamaIndex, CrewAI, AutoGPT, A-Evolve, Chroma, FAISS, Pinecone, Qdrant, Sentence Transformers, DSPy, Instructor, Outlines, Guidance (MIT, AI-Research-SKILLs) |
| [ml-architecture-data](ml-architecture-data/) | Model architectures, tokenization & data curation — LitGPT, TorchTitan, NanoGPT, Mamba, RWKV, HF Tokenizers, SentencePiece, NeMo Curator, Ray Data (MIT, AI-Research-SKILLs) |
| [ml-distributed-infra](ml-distributed-infra/) | Distributed training & GPU cloud infra — Accelerate, DeepSpeed, FSDP2, Megatron-Core, Lightning, Ray Train, Modal, SkyPilot, Lambda Labs (MIT, AI-Research-SKILLs) |
| [ml-emerging-techniques](ml-emerging-techniques/) | Emerging scaling & compression — MoE training, long-context RoPE/Ring Attention, knowledge distillation, model merging, pruning, speculative decoding (MIT, AI-Research-SKILLs) |
| [ml-eval-safety](ml-eval-safety/) | LLM evaluation & safety alignment — lm-eval, bigcode-eval, NeMo Evaluator, Prompt Guard, LlamaGuard, NeMo Guardrails, Constitutional AI (MIT, AI-Research-SKILLs) |
| [ml-finetuning-rl](ml-finetuning-rl/) | LLM fine-tuning & RL post-training — PEFT, Unsloth, Axolotl, LLaMA-Factory, TRL, GRPO, SimPO, OpenRLHF, veRL, Miles, Slime, TorchForge (MIT, AI-Research-SKILLs) |
| [ml-inference-optimization](ml-inference-optimization/) | Quantization, kernels & inference serving — AWQ, GPTQ, GGUF, bitsandbytes, HQQ, FlashAttention, vLLM, SGLang, TensorRT-LLM, llama.cpp (MIT, AI-Research-SKILLs) |
| [ml-interpretability](ml-interpretability/) | Mechanistic interpretability — TransformerLens, nnsight, pyvene activation patching/hooks, SAELens sparse autoencoders (MIT, AI-Research-SKILLs) |
| [ml-mlops-observability](ml-mlops-observability/) | ML experiment tracking & LLM observability — W&B, MLflow, TensorBoard, SwanLab, LangSmith, Arize Phoenix (MIT, AI-Research-SKILLs) |
| [ml-multimodal-robotics](ml-multimodal-robotics/) | Multimodal vision/audio & robotics VLA — CLIP, BLIP-2, LLaVA, SAM, Stable Diffusion, Whisper, AudioCraft, OpenPI, OpenVLA-OFT, Cosmos Policy (MIT, AI-Research-SKILLs) |
| [ml-research-workflow](ml-research-workflow/) | ML research lifecycle — autoresearch loop, ideation, ML/systems paper writing, academic plotting, conference talks, agent-native research artifacts (MIT, AI-Research-SKILLs) |
| [modern-web-guidance](modern-web-guidance/skills/modern-web-guidance/) | Upstream skill via `modern-web-guidance` — search and retrieve Baseline-aware modern web best practices (HTML/CSS/client-side JS) before implementing UI features |
| [oauth-audit](oauth-audit/) | OAuth 2.0/OIDC security audits — RFC 9700 checklist, PKCE/state/redirect handling, JWT claim review |
| [obsidian-spaced-repetition](obsidian-spaced-repetition/) | Manage Obsidian Spaced Repetition through the official CLI — flashcards, decks, review commands, and scheduling-safe note edits |
| [ofelia](ofelia/) | Docker job scheduler — cron for containers via INI files or Docker labels |
| [opengrep-rule-creator](opengrep-rule-creator/) | OpenGrep-first rule authoring — offline rule-writing docs, version-specific compatibility, four complex commented rules, and evidence-based publication gates |
| [parallel-search](parallel-search/) | Vendored third-party skill (normallygaussian, via clawdbot/skills) — Parallel API web search with ranked, LLM-optimized excerpts |
| [photon-geocoder](photon-geocoder/) | Geocoding, reverse geocoding, and address autocomplete via Photon/OSM API |
| [python-idiomatic](python-idiomatic/) | Everyday Python/guidelines — object semantics, `locals()`, iteration, exceptions, imports, environments and tooling |
| [python-algorithms](python-algorithms/) | Collection selection and all 17 Python algorithm patterns with invariants, complexity and boundary cases |
| [python-stdlib](python-stdlib/) | Standard-library APIs — iterators/caching, files/time, serialization/regex, AST source analysis, records, cleanup and processes |
| [python-api-design](python-api-design/) | Python API contracts — compatibility, type-checker coverage, typing, dataclasses, composition and class mechanics |
| [python-concurrency](python-concurrency/) | Threads, processes, asyncio/TaskGroup early exit, cancellation, backpressure, shutdown, free threading and interpreter isolation |
| [python-performance](python-performance/) | Profiling, fair benchmarks and measured optimization — CPU, memory, algorithms, concurrency, I/O, databases and numerical workloads; concise workflow with topic references |
| [python-tdd](python-tdd/) | Test-first Python — red-green-refactor, pytest/unittest, fixtures/doubles, properties, real boundaries and test CI |
| [python-system-design](python-system-design/) | Python application architecture — packages/workspaces, durable jobs, transactions, configuration, deployment and operations |
| [python-exploitation](python-exploitation/) | Offensive Python & CTF — pyjail/sandbox escape, builtins recovery, import/char blacklist bypass, pickle/marshal RCE, Jinja2/RestrictedPython SSTI, PEP 578 audit-hook bypass, bytecode crafting, 3.8–3.13 internals |
| [react-hooks-state](react-hooks-state/) | React Effects (and when not to use them), derived state, `useEffectEvent`, refs, custom hooks, `useState`/`useReducer`, Context, Redux/Zustand/Jotai — community-verified, with a skill-myths table |
| [react-performance](react-performance/) | Measure-first React performance — Profiler, re-render mechanics, `memo`/`useMemo`/`useCallback`, React Compiler 1.0, `<Activity>`, code splitting, virtualization, bundles, transitions, INP |
| [react-components-typescript](react-components-typescript/) | React component design — composition, props, keys and identity, error boundaries, conditional rendering, forms, exports, and TypeScript with React |
| [react-server-data](react-server-data/) | React data and server — fetching races, TanStack Query v5, Server Components, Server Functions security (DAL, `server-only`), React 19 Actions/`use`/`useOptimistic`, Suspense and hydration |
| [react-testing-a11y](react-testing-a11y/) | React Testing Library, user-event, MSW, `act`, Playwright handoff, plus accessible semantics, ARIA, focus management, axe limits and WCAG 2.2 |
| [reuse-first-swe-research](reuse-first-swe-research/) | Reuse-first software engineering research — adaptive new/existing-system investigation, verified implementation discovery, weighted FI/CR/LR/CoR evaluation, and minimum-reinvention solution planning |
| [search-driven-development](search-driven-development/) | Search before building — ask who defines each new unit's cases: write repo-defined code directly, call a named function or search installed packages, the registry and GitHub before hand-rolling anything a format, protocol, standard, human input, timing or an irreversible mistake defines; premise check, licence-aware borrowing, evidence levels and a reuse log written before the first edit |
| [search-driven-development-augment](search-driven-development-augment/) | Write repository index entries for search-driven-development — fixed five-paragraph format, source-verified facts, routing tests, and a pipeline for building a whole index |
| [security-fix-oracle](security-fix-oracle/) | Mine a repo's git history into a labeled, leakage-free security-fix dataset — Haiku/Sonnet triage, merge-safe diff fetch, gold/weak tiers, CVSS 3.1 (LLM vector + procedural score), SZZ vulnerability-introducer attribution + skill-gap; runnable harness included |
| [scrape-code-vulnerability-corpus](scrape-code-vulnerability-corpus/) | Collect a deduplicated, non-academic vulnerability-writeup corpus for one named language (no language, no scan) — SQLite store with constraint-enforced provenance, CWE claimed vs mapped, link and pinned-source recovery, blind review sampling, SSRF-guarded fetch, tool-less reader against prompt injection, leak-free training export; runnable `corpus.py` with offline `selfcheck` included |
| [skill-smell-checker](skill-smell-checker/) | Audit all 26 SKILL.md smells from arXiv:2607.01456 — 5 deterministic harness checks plus 21 evidence-backed semantic checks |
| [sink-research-orchestrator](sink-research-orchestrator/) | Orchestrate parallel research swarms for unseen sink languages/techniques — lane decomposition, structured JSON citations, quality gates |
| [skillsmp-search](skillsmp-search/) | Search 11,000+ community skills and install them locally |
| [rust-guidelines](rust-guidelines/) | Compact Rust API and engineering checklist — topic-based disclosure, explicit contracts, opt-in memory profiles, and verification |
| [rust-idiomatic](rust-idiomatic/) | Ownership and lifetimes, errors, iterators, strings, standard-library usage, and everyday Cargo/tooling workflows |
| [rust-algorithms](rust-algorithms/) | Collection selection and 17 algorithm patterns with Rust-specific invariants, complexity, and boundary cases |
| [rust-api-design](rust-api-design/) | Rust-native API design — enums versus traits, builders, typestate, newtypes, composition, and consolidated design patterns |
| [rust-type-diagnostics](rust-type-diagnostics/) | Advanced Rust type diagnosis — coercion sites and generic barriers, reference patterns, implied lifetime bounds, variance, exact `Any` downcasts, trait upcasting, and drop checking |
| [rust-concurrency](rust-concurrency/) | Threads, Send/Sync, locks, channels, async coordination, cancellation, shutdown, backpressure, and Rayon |
| [rust-performance](rust-performance/) | Writing and reviewing fast Rust plus evidence-first optimization — allocation/reuse, iterators, layout, hashing, async/backpressure, build profiles, Clippy gates, baselines, profiling, benchmarks, contention, and NUMA triage |
| [rust-tdd](rust-tdd/) | Test-first Rust development — red-green-refactor, regression fixes, property tests, test doubles, coverage, and testable design |
| [rust-macros](rust-macros/) | Declarative and procedural macros — matching, hygiene, generated APIs, diagnostics, expansion, and testing |
| [rust-safety](rust-safety/) | Rust safety/security review — unsafe and FFI proofs, availability/resource limits, input/OS boundaries, concurrency invariants, and verification |
| [rust-wasm](rust-wasm/) | Browser WebAssembly and WASI/components — targets, JS bindings, boundary contracts, packaging, deployment, and testing |
| [ssrf-testing](ssrf-testing/) | SSRF testing and prevention — detection, cloud metadata exploitation, filter bypass, defense strategies |
| [tavily-web](tavily-web/) | Web search, extraction, crawling, and AI-powered research via Tavily API (curl only) |
| [telethon-development](telethon-development/) | Telethon MTProto client — FloodWait handling, mocking, session management, DB integration |
| [test-engineering](test-engineering/) | Framework-agnostic test strategy and quality review — Security TDD, threat-driven abuse/regression tests, oracle independence, assertion strength, flaky-test triage, coverage vs. mutation |
| [tri-model-consensus](tri-model-consensus/) | Tri-model adversarial consensus — route tasks to Claude+Codex+Gemini, cross-grade discrepancies, merge the strongest output |
| [typescript-language-runtime](typescript-language-runtime/) | TypeScript language and runtime — nullish handling, functions/classes, modules, runtime validation and execution compatibility |
| [typescript-type-modeling](typescript-type-modeling/) | Domain types and generic APIs — discriminated unions, narrowing, utility types, mapped/conditional types and compiler contracts |
| [typescript-collections](typescript-collections/) | Collections and runtime APIs — queues/heaps, equality, ownership, iterators, Unicode, binary data, JSON, dates and cloning |
| [typescript-algorithm-patterns](typescript-algorithm-patterns/) | All 17 TypeScript algorithm families — pattern selection, invariants, complexity, mutation and boundary cases |
| [typescript-async-concurrency](typescript-async-concurrency/) | Promises and bounded work — ordering, failure propagation, cancellation, retries, queues, debounce and async iteration |
| [typescript-tooling-tdd](typescript-tooling-tdd/) | Project-aware TypeScript tooling and test-first development — compiler coverage/performance, package consumers, tests, CI and regressions |
| [typescript-maintainable-design](typescript-maintainable-design/) | SOLID and focused TypeScript refactoring — dependency boundaries, behavior contracts, shared state, errors and import cycles |
| [typescript-design-patterns](typescript-design-patterns/) | Practical selection and implementation of 22 creational, structural and behavioral patterns with lifecycle checks |
| [typescript-interview-review](typescript-interview-review/) | TypeScript interview reasoning — compiler/runtime distinctions, narrowing, variance, inference, overloads and counterexamples |
| [ui-taste](ui-taste/) | Vendored third-party skill (Uizze, Apache-2.0 + MIT notices) — anti-ui-slop playbooks for web and iOS: research → image-first target → 1:1 build → evidence-backed visual verification, plus web/native audits |
| [universal-research-orchestrator](universal-research-orchestrator/) | Domain-agnostic 5-phase research pipeline — parallel 8–12 lane search, synthesis, citation, validation, source archival for exhaustive research tasks |
| [universal-skill-finder](universal-skill-finder/) | Search SkillsMP + skills.sh in one pass — merged results table with a Market column showing where each skill was found (skillsmp / skills.sh / both) |
| [vast-experiment-ops](vast-experiment-ops/) | Operate and report Vast.ai GPU experiments — TF32 FP32-equivalence failures on CUDA, SSH-banner-corrupted JSON metrics, accurate held-out/test-scope claims |
| [vuln-research](vuln-research/) | Vulnerability research, security auditing, code analysis — 30+ attack domains, 12-language sink catalog, SAST/DAST, chaining, PoC/report |
| [web-performance-optimization](web-performance-optimization/) | Lighthouse scores, Core Web Vitals, page load and rendering optimization |
| [zero-dof](zero-dof/) | Zero-DOF programming — executable oracles, opposing constraints, mandatory playbooks, gaming prevention for LLM coding agents |
| [zeroclaw](zeroclaw/) | Build, configure, deploy ZeroClaw AI agent infrastructure |

## Go skill suite

Seven task-oriented skills consolidate the [15 StructWeave Go guides](https://github.com/nirajkvinit/StructWeave-Algorithms/tree/e2a796e212d431c906c85957ea3c203ce0e2218f/languages/golang),
pinned at commit `e2a796e212d431c906c85957ea3c203ce0e2218f`.
Each bundle installs independently and includes a concise `SKILL.md`, local
topic references, installation/usage README, executable examples, source/correction
map and upstream MIT notice.

| Macro-topic | Skill | Source chapters |
|---|---|---|
| Language, idioms and everyday tooling | [go-idiomatic](go-idiomatic/) | 01 syntax, 05 idioms; language traps/anti-patterns from 07/12 |
| Data structures and algorithms | [go-algorithms](go-algorithms/) | 02 collections, 04 algorithm patterns |
| Generics, API contracts and design patterns | [go-api-design](go-api-design/) | 06 generics, 08 SOLID, 09–11 creation/structural/behavioral patterns |
| Concurrency and coordination | [go-concurrency](go-concurrency/) | 03 concurrency; relevant sections of 07/12/14 |
| Standard-library boundaries | [go-stdlib](go-stdlib/) | 14 standard library, with topic-specific handoffs |
| Test-driven development | [go-tdd](go-tdd/) | 15 TDD; tests/tooling from 03/05/12/14 |
| Application and service architecture | [go-system-design](go-system-design/) | 13 system design; package-design pitfalls from 12 |

Consolidation decisions:

- Group by activation task, not chapter; distribute traps and anti-patterns beside
  their fixes. Keep generics/interface contracts with API design and TDD standalone.
- Keep `SKILL.md` focused on routing, workflow, essential guardrails and versions;
  detailed examples and pattern catalogues load from local references.
- Preserve all actual source topics, not unsupported claims: chapter 04 advertises
  17 patterns but contains 14 named algorithm families. Record this discrepancy
  rather than invent three families. Correct EOF-with-data, iterator, JSON,
  cancellation, loop-version and stable synctest API mistakes in the relevant bundle.
- Use optional named handoffs, not sibling-file dependencies. Examples have isolated
  stdlib-only modules declaring Go 1.25.0; individual API/language gates are explicit.

Run each bundle's documented commands from its `examples/` directory. Existing CI
discovers `SKILL.md` files automatically; no hand-maintained manifest is added.

### Go suite review and verification

Verified on 2026-10-29 with `go1.26.10-X:nodwarf5 linux/amd64`:

- Two independent correctness reviewers covered all seven bundles; a separate
  concision reviewer covered every entrypoint. Confirmed findings were fixed.
- Concision edits preserve frontmatter triggers, routing, high-risk rules,
  completion requirements and local reference coverage. Detailed algorithm version
  history now routes directly to its existing reference section.

| Measure | Before review | After review | Reduction |
|---|---:|---:|---:|
| Combined `SKILL.md` body words | 4,141 | 3,792 | 8.4% |

- All seven isolated copies passed metadata, upstream-notice and the five static
  skill-smell checks; 315 local documentation links/anchors resolved without siblings.
- All seven `go test -race -count=1 -timeout=60s ./...` suites and `go vet ./...`
  passed. Tests reported 59 top-level test/example/fuzz targets, with 121 passing
  entries including subtests/seeds. The algorithm oracle also covers 1,573 cases.
- All seven real demos passed, including temporary-file operations, bounded worker
  shutdown, stdin parsing and a self-stopping loopback HTTP exchange.
- The TDD exact-boundary mutant failed at the intended assertion; restoration
  passed. A five-second, two-worker native fuzz campaign passed.
- Vet exposed unkeyed external struct literals; correctness review exposed ignored
  stdout errors. The latter reproduced in five demos before repair. All seven
  now fail with the expected write error against Linux `/dev/full`.

Minimum-version Go 1.25 execution, other OSes, live SQL drivers/databases,
production durability/load, benchmarks and every Markdown-only recipe remain
unverified. Static review and finite race/fuzz runs are not universal proofs.

Linux stdout regression probe, from the repository root (Python 3 plus Go 1.25+):

```sh
python3 - <<'PY'
import os
from pathlib import Path
import subprocess

names = ("idiomatic", "algorithms", "api-design", "concurrency", "stdlib", "tdd", "system-design")
env = dict(os.environ, GOWORK="off", GOTOOLCHAIN="local",
           LINECOUNT_MAX_BYTES="1048576", LINECOUNT_TIMEOUT="3s")
for name in names:
    command = ["go", "run", "./cmd/demo"]
    if name == "system-design":
        command.append("demo")
    data = '{"name":"Ada","limit":3}\n' if name == "stdlib" else None
    with open("/dev/full", "w") as sink:
        result = subprocess.run(command, cwd=Path(f"go-{name}/examples"), env=env,
                                input=data, text=True, stdout=sink,
                                stderr=subprocess.PIPE, timeout=30)
    assert result.returncode != 0 and "no space left on device" in result.stderr, (
        name, result.returncode, result.stderr)
    print(f"go-{name}: output failure propagated")
PY
```

## Python skill suite

Seven task-oriented skills consolidate the [17 StructWeave Python guides](https://github.com/nirajkvinit/StructWeave-Algorithms/tree/0b88a786ef09681717a805d9f7e0b195ab610f6c/languages/python),
pinned at Python-content commit `0b88a786ef09681717a805d9f7e0b195ab610f6c`.
Each bundle installs independently and contains its own progressive references,
usage/installation README, runnable examples, source/adaptation map, and upstream
MIT notice. The existing `python-exploitation` skill remains separate and unchanged.

[python-performance](python-performance/) complements the suite with measured
optimization: a compact workflow, ten on-demand references, primary-source guidance
and a dependency-free environment capture helper. It installs independently.

| Macro-topic | Skill | Source chapters |
|---|---|---|
| Language, idioms and everyday tooling | [python-idiomatic](python-idiomatic/) | 01 syntax, 03 idioms; general tooling from 08; language pitfalls from 13–14 |
| Data structures and algorithms | [python-algorithms](python-algorithms/) | 02 collections, all 17 patterns in 04; algorithm APIs from 05 |
| Standard-library boundaries | [python-stdlib](python-stdlib/) | 05 utilities, 16 production standard library |
| Typing, API contracts and design patterns | [python-api-design](python-api-design/) | 06 typing, 09 SOLID, 10–12 creational/structural/behavioral patterns; class pitfalls from 13–14 |
| Concurrency and parallel execution | [python-concurrency](python-concurrency/) | 07 concurrency/async; relevant traps from 13–14 |
| Test-driven development | [python-tdd](python-tdd/) | 17 TDD; testing/test CI from 08 and test pitfalls from 13 |
| Application and service architecture | [python-system-design](python-system-design/) | 15 system design |

Consolidation decisions:

- Group by activation task; distribute interview traps and anti-patterns to the
  relevant domain rather than create overlapping skills.
- Keep typing/SOLID/patterns together as API contracts, separate from service
  runtime, transaction and deployment boundaries.
- Merge the two stdlib catalogues; keep algorithm invariants in python-algorithms.
- Keep TDD standalone; general environment/debug/lint/profiling stays in
  python-idiomatic, while test execution and test CI belong to python-tdd.
- Keep bundles independent, preserve explicit version gates, and record source
  corrections instead of copying forecasts or universal safety/speed claims.

Run the `python3 -m doctest` commands in each bundle's README from the checkout or
an isolated copied bundle. Non-doctest framework, process, static-checker and
optional-dependency recipes declare their prerequisites separately. Existing CI
discovers `SKILL.md` files automatically; no hand-maintained manifest is added.

### Authoring review

Reviewed against [Anthropic's skill authoring guidance](https://platform.claude.com/docs/en/agents-and-tools/agent-skills/best-practices).
The initial concision review kept routing, workflows and essential guards in the
entrypoints; detailed examples and API catalogues load on demand. Its 26 references
were directly reachable from their skills. The later API/system-design refresh
below adds three focused references and preserves direct routing.

| Measure | Before review | After review | Reduction |
|---|---:|---:|---:|
| Combined `SKILL.md` body words | 7,605 | 3,629 | 52.3% |

Unique examples were moved intact; only the duplicate mutable-default example and
generic return-42 TaskGroup example were removed. Descriptions retain the repository's
required `Use when` opening rather than adopting the guide's third-person preference.

### Stable Python baseline and community curation

The 2026-11-03 revision targets **CPython 3.15**, with **3.15.2** verified as the
latest final release on the [Python release page](https://www.python.org/downloads/release/python-3152/).
It covers `python-idiomatic`, `python-tdd`, `python-concurrency`, `python-stdlib`,
`python-performance`, and `python-algorithms`. Use the current stable baseline for
new examples; preserve an existing application's declared compatibility contract
when applying the guidance. At the next refresh, verify the latest final release
and its versioned documentation before changing the baseline.

The supplied community audit served as a candidate list. Selected source files
were read and their useful claims checked against primary documentation and
focused runtime evidence. Each bundle's README or source reference records the
consulted sources and adoption decisions; mutable source URLs are not presented
as verified commit pins. Existing upstream attribution is retained.

| Skill | Selected improvements |
|---|---|
| [python-idiomatic](python-idiomatic/) | Unicode comparison contracts, iterator consumption, exception lifetime, import effects, linter enforcement, and relevant 3.15 changes |
| [python-tdd](python-tdd/) | Falsifiable properties and counterexample triage, false-green checks, scoped mutation, measured flake diagnosis, and real transaction effects |
| [python-concurrency](python-concurrency/) | Owned async-generator cleanup, task/cancellation state, bounded executors, AnyIO/Trio distinctions, and current interpreter/build contracts |
| [python-stdlib](python-stdlib/) | Runtime removals, civil-time boundaries, temporary publication, CSV distinctions, SQLite ownership, and subprocess lifecycle |
| [python-performance](python-performance/) | Profile interpretation, bounded capture, A/A calibration, representative comparisons, test-suite diagnosis, and non-heap resource leaks |
| [python-algorithms](python-algorithms/) | DP cache/state budgets, bounded bitset reachability, 0–1 BFS, ordered-query choices, string-search selection, and streaming top-k |

Retain language/library requirements as requirements. Express workload-dependent
guidance as a decision with preconditions and a check. Treat style and tool choices
as repository conventions unless a concrete correctness consequence applies.
This excludes blanket bans on valid constructs, universal library migrations,
fixed profiler-overhead percentages and machine-independent iteration budgets.

The six entrypoints remain **70–83 lines**, with **3,126 body words combined**
(2,946 before this revision). Detailed guidance lives in **30 directly routed
references**. Two new references cover stdlib runtime migration and string search/
selection; the original seventeen algorithm families remain represented.

### Python suite verification

#### 2026-11-03 community curation

Executed on **CPython 3.15.2**, ordinary GIL-enabled Linux x86-64:

| Bundle | Passing executable documentation examples |
|---|---:|
| python-idiomatic | 92 |
| python-tdd | 40 |
| python-concurrency | 52 |
| python-stdlib | 121 |
| python-algorithms | 279 |
| **Total** | **584** |

- Ran the examples from isolated copies of the bundles. All six bundles passed
  the skill-creator validator, repository frontmatter conventions, the five
  deterministic skill-smell checks and local file/anchor checks. Existing
  upstream notices were verified unchanged.
- Eight complete pytest/Hypothesis recipe tests and one contradictory-assumption
  control passed with **pytest 9.2.0** and **Hypothesis 6.170.14**. The threshold
  mutation failed at its intended assertion; restoring it passed all 17 checks.
- Algorithm implementations matched independent bounded oracles in **9,814
  comparisons**: subset sums, 0–1 shortest paths, streaming top-k and running
  medians. This verifies the exercised input domain, not arbitrary inputs.
- The performance environment helper and tracing/sampling command-line interfaces
  passed their focused checks. These checks do not establish an optimization gain.
- Spawn process-pool and interpreter-executor smoke checks passed. The explicit
  forkserver smoke was blocked by sandbox permissions for its AF_UNIX listener;
  it is not recorded as passing. Windows, free-threaded execution, optional
  framework/numerical stacks and production profiling were not runtime-validated.
- Version-sensitive examples include actual DST gap/fold/day-length cases,
  SQLite rollback/closing and async-generator closure. The interpreter-transfer
  reference records a documentation/runtime discrepancy observed on this exact
  build instead of promising an unverified transfer contract.
- Three fresh-context exercises used the revised skills: Unicode adjacent-run
  grouping with test-first evidence (**18 tests**), owned async-generator cleanup
  and civil-day intervals (**31 tests**), and streaming top-k with independent
  oracles and a fair comparison (**11 test methods**). The performance exercise
  rejected unmatched timings and reported workload-specific regressions instead
  of claiming a universal speedup. Temporary exercise implementations remain
  outside the skill bundles.

#### Earlier concision review

Verified on 2026-10-23 with CPython 3.14.8:

- Two independent final reviews covered all seven bundles; no actionable findings
  remain. All entrypoints passed YAML and the five static skill-smell checks.
- Isolated installs passed 693 doctest checks and 247 local link/anchor checks;
  licenses and all retained executable fences match the reviewed baseline.
- Eight pytest/Hypothesis cases, `spawn`/`forkserver` process pools and the
  interpreter-executor recipe passed. The relocated threshold mutant failed at
  the intended boundary, then the original passed. Both concurrency regressions
  remain exercised.
- Seven fresh-context routing probes selected the intended skill and reference.
  These probes do not establish Haiku/Sonnet/Opus cross-model effectiveness.
- Older Python versions, Windows, free-threaded builds, optional frameworks/brokers,
  static-checker acceptance and production deployment remain unverified.

### API and system-design refresh

On **2026-11-03**, [python-api-design](python-api-design/) and
[python-system-design](python-system-design/) were selectively refreshed against
community proposals and primary documentation. New-project guidance targets
stable **Python 3.15**, checked against [CPython 3.15.2](https://www.python.org/downloads/release/python-3152/);
existing projects retain their declared version floor until an explicit migration.

The API router is 81 lines with seven references; the system router is 91 lines
with four references. The additions are API evolution, checker operations, and
deployment/operations. Each bundle's README records what was adopted, corrected,
declined and verified, without importing framework scaffolds or duplicate guides.

Standalone copies passed **178 API and 15 system doctest checks** on CPython
3.15.2. The default-migration example also passed focused positive/negative mypy
2.4.1 checks. These results do not establish live broker, database-server,
container, framework or generated-client behavior. A scoped
[CI workflow](.github/workflows/validate-python-design.yml) reruns both bundles'
stdlib examples outside the checkout on the latest Python 3.15 patch release.

### Horizontal modern-Python guidance integration — 2026-11-03

The review of Python 3.13–3.15 was integrated **by activation task** into
existing, independently usable skills; no new chronological "modern Python"
skill or broad overlapping `python-guidelines` entrypoint was added.
The inspected repository had no existing `python-guidelines` directory to
delete or move. General coding, semantics, style and review guidance belongs
to `python-idiomatic`; specialized typing, concurrency, stdlib, packaging
and performance procedures remain with their established owners.

Selected, primary-source-checked changes:

| Owner | Changes |
|---|---|
| `python-idiomatic` | PEP 667 locals snapshots; first-use lazy-import thread/context and 3.15 compatibility mechanism; corrected `-X disable-remote-debug`; optional performance handoff |
| `python-concurrency` | Python 3.15 `TaskGroup.cancel()` body/child early-exit and owned cleanup example |
| `python-stdlib` | Filesystem predicates versus `stat` errors and cached `Path.info`; separately routed AST construction and source-analysis compatibility guide |
| `python-api-design` | `TypeIs` iff predicate obligations and PEP 695 runtime alias/unsafe-fix distinction |
| `python-system-design` | Python 3.15 `.start` / deprecated executable `.pth` auditing; native `uv.lock` versus PEP 751 export; locked versus frozen synchronization |

The source report is a discovery aid rather than a release authority.
Keep the current project's supported interpreter/toolchain instead of
automatically adopting the newest syntax. The scoped
[Python examples CI](.github/workflows/validate-python-design.yml) covers
the five affected skill bundles on Python 3.15 from isolated copies, including
the new behavior examples. Other runtime/OS/dependency combinations remain
separate verification obligations. Source and correction details are in each
skill's own README.

## Rust skill suite

Eight task-oriented skills consolidate the [18 StructWeave Rust guides](https://github.com/nirajkvinit/StructWeave-Algorithms/tree/49e7f127eaf0fc71694a4b53f31ac3a2b8cdb168/languages/rust).
The existing `rust-performance` remains the ninth Rust skill; it owns performance
writing/review and measured optimization, with detailed guidance loaded by topic.

The compact [rust-guidelines](rust-guidelines/) checklist complements these nine
skills with API and engineering review guidance; its six references load by topic.

[rust-type-diagnostics](rust-type-diagnostics/) adds focused compiler/type
reasoning drawn from a full review of *Advanced Rust* and checked against primary
Rust documentation. Its four topic references cover coercions and patterns,
implied bounds and variance, type erasure, and drop checking. It hands ordinary
ownership, API design, concurrency, performance, and unsafe/FFI work back to the
existing skills rather than repeating their workflows. The source book is not
bundled; original examples and a correction/source map are included.

| Catalogue chapters | Primary destination |
|---|---|
| 01 syntax, 02 ownership, 05 idioms, 17 standard library | `rust-idiomatic`; synchronization routes to `rust-concurrency` |
| 03 data structures, 04 algorithm patterns | `rust-algorithms` |
| 06 concurrency | `rust-concurrency` |
| 07 tooling | General project workflow in `rust-idiomatic`; test execution and test CI in `rust-tdd` |
| 08 SOLID, 09–11 design patterns, 12 anti-patterns | `rust-api-design`; domain-specific pitfalls live beside the relevant workflow |
| 13 interview traps | Distributed into the corresponding domain references, not a separate interview skill |
| 14 macros | `rust-macros` |
| 15 unsafe/FFI, expanded with Rust-specific safety/security review | `rust-safety` |
| 16 WebAssembly | `rust-wasm` |
| 18 test-driven development | `rust-tdd` |

Consolidation decisions:

- Group by activation task, not by textbook category. Syntax and standard-library
  tables are references; SOLID and GoF categories inform concrete API choices.
- Keep TDD standalone: test-first development is a workflow, not a Cargo option.
- Keep macros, unsafe/FFI, and Wasm separate: generated syntax, native memory
  safety, and target/runtime integration require different checks.
- Preserve individual installation: each new bundle contains its references,
  source attribution, and the upstream MIT notice. Handoffs name optional skills
  rather than requiring sibling directories.
- Treat StructWeave as source material, not a correctness oracle. Adapted guidance
  records preconditions and version assumptions; unsupported empirical claims and
  blanket performance prescriptions are not carried over.

Each new skill's README documents checkout-based installation and example checks.
The existing CI discovers `SKILL.md` files automatically for validation and manifest
generation; no hand-maintained skill manifest is required.

### Rust suite verification

Verified on 2026-10-11 with Rust 1.98.1:

- Eight independent reviewer audits completed. The macro review found a generated
  primitive-name shadowing defect; the corrected recipe includes a downstream
  regression case, reproduced failing before the fix and passing afterward.
- All eight bundles passed YAML metadata, upstream-notice, and isolated-copy
  installation checks; 133 local documentation links resolved without siblings.
- 71 Rustdoc checks passed across 24 documents, including intentional compile
  failures. The TDD example's documented boundary bug produced the intended
  assertion failure.
- The complete procedural-macro Cargo consumer and real C-to-Rust ABI caller ran
  successfully. Browser/WASI runtimes, Miri, sanitizers, and other optional
  ecosystem recipes were not executed; their prerequisites and commands remain
  explicit in the relevant references. This is not an MSRV certification.

### Selective Rust rule review

On 2026-10-29, reviewed all 265 rules in
[leonardomso/rust-skills](https://github.com/leonardomso/rust-skills/tree/fd2a861ab0406a4ac536a55274d14ea6fd1ca9c9).
Selected additions cover async tracing, `watch` races, async callback bounds,
`Borrow` semantics, Serde contracts, build-script inputs, lint expectations, and
package/API compatibility checks. They live in existing references with primary
documentation links; the upstream rule corpus is not bundled.

The performance entry was reduced from 406 to 139 lines while preserving writing,
review, and measurement workflows. Corrected examples distinguish async locks,
true/false sharing, ABI constraints, and SIMD requirements. Six dependency-free
performance Rustdoc examples passed on Rust 1.85.0 (edition 2024), including empty,
uneven, and overprovisioned worker partitions. A fresh-context concurrency review
caught the intended tracing and `watch` defects; this is a focused check, not an
effectiveness benchmark across models.

## TypeScript skill suite

Nine task-oriented skills consolidate the [16 StructWeave TypeScript guides](https://github.com/nirajkvinit/StructWeave-Algorithms/tree/e2a796e212d431c906c85957ea3c203ce0e2218f/languages/typescript),
pinned at commit `e2a796e212d431c906c85957ea3c203ce0e2218f`. Reviewed on 2026-10-29.

| Macro-topic | Skill | Source chapters |
|---|---|---|
| Language and runtime foundations | [typescript-language-runtime](typescript-language-runtime/) | [01 Syntax quick reference](https://github.com/nirajkvinit/StructWeave-Algorithms/blob/e2a796e212d431c906c85957ea3c203ce0e2218f/languages/typescript/01-syntax-quick-reference.md); [07 Modern TypeScript](https://github.com/nirajkvinit/StructWeave-Algorithms/blob/e2a796e212d431c906c85957ea3c203ce0e2218f/languages/typescript/07-modern-typescript.md) |
| Type modeling and generic APIs | [typescript-type-modeling](typescript-type-modeling/) | [03 Type system mastery](https://github.com/nirajkvinit/StructWeave-Algorithms/blob/e2a796e212d431c906c85957ea3c203ce0e2218f/languages/typescript/03-type-system-mastery.md); [05 Utility types and generics](https://github.com/nirajkvinit/StructWeave-Algorithms/blob/e2a796e212d431c906c85957ea3c203ce0e2218f/languages/typescript/05-utility-types-generics.md) |
| Collections and standard-library APIs | [typescript-collections](typescript-collections/) | [02 Data structures](https://github.com/nirajkvinit/StructWeave-Algorithms/blob/e2a796e212d431c906c85957ea3c203ce0e2218f/languages/typescript/02-data-structures.md); [15 Standard-library essentials](https://github.com/nirajkvinit/StructWeave-Algorithms/blob/e2a796e212d431c906c85957ea3c203ce0e2218f/languages/typescript/15-std-library-essentials.md) |
| Algorithmic problem solving | [typescript-algorithm-patterns](typescript-algorithm-patterns/) | [04 Interview patterns](https://github.com/nirajkvinit/StructWeave-Algorithms/blob/e2a796e212d431c906c85957ea3c203ce0e2218f/languages/typescript/04-interview-patterns.md) |
| Asynchrony and concurrency | [typescript-async-concurrency](typescript-async-concurrency/) | [06 Async patterns](https://github.com/nirajkvinit/StructWeave-Algorithms/blob/e2a796e212d431c906c85957ea3c203ce0e2218f/languages/typescript/06-async-patterns.md); [15 Standard-library essentials](https://github.com/nirajkvinit/StructWeave-Algorithms/blob/e2a796e212d431c906c85957ea3c203ce0e2218f/languages/typescript/15-std-library-essentials.md) (async portions) |
| Tooling, testing and TDD | [typescript-tooling-tdd](typescript-tooling-tdd/) | [08 Tooling and testing](https://github.com/nirajkvinit/StructWeave-Algorithms/blob/e2a796e212d431c906c85957ea3c203ce0e2218f/languages/typescript/08-tooling-testing.md); [16 Test-driven development](https://github.com/nirajkvinit/StructWeave-Algorithms/blob/e2a796e212d431c906c85957ea3c203ce0e2218f/languages/typescript/16-test-driven-development.md) |
| Maintainable architecture and code quality | [typescript-maintainable-design](typescript-maintainable-design/) | [09 SOLID principles](https://github.com/nirajkvinit/StructWeave-Algorithms/blob/e2a796e212d431c906c85957ea3c203ce0e2218f/languages/typescript/09-solid-principles.md); [13 Anti-patterns and best practices](https://github.com/nirajkvinit/StructWeave-Algorithms/blob/e2a796e212d431c906c85957ea3c203ce0e2218f/languages/typescript/13-anti-patterns-best-practices.md) |
| Design-pattern selection and implementation | [typescript-design-patterns](typescript-design-patterns/) | [10 Creational patterns](https://github.com/nirajkvinit/StructWeave-Algorithms/blob/e2a796e212d431c906c85957ea3c203ce0e2218f/languages/typescript/10-design-patterns-creational.md); [11 Structural patterns](https://github.com/nirajkvinit/StructWeave-Algorithms/blob/e2a796e212d431c906c85957ea3c203ce0e2218f/languages/typescript/11-design-patterns-structural.md); [12 Behavioral patterns](https://github.com/nirajkvinit/StructWeave-Algorithms/blob/e2a796e212d431c906c85957ea3c203ce0e2218f/languages/typescript/12-design-patterns-behavioral.md) |
| Interview reasoning and diagnostics | [typescript-interview-review](typescript-interview-review/) | [14 Interview trap questions](https://github.com/nirajkvinit/StructWeave-Algorithms/blob/e2a796e212d431c906c85957ea3c203ce0e2218f/languages/typescript/14-interview-trap-questions.md) |

Every numbered source chapter has a primary destination above. The source README
provides the upstream overview. Boundaries follow activation tasks: language and
runtime stay together; types and generics share API contracts; collections cover
representation while algorithms cover problem-solving invariants. Async owns
settlement and cancellation. Tooling and TDD share project verification.
Maintainable design diagnoses responsibilities; design patterns select mechanisms.
Interview review handles explanation and diagnosis.

### TypeScript usage and package contents

Each independently usable folder contains a concise `README.md`, the `SKILL.md`
entry point, `agents/openai.yaml`, focused `references/`, and `LICENSE.upstream`.
Copy the complete folder into the skill location supported by your agent.
Repository storage alone does not install or activate it.

Example requests:

- `Use $typescript-language-runtime to diagnose why this script compiles but fails under Node.`
- `Use $typescript-async-concurrency to implement a bounded pool with explicit rejection behavior.`
- `Use $typescript-tooling-tdd to reproduce this bug and run the relevant project checks.`

Each skill's README includes its own invocation and reference index. Entry points
focus on decisions, invariants, failure modes and completion evidence; details
load from the relevant reference. Optional handoffs name another skill without
requiring sibling files.

### TypeScript adaptation notes

The algorithm skill covers the source's seventeen families: two pointers, sliding window, binary search, prefix sums, monotonic stacks, hash-map patterns, two heaps, interval merging, cyclic sort, BFS/DFS, backtracking, dynamic programming, greedy methods, topological sorting, union-find, tries, and bit manipulation. Read only the reference relevant to the problem.

The design-pattern skill covers the source's five creational, seven structural, and ten behavioral patterns. It preserves the source's actual scope rather than claiming to cover every named pattern in software design.

Treat source snippets as learning examples and inspect their contracts before reuse. The skills address these findings:

| Area | Source issue or limitation | Guidance in this set |
| --- | --- | --- |
| Runtime support | Broad native-TypeScript and version claims | Check actual runtime support; separate stripping, transformation, type checking, and host APIs |
| Type-system history | `satisfies` attributed to the wrong release | Identify it as a TypeScript 4.9 feature when history matters |
| Runtime validation | Guards assert field types after testing only property existence | Check values and every field promised by the predicate |
| Function variance | Reversed callback/substitution examples | Check contravariant parameter direction and method exceptions under the actual compiler settings |
| Async limits | Some sample pools retain settled work or remove the wrong promise | Track exact active tasks, test peak concurrency, and make settlement policy explicit |
| Empty inputs | Minimum-window and LIS examples omit important empty cases | Define empty-input contracts before entering loops or reducing results |
| Traversal complexity | Queue examples repeatedly remove the first array element | Use a head cursor or suitable queue and account for actual operations |
| Immutability | A shallow freeze of a clone is described as deep immutability | Separate copying, ownership, readonly types, and runtime freezing |
| Testing | Some properties compare the same implementation to itself or assume all objects round-trip through JSON | Use independent invariants and a supported input domain |
| TDD | A cleanup example introduces additional validation behavior | Add each new rule through its own behavior test |

Primary references for significant language/tooling corrections: [Node TypeScript support](https://nodejs.org/api/typescript.html), [TypeScript 4.9](https://www.typescriptlang.org/docs/handbook/release-notes/typescript-4-9.html), [strict function variance](https://www.typescriptlang.org/docs/handbook/release-notes/typescript-2-6.html), [TypeScript 5.5 narrowing](https://www.typescriptlang.org/docs/handbook/release-notes/typescript-5-5.html), and [Vitest type checking](https://vitest.dev/guide/testing-types.html). Further source links are bundled with the relevant skill.

### TypeScript workflow additions

The 2026-10-29 marketplace review selected procedures that add observable evidence
or a concrete design decision. The suite remains nine skills with 22 local
references; the entry points route to the relevant details only when needed.

| Addition | Location | Completion criterion |
| --- | --- | --- |
| Compiler coverage, resolution, editor mismatch, and performance diagnosis | [Compiler diagnostics](typescript-tooling-tdd/references/compiler-diagnostics.md) | Identify the actual checked program and cause; compare equivalent measurements and preserve correctness |
| Published package compatibility | [Package consumer checks](typescript-tooling-tdd/references/package-consumers.md) | Inspect and install the packed artifact; verify promised runtime and type entry points |
| Module-boundary enforcement | [Maintainability checklist](typescript-maintainable-design/references/review-checklist.md) | Allowed import passes, a resolvable forbidden import fails under the intended rule, restored code passes |
| Domain identity and generated-schema ownership | [Type-design decisions](typescript-type-modeling/references/type-design-decisions.md) | Construct brands through the owning boundary, reject domain mix-ups, derive from the existing schema owner |

The original procedures were informed by selected parts of
[Sentimony's TypeScript workflow](https://github.com/sentimony/skills/blob/61919613972e63f2c833c1c5ad4744d7c40ad05a/plugins/skills/skills/typescript/SKILL.md),
[tsdown's package validation](https://github.com/rolldown/tsdown/blob/83b6fb5a5ecd7c041ecebc8d9fdc15efc3127103/skills/tsdown/references/option-lint.md),
[Matt Pocock's boundary verification](https://github.com/mattpocock/skills/blob/a496f5513d4a4cf889bc48e189e579f4b0bdf6aa/skills/in-progress/setup-ts-deep-modules/SKILL.md),
and [Poteto's type-design rules](https://github.com/poteto/plugins/blob/74dd2291e8e37b12fd6dc49b2acbd655c6bdaf12/pstack/skills/typescript-best-practices/references/patterns.md).
Technical details use the primary documentation linked from the new references.
Existing syntax reminders, utility-type glossaries, and repeated pattern definitions
were shortened while retaining the task-specific failure checks and source coverage.

### TypeScript verification

#### Initial validation

- Passed the skill-creator structural validator for all nine skills.
- Checked frontmatter, folder/name agreement, UI metadata, literal invocation names, required attribution, and absence of template placeholders.
- Resolved all 29 local file links in the prepared set and all 66 pinned source-file links, including their section anchors.
- Compiled all four included TypeScript examples with TypeScript 5.8.3 using `strict`, `noUncheckedIndexedAccess`, and `exactOptionalPropertyTypes`.
- Exercised the skills independently on runtime metric validation with a correlated generic property reader, ordered bounded concurrency with first-error handling and draining, and a Unicode-aware minimum-cover substring algorithm.
- Passed the three exercises' compiler and runtime checks under TypeScript 5.8.3 and Node v24.22.1. The algorithm exercise also matched an independent bounded brute-force oracle.

These checks establish package integrity and representative skill behavior. They do not constitute exhaustive testing of every upstream teaching example or every compiler/runtime version. Temporary exercise implementations are excluded from the skill package.

#### Focused revision verification

- Revalidated all nine skill bundles, their metadata, portable local references,
  unchanged upstream notices, and all 22 named design patterns.
- Exercised the tooling skill in two independent fresh contexts under TypeScript
  5.8.3 and Node v24.22.1. One identified a passing solution-config command that
  checked no source, then exposed TS2322 in its referenced project. The other
  packed and installed a library whose producer checks passed: its ESM runtime
  import worked, but the omitted declaration file caused consumer TS7016 and
  ineffective negative type checks.
- These exercises verify diagnostic behavior for those cases. Compiler speedups,
  editor performance, and every consumer runtime/resolver combination were not
  benchmarked or certified. Temporary projects and archives are outside the suite.

### TypeScript attribution

Adapted from [StructWeave-Algorithms](https://github.com/nirajkvinit/StructWeave-Algorithms), copyright (c) 2024-2025 StructWeave Contributors, distributed under the MIT License. The upstream license is included in each skill folder so attribution travels with an independently copied skill.

## ML Research skill suite

Eleven domain-clustered skills consolidate all 98 upstream skills from [Orchestra-Research/AI-Research-SKILLs](https://github.com/Orchestra-Research/AI-Research-SKILLs), pinned at commit `773a52944ba4747a18bd4ae9ade53fff041adcbc` (MIT License). Each bundle installs independently with a concise orchestrator `SKILL.md`, focused `references/*.md`, installation/usage `README.md`, and `LICENSE.upstream`.

| Cluster | Skill | Upstream categories consolidated |
|---|---|---|
| Architecture, tokenization & data | [ml-architecture-data](ml-architecture-data/) | `01-model-architecture` (5), `02-tokenization` (2), `05-data-processing` (2) |
| Fine-tuning & post-training RL | [ml-finetuning-rl](ml-finetuning-rl/) | `03-fine-tuning` (4), `06-post-training` (8) |
| Distributed training & cloud infra | [ml-distributed-infra](ml-distributed-infra/) | `08-distributed-training` (6), `09-infrastructure` (3) |
| Quantization, kernels & serving | [ml-inference-optimization](ml-inference-optimization/) | `10-optimization` (7), `12-inference-serving` (4) |
| Evaluation & safety guardrails | [ml-eval-safety](ml-eval-safety/) | `11-evaluation` (3), `07-safety-alignment` (4) |
| Mechanistic interpretability | [ml-interpretability](ml-interpretability/) | `04-mechanistic-interpretability` (4) |
| MLOps & LLM observability | [ml-mlops-observability](ml-mlops-observability/) | `13-mlops` (4), `17-observability` (2) |
| Agents, RAG & structured prompting | [ml-agents-rag-structured](ml-agents-rag-structured/) | `14-agents` (5), `15-rag` (5), `16-prompt-engineering` (4) |
| Multimodal & robotics VLA | [ml-multimodal-robotics](ml-multimodal-robotics/) | `18-multimodal` (10) |
| Scaling, merging & compression | [ml-emerging-techniques](ml-emerging-techniques/) | `19-emerging-techniques` (6) |
| Research ideation, writing & artifacts | [ml-research-workflow](ml-research-workflow/) | `0-autoresearch-skill` (1), `20-ml-paper-writing` (4), `21-research-ideation` (2), `22-agent-native-research-artifact` (3) |

## Data Science & ML skill suite

Seven domain-clustered skills consolidate 34 DS and ML upstream skills from [K-Dense-AI/scientific-agent-skills](https://github.com/K-Dense-AI/scientific-agent-skills), pinned at commit `ec59a29a03d5c40f73ab40878df04860bc00e876` (MIT License). Each bundle installs independently with a concise orchestrator `SKILL.md`, focused `references/*.md`, installation/usage `README.md`, and `LICENSE.upstream`.

| Cluster | Skill | Upstream skills consolidated |
|---|---|---|
| Core ML & deep learning frameworks | [ds-ml-frameworks](ds-ml-frameworks/) | `scikit-learn`, `pytorch-lightning`, `transformers`, `torch-geometric` (4) |
| Specialized ML paradigms | [ds-specialized-ml](ds-specialized-ml/) | `aeon`, `timesfm-forecasting`, `scikit-survival`, `stable-baselines3`, `pufferlib`, `pymoo`, `pennylane` (7) |
| Statistical modeling & Bayesian inference | [ds-stats-bayesian](ds-stats-bayesian/) | `statsmodels`, `pymc`, `statistical-analysis`, `statistical-power`, `experimental-design` (5) |
| EDA, dim reduction & explainability | [ds-eda-explainability](ds-eda-explainability/) | `exploratory-data-analysis`, `umap-learn`, `shap`, `networkx` (4) |
| Data engineering, scaling & GPU/cloud compute | [ds-data-compute](ds-data-compute/) | `polars`, `dask`, `vaex`, `zarr-python`, `optimize-for-gpu`, `modal`, `get-available-resources`, `datalad` (8) |
| Data & scientific visualization | [ds-visualization](ds-visualization/) | `matplotlib`, `seaborn`, `scientific-visualization` (3) |
| ML discovery & hypothesis search | [ds-ml-discovery](ds-ml-discovery/) | `hugging-science`, `arbor`, `hypogenic` (3) |

## Commands

Some skills ship companion slash commands that orchestrate multi-phase agent pipelines. Commands own pipeline shape and handoff contracts; the paired skill owns taxonomy and judgment.

| Command | Ships With | Purpose |
|---------|-----------|---------|
| [/vuln-swarm](vuln-research/commands/vuln-swarm.md) | [vuln-research](vuln-research/) | 5-phase SAST swarm with recency + patch seeds, module decomposition, orthogonal-strategy fan-out, 2-check verification, analog cascade + weighted scoring synthesis, and a continuous-learning feedback pass |

## Installation

### Claude Code Plugin (recommended)

```
/plugin marketplace add Lu1sDV/skillsmd
```

Then select **Browse and install plugins** → **Lu1sDV/skillsmd** → choose the skill you want.

Or install directly:

```
/plugin install <skill-name>@Lu1sDV/skillsmd
```

### Manual

```bash
git clone --depth 1 https://github.com/Lu1sDV/skillsmd.git
cp -r skillsmd/<skill-name> ~/.claude/skills/
```

### npx

```bash
npx skills add Lu1sDV/skillsmd
```

### Verify

In Claude Code:

```
What skills are available?
```
