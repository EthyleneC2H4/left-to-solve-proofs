import Mathlib

namespace A392200Prefix

/-- State of the OEIS recurrence before taking the next gcd. -/
def b : ℕ → ℕ
  | 0 => 4
  | n + 1 =>
    let previous := b n
    let g := Nat.gcd previous (n + 1)
    if g = 1 then previous + n + 1 else (n + 1) / g

/-- The recorded sequence starts at index 1. -/
def a (n : ℕ) : ℕ := Nat.gcd (b (n - 1)) n

set_option maxRecDepth 16000 in
set_option maxHeartbeats 0 in
private theorem certified :
    ∀ n : Fin 257, 2 ≤ n.val →
      6 ^ (a n.val - 1) < n.val * 5 ^ (a n.val - 1) ∧ a n.val ≤ 16 := by
  decide +kernel

theorem boundThrough256 {n : ℕ} (h₂ : 2 ≤ n) (h : n ≤ 256) :
    6 ^ (a n - 1) < n * 5 ^ (a n - 1) :=
  (certified ⟨n, Nat.lt_succ_of_le h⟩ h₂).1

theorem maxThrough256 :
    (∀ n, 1 ≤ n → n ≤ 256 → a n ≤ 16) ∧ a 48 = 16 := by
  constructor
  · intro n h₁ h
    by_cases h₂ : 2 ≤ n
    · exact (certified ⟨n, Nat.lt_succ_of_le h⟩ h₂).2
    · have hn : n = 1 := by omega
      subst n
      decide
  · decide +kernel

end A392200Prefix
