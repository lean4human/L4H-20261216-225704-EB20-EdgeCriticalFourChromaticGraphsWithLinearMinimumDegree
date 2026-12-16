import Mathlib

/-- Erdős Problem 1032. A single linear minimum-degree bound is attained by
edge-critical graphs of chromatic number four at unbounded orders. -/
open scoped Classical in
def wishpool_target_prop : Prop :=
  ∃ c : ℝ, 0 < c ∧
    ∀ N : ℕ, ∃ n : ℕ, N < n ∧
      ∃ G : SimpleGraph (Fin n),
        G.chromaticNumber = 4 ∧
        (∀ e ∈ G.edgeSet, (G.deleteEdges {e}).chromaticNumber = 3) ∧
        c * (n : ℝ) ≤ (G.minDegree : ℝ)
