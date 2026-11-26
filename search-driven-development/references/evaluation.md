# Evaluating candidates

Read for the Subsystem route, for library or repository vetting, and for comparative research.
Weigh the criteria that govern the task; not every criterion matters every time.

## Criteria

- **Relevance:** same or close enough problem, language, framework, platform and deployment.
- **Correctness:** edge cases handled, invariants preserved, tests support the claimed
  behaviour, limits understood.
- **Reliability:** failure handling, retries, timeouts, concurrency control, resource cleanup,
  tests for failure modes.
- **Security:** trust boundaries, input validation, secrets, authentication and authorization,
  safe defaults, exposed interfaces.
- **Performance:** fits the workload; evidence behind performance claims.
- **Testing:** deterministic tests for key behaviour, edge cases and failure paths.
- **Architecture and maintainability:** clear boundaries, controlled coupling, justified
  abstractions, proportionate complexity, intentional extension points.
- **Maturity:** maintenance, releases, real usage, issue resolution, compatibility work;
  experimental, abandoned and fast-moving projects told apart.
- **Compatibility and transferability:** its assumptions (workload, costs, data model, edition,
  runtime, build flags) hold under our conditions, and its ideas can be adapted without
  importing incompatible ones.
- **Ownership:** responsibilities removed, introduced, transferred and retained: dependencies,
  services, state, deployment, monitoring, recovery, migration, upstream or fork maintenance,
  exit cost. A strong platform can lose to a small library on this alone.
- **Documentation:** decisions, constraints, setup and actual behaviour described accurately.

## Discipline

- Stars, downloads, activity and size are not evidence of quality; neither is a claim of
  production readiness.
- Separate verified findings from assumptions, and objective defects from trade-offs and style
  preferences.
- Call tests or docs missing only after looking for them.
- Judge against our requirements and the candidate's date and context, not a universal ranking.

## Hunt for bad engineering

Look for overengineering and needless abstraction; tight coupling; duplicated or needlessly
complex logic; swallowed or inconsistent errors; missing edge cases; race conditions and
partial-failure gaps; misleading tests; unsafe defaults; resource leaks; unnecessary
dependencies; poor interfaces; assumptions that hold only in unrealistic conditions or that no
code or test enforces.

For each weakness state what is wrong, the evidence, when it matters, its consequence, whether
it is a local trade-off or generally harmful, and what to do instead.

## Output of a comparison

Scale it to the question: best candidates and why they fit; strengths and weaknesses with
evidence; trade-offs and when each choice wins; practices and anti-patterns worth carrying
over; recommendation; what to reuse, redesign or avoid, and how to validate it. If the evidence
cannot separate the candidates, say so.
