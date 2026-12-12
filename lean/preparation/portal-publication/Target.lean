import Mathlib

def wishpool_target_prop : Prop :=
  let abundancy (m : ℕ) : ℚ :=
    Finset.sum (Nat.divisors m) (fun d => (d : ℚ)) / (m : ℚ)
  ∀ N : ℕ, ∃ n : ℕ,
    N < n ∧
    (∃ d : ℕ, 1 < d ∧ d < Nat.factorial n + 1 ∧ d ∣ Nat.factorial n + 1) ∧
    abundancy (Nat.factorial n + 1) < abundancy (Nat.factorial (n + 1) + 1)
