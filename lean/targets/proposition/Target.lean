import Mathlib.Algebra.Group.Pointwise.Set.Basic
import Mathlib.Data.Finset.Card
import Mathlib.Order.Interval.Set.Basic

open scoped Pointwise

/-- Nathanson's Problem 15, with a uniform upper estimate for the generator count.
Pointwise natural scalar multiplication is the sum of exactly `h` terms. -/
def wishpool_target_prop : Prop :=
  ∀ (h q n : ℕ) (N : ℤ), 2 ≤ h → 2 ≤ q → 1 ≤ n → (n : ℤ) + 2 ≤ N →
    ∀ c : Fin q → ℤ,
      (∀ i j : Fin q, j.val = i.val + 1 → N ≤ c j - c i) →
      ∃ A : Finset ℤ,
        A.card ≤ 2 * q * (n + 1) ∧
        (∀ x : ℤ, Set.Icc x (x + (n : ℤ)) ⊆ h • (A : Set ℤ) ↔
          ∃ i : Fin q, x = c i) ∧
        (∀ x : ℤ, Set.Icc x (x + 1) ⊆ h • (A : Set ℤ) ↔
          ∃ i : Fin q,
            Set.Icc x (x + 1) ⊆ Set.Icc (c i) (c i + (n : ℤ)) ∧
              Set.Icc (c i) (c i + (n : ℤ)) ⊆ h • (A : Set ℤ))
