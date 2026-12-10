import Mathlib

open Finset PowerSeries

def A392095IsArray (T : ℕ → ℕ → ℕ) : Prop :=
  (∀ k, T 0 k = 1) ∧ ∀ n k,
    T (n + 1) k = T n (k + 1) + ∑ j ∈ range (k + 1), T n j * T (k - j) 0

def A088713IsSource (F : PowerSeries ℚ) : Prop :=
  constantCoeff F = 1 ∧
    F.subst (X * invOfUnit F 1) = invOfUnit (1 - X) 1

def wishpool_target_prop : Prop :=
  ∃ (T : ℕ → ℕ → ℕ) (F : PowerSeries ℚ),
    A392095IsArray T ∧ (∀ T', A392095IsArray T' → T' = T) ∧
    A088713IsSource F ∧ (∀ F', A088713IsSource F' → F' = F) ∧
    ∃ b : ℕ → ℕ,
      A088713IsSource (PowerSeries.mk fun m => (b m : ℚ)) ∧
      (∀ b' : ℕ → ℕ, A088713IsSource (PowerSeries.mk fun m => (b' m : ℚ)) → b' = b) ∧
      b 0 = 1 ∧ (∀ m, coeff m F = (b m : ℚ)) ∧
      ∀ n, T n 0 = b (n + 1)
