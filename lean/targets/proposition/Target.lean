import Mathlib.Order.Interval.Finset.Nat
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

def wishpool_target_prop : Prop :=
  letI squareDecidable : (n : ℕ) → Decidable (IsSquare n) := fun n =>
    decidable_of_iff (Nat.sqrt n * Nat.sqrt n = n) (by
      simpa only [IsSquare, eq_comm] using (Nat.exists_mul_self n).symm)
  let a : ℕ → ℕ := fun n =>
    Nat.strongRec (motive := fun _ => ℕ) (fun n rec =>
      match n with
      | 0 => 0
      | 1 => 1
      | j + 2 =>
          rec (j + 1) (by omega) +
            ((Finset.Icc 1 (j + 1)).filter fun k =>
              IsSquare (if hk : k < j + 2 then rec k hk else 0)).card) n
  ∀ m : ℕ, 1 ≤ m →
    ((∃ n : ℕ, 1 ≤ n ∧ a n = m ^ 2) ↔ m % 3 ≠ 0)
