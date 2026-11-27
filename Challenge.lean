module

public import Mathlib.Combinatorics.SimpleGraph.Copy
public import Mathlib.Combinatorics.SimpleGraph.Acyclic
public import Mathlib.Order.Lattice.Nat

@[expose] public section

/-!
# Erdős Problem 549

Is $R(T) = 4k - 1$ for every tree $T$ with $k$ vertices in one class and $2k$ in the other?
The statement below, already phrased as a negation, is copied from Formal Conjectures
(`FormalConjectures/ErdosProblems/549.lean` at commit
`f606af160664c5a10952e9a957b100a1cd45bbeb`), together with the Ramsey numbers it uses
(`FormalConjecturesForMathlib/Combinatorics/SimpleGraph/Ramsey.lean`), under the Apache License 2.0.
-/

namespace SimpleGraph

/--
The two-color Ramsey number `graphRamsey G H` is the minimum number of vertices `n`
such that every 2-coloring of the edges of the complete graph on `n` vertices contains
a copy of `G` in the first color or a copy of `H` in the second color.
A 2-coloring of the complete graph on `Fin n` is represented by a graph `C` (the edges of the
first color) and its complement `Cᶜ` (the edges of the second color).
-/
noncomputable def graphRamsey {α β : Type*} [Fintype α] [Fintype β]
    (G : SimpleGraph α) (H : SimpleGraph β) : ℕ :=
  sInf { n : ℕ | ∀ (C : SimpleGraph (Fin n)), G.IsContained C ∨ H.IsContained Cᶜ }

/-- The diagonal graph Ramsey number `R(G, G)`. -/
noncomputable def diagonalGraphRamsey {α : Type*} [Fintype α] (G : SimpleGraph α) : ℕ :=
  graphRamsey G G

end SimpleGraph

namespace Erdos549

/--
If $T$ is a tree which is a bipartite graph with $k$ vertices in one class and $2k$ vertices
in the other class then
$$R(T)=4k-1.$$

This is false: Norin, Sun, and Zhao [NSZ16] have proved that if $T$ is the union of two stars on $k$
and $2k$ vertices, with an edge joining the centre of the two stars, then $R(T)\geq (4.2-o(1))k$,
and conjectured that $R(T)=(4.2+o(1))k$.
-/
theorem erdos_549 :
    ¬ ∀ (k : ℕ) (hk : 2 ≤ k) (T : SimpleGraph (Fin k ⊕ Fin (2 * k))),
      T.IsTree →
      (∀ x₁ x₂, ¬ T.Adj (Sum.inl x₁) (Sum.inl x₂)) →
      (∀ y₁ y₂, ¬ T.Adj (Sum.inr y₁) (Sum.inr y₂)) →
      SimpleGraph.diagonalGraphRamsey T = 4 * k - 1 := by
  sorry

end Erdos549
