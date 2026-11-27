module

public import Erdos549

public section

/-!
# Proved solution

The statement of `Challenge.lean`, proved with `k = 4`: the double star `S(3,7)` with parts of
sizes 4 and 8 has Ramsey number at least 16, witnessed by an explicit 2-colouring of `K₁₅` with
no monochromatic copy (`Erdos549Proof.C`).
-/

namespace Erdos549

/-- Erdős Problem 549 has a negative answer already for `k = 4`. -/
theorem erdos_549 :
    ¬ ∀ (k : ℕ) (hk : 2 ≤ k) (T : SimpleGraph (Fin k ⊕ Fin (2 * k))),
      T.IsTree →
      (∀ x₁ x₂, ¬ T.Adj (Sum.inl x₁) (Sum.inl x₂)) →
      (∀ y₁ y₂, ¬ T.Adj (Sum.inr y₁) (Sum.inr y₂)) →
      SimpleGraph.diagonalGraphRamsey T = 4 * k - 1 :=
  Erdos549Proof.disproof

end Erdos549
