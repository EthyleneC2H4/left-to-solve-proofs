import PairPower

namespace A366724.Pair
open Secant Contact

theorem local16 :
    ∀ a g : Fin 16, ∀ v : Fin 3, 1 ≤ v.val →
      test 1 v.val 16 a.val g.val = true →
      (v.val=2 → g.val%4=2) ∧ (g.val%2=0 → remJ 1 v.val 16 a.val g.val%4=3) := by
  decide +kernel

variable {u v a g y k q : ℕ}

theorem Node.parity (f : Node u v a g y) (w : short u v) :
    (v=2 → g%4=2) ∧ (g%2=0 → y%4=3) := by
  obtain ⟨rfl,x⟩ := w
  have z := local16 ⟨a%16,by omega⟩ ⟨g%16,by omega⟩ ⟨v,by omega⟩ (by dsimp;omega)
    (pass f (by decide))
  dsimp only at z
  rw [readJ f (by decide)] at z
  omega

theorem squares (k : ℕ) : k^2%4=0 ∨ k^2%4=1 := by
  have t : ∀ j : Fin 4, j.val^2%4=0 ∨ j.val^2%4=1 := by decide
  have w := t ⟨k%4,by omega⟩
  change (k%4)^2%4=0 ∨ (k%4)^2%4=1 at w
  rwa [← Nat.pow_mod] at w

theorem odd_power (b : q^k%4=3) : q%4=3 ∧ k%2=1 := by
  have e : q^k=(q^(k/2))^2*q^(k%2) := by
    rw [← pow_mul,← pow_add,show k/2*2+k%2=k by omega]
  rw [e,Nat.mul_mod] at b
  have s := squares (q^(k/2))
  rcases (show k%2=0 ∨ k%2=1 by omega) with t|t
  · rw [t,pow_zero] at b
    rcases s with z|z <;> rw [z] at b <;> contradiction
  rw [t,pow_one] at b
  rcases s with z|z <;> rw [z] at b
  · simp at b
  exact ⟨by simpa using b,t⟩

end A366724.Pair
#print axioms A366724.Pair.Node.parity
#print axioms A366724.Pair.odd_power
