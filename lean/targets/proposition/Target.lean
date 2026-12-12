import Mathlib

def wishpool_target_prop : Prop :=
  let thresholdLength (α : ℝ) (n : ℕ) : ℕ :=
    sInf {k : ℕ | 1 ≤ k ∧ α <
      Finset.prod (Finset.Ico (n - 1) (n - 1 + k)) (fun i =>
        let p : ℝ := Nat.nth Nat.Prime i
        p / (p - 1))}
  ∀ α : ℝ, 1 < α → ∀ m : ℕ, 0 < m → ∃ n ≥ 1,
    thresholdLength α (n + 1) - thresholdLength α n = m
