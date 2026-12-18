import Mathlib
import SignedTowerBehrend.Main

/-!
# Palomar Solution — End-to-End Signed-Displacement Torus Tower (`C_4c < 2.5053376`)

Discharges every theorem in `PalomarChallenge.lean` verbatim with zero `sorry`,
zero `admit`, zero `native_decide`, and standard Lean axioms `[propext, Classical.choice, Quot.sound]`.
-/

set_option autoImplicit false
set_option relaxedAutoImplicit false

namespace SignedTowerBehrend.Palomar

theorem target_behrend_signed_tower_rothNumberNat :
    ∃ N₀ : ℕ, ∀ N : ℕ, N₀ ≤ N →
      (N : ℝ) * (2 : ℝ) ^ (-(2.5053376 : ℝ) * Real.sqrt (Real.logb 2 (N : ℝ))) ≤
        (rothNumberNat N : ℝ) :=
  SignedTowerBehrend.behrend_signed_tower_rothNumberNat

theorem target_behrend_signed_tower_Icc_ThreeAPFree :
    ∃ N₀ : ℕ, ∀ N : ℕ, N₀ ≤ N →
      ∃ A : Finset ℕ, A ⊆ Finset.Icc 1 N ∧ ThreeAPFree (A : Set ℕ) ∧
        (N : ℝ) * (2 : ℝ) ^ (-(2.5053376 : ℝ) * Real.sqrt (Real.logb 2 (N : ℝ))) ≤
          (A.card : ℝ) :=
  SignedTowerBehrend.behrend_signed_tower_Icc_ThreeAPFree

theorem target_behrend_signed_tower_natLog :
    ∃ N₀ : ℕ, ∀ N : ℕ, N₀ ≤ N →
      (N : ℝ) * Real.exp (-(2.0858304 : ℝ) * Real.sqrt (Real.log (N : ℝ))) ≤
        (rothNumberNat N : ℝ) :=
  SignedTowerBehrend.behrend_signed_tower_natLog

theorem target_behrend_signed_tower_asymptotic (C : ℝ) (hC : (2.5053376 : ℝ) < C) :
    ∃ N₀ : ℕ, ∀ N : ℕ, N₀ ≤ N →
      (N : ℝ) * (2 : ℝ) ^ (-C * Real.sqrt (Real.logb 2 (N : ℝ))) ≤
        (rothNumberNat N : ℝ) :=
  SignedTowerBehrend.behrend_signed_tower_asymptotic C hC

theorem target_beats_strijker_250735_asymptotic :
    ∃ N₀ : ℕ, ∀ N : ℕ, N₀ ≤ N →
      (N : ℝ) * (2 : ℝ) ^ (-(2.50735 : ℝ) * Real.sqrt (Real.logb 2 (N : ℝ))) <
        (rothNumberNat N : ℝ) :=
  SignedTowerBehrend.beats_strijker_250735_asymptotic

end SignedTowerBehrend.Palomar
