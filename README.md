# Erdős Problem 549 is false: a Lean 4 proof

[Erdős Problem 549](https://www.erdosproblems.com/549) asks whether every tree `T` with `k`
vertices in one class and `2k` in the other has Ramsey number `R(T) = 4k − 1`. This repository
proves in Lean 4 the statement `erdos_549` of
[Formal Conjectures](https://github.com/google-deepmind/formal-conjectures)
(`FormalConjectures/ErdosProblems/549.lean`), which says that this is not so.

## The counterexample

Take `k = 4` and the double star `S(3,7)`: two adjacent centres `u` and `v`, where `u` has 3
leaves and `v` has 7. Its classes are `{v} ∪ leaves(u)` (4 vertices) and `{u} ∪ leaves(v)`
(8 vertices). `Erdos549Proof.C` is a 2-colouring of the edges of `K₁₅` with no monochromatic
copy of `S(3,7)`, so `R(S(3,7)) ≥ 16 > 15 = 4k − 1`.

In the colouring, every vertex has degree 7 in both colours except one, which has degree 8 in the
first colour and 6 in the second. A copy of `S(3,7)` needs a vertex of degree at least 8 for `v`.

Norin, Sun and Zhao ([arXiv:1605.03612](https://arxiv.org/abs/1605.03612)) proved
`R(T) ≥ (4.2 − o(1))k` for these double stars, which refutes the statement for all large `k`.
The proof here does not use that result. It checks one explicit finite witness.

## The proof

1. `T` is a tree: it is connected, and it has 11 edges on 12 vertices.
2. A copy of `T` in a graph `G` on `Fin 15` gives an edge `xy` with `|N(y)| ≥ 8`, `|N(x)| ≥ 4` and
   at least ten vertices other than `x` and `y` adjacent to `x` or `y` (`obstructed_of_copy`).
3. No edge of `C` or of its complement has these properties. This is checked by `decide`.
4. If `R(T) = 15`, then `15` lies in the set whose infimum defines `R(T)`, so every colouring
   of `K₁₅` would contain a monochromatic `T`. The colouring `C` contradicts this.

## Search (not formalized)

SAT searches for 2-colourings of `K_{4k−1}` with no monochromatic `S(k−1, 2k−1)` found none
for `k = 2`, and found colourings for `k = 4, 5, 6, 7`. The `k = 4` colouring was confirmed by
two checkers independent of the SAT encoding.

## Repository map

- `Challenge.lean`: the statement and the definitions it uses. This is the file to audit. The
  statement and definitions are copied verbatim from Formal Conjectures (Apache License 2.0).
- `Solution.lean`: the same declaration, proved.
- `Erdos549/Defs.lean`: the same definitions, for the proof development.
- `Erdos549/Proof.lean`: the tree, the colouring and the proof.
- `comparator.json`: the declarations that `lake comparator` checks against `Challenge.lean`.
- `formalization.yaml`: provenance, authorship, automation and review information.

## Build and check

```bash
lake exe cache get
lake build
scripts/verify-comparator.sh
```

## Provenance

The Lean code was written by an AI agent (Claude Opus 5.5, in Claude Code) under the direction of
the maintainer. It has been checked by the Lean kernel and Comparator, not reviewed line by line
by a human. See `formalization.yaml`.

This project is prepared for the [Palomar registry](https://palomar-registry.org/); submissions go
through https://submit.palomar-registry.org/.

## Licence

Apache License 2.0. See `LICENSE`.
