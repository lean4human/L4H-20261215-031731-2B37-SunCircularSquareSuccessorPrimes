import Mathlib

def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 0 < n → n ≠ 4 →
    ∃ e : Fin (n + 1) ≃ Fin (n + 1),
      (e 0).val = 0 ∧
      (e (Fin.last n)).val = 1 ∧
      ∀ i : Fin (n + 1),
        Nat.Prime (2 * ((e i).val ^ 2 + (e (finRotate (n + 1) i)).val) + 1)
