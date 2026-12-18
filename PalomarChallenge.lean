import Mathlib

/-!
# Palomar Challenge Statements — End-to-End Signed-Displacement Torus Tower (`C_4c < 2.5053376`)

Author: Alexander Stephen Donahue (ORCID: 0009-0006-8168-9648)
Affiliation: Independent Researcher, Spokane, Washington, USA
License: Apache-2.0

States the headline Behrend lower bounds directly on verbatim Mathlib definitions
(`rothNumberNat`, `ThreeAPFree`, `Finset.Icc`, `Real.logb`, `Real.exp`, `Real.log`) with
zero custom definitions in the integer theorem statements.
-/

set_option autoImplicit false
set_option relaxedAutoImplicit false

namespace SignedTowerBehrend.Palomar

/-- Headline Theorem 1 (Base-2 Behrend constant `< 2.5053376` on verbatim Mathlib `rothNumberNat`). -/
theorem target_behrend_signed_tower_rothNumberNat :
    ∃ N₀ : ℕ, ∀ N : ℕ, N₀ ≤ N →
      (N : ℝ) * (2 : ℝ) ^ (-(2.5053376 : ℝ) * Real.sqrt (Real.logb 2 (N : ℝ))) ≤
        (rothNumberNat N : ℝ) := by
  sorry

/-- Headline Theorem 2 (Explicit 3-AP-free subset of `Finset.Icc 1 N` on verbatim Mathlib `ThreeAPFree`). -/
theorem target_behrend_signed_tower_Icc_ThreeAPFree :
    ∃ N₀ : ℕ, ∀ N : ℕ, N₀ ≤ N →
      ∃ A : Finset ℕ, A ⊆ Finset.Icc 1 N ∧ ThreeAPFree (A : Set ℕ) ∧
        (N : ℝ) * (2 : ℝ) ^ (-(2.5053376 : ℝ) * Real.sqrt (Real.logb 2 (N : ℝ))) ≤
          (A.card : ℝ) := by
  sorry

/-- Headline Theorem 3 (Natural-log Behrend constant `< 2.0858304` on verbatim Mathlib `rothNumberNat`). -/
theorem target_behrend_signed_tower_natLog :
    ∃ N₀ : ℕ, ∀ N : ℕ, N₀ ≤ N →
      (N : ℝ) * Real.exp (-(2.0858304 : ℝ) * Real.sqrt (Real.log (N : ℝ))) ≤
        (rothNumberNat N : ℝ) := by
  sorry

/-- Headline Theorem 4 (Asymptotic family for every `C > 2.5053376`). -/
theorem target_behrend_signed_tower_asymptotic (C : ℝ) (hC : (2.5053376 : ℝ) < C) :
    ∃ N₀ : ℕ, ∀ N : ℕ, N₀ ≤ N →
      (N : ℝ) * (2 : ℝ) ^ (-C * Real.sqrt (Real.logb 2 (N : ℝ))) ≤
        (rothNumberNat N : ℝ) := by
  sorry

/-- Headline Theorem 5 (Strict asymptotic domination over `C = 2.50735`). -/
theorem target_beats_strijker_250735_asymptotic :
    ∃ N₀ : ℕ, ∀ N : ℕ, N₀ ≤ N →
      (N : ℝ) * (2 : ℝ) ^ (-(2.50735 : ℝ) * Real.sqrt (Real.logb 2 (N : ℝ))) <
        (rothNumberNat N : ℝ) := by
  sorry

end SignedTowerBehrend.Palomar
