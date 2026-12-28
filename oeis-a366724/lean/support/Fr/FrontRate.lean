import FrontAll
import R2Now

namespace A366724.Horizon
open Quartic Dawn

theorem transfer (n : ℕ) :
    ∃ M : ℕ, 18000 ≤ M ∧ Quartic.Cert n M M := by
  obtain ⟨M,mp,z⟩ := all_orders n
  refine ⟨M,mp,?_⟩
  intro d e c v _ eq
  let b : Input := ⟨d,e,c,v.dp,v.ep,by have := v.cp;omega,?_,v.cost,eq⟩
  · exact z b v.cp v.tiny v.strong
  exact (le_mul_of_one_le_left (by have := v.ep;omega) v.mp).trans v.tiny

def Power (n : ℕ) : Prop :=
  ∃ L : ℕ, 0 < L ∧ ∀ a d m : ℕ, 7 ≤ d →
    inc a (m+d) = inc (a+(m+d)) m →
    (m+d+m)^(2*(n+1)) ≤ L*d^(3*n+4)

theorem rate (n : ℕ) : Power n := by
  obtain ⟨M,mp,t⟩ := transfer n
  have m1 : 1 ≤ M := by omega
  refine ⟨(6*M)^(n+1)+M*6^(n+1),by positivity,?_⟩
  intro a d m hd w
  rcases new_alternative t m1 le_rfl mp hd w with k|k
  · rw [pow_mul]
    have y := Nat.pow_le_pow_left k (n+1)
    rw [mul_pow,← pow_mul d 3 (n+1)] at y
    exact y.trans (Nat.mul_le_mul (Nat.le_add_right _ _)
      (Nat.pow_le_pow_right (by omega : 0 < d) (by omega : 3*(n+1) ≤ 3*n+4)))
  exact k.trans (Nat.mul_le_mul_right _ (Nat.le_add_left _ _))

theorem rateAll (k : ℕ) (w : 0 < k) :
    ∃ L : ℕ, 0 < L ∧ ∀ a d m : ℕ, 7 ≤ d →
      inc a (m+d)=inc (a+(m+d)) m →
      (m+d+m)^(2*k) ≤ L*d^(3*k+1) := by
  cases k with
  | zero => omega
  | succ n =>
    rw [show 3*(n+1)+1=3*n+4 by omega]
    exact rate n

end A366724.Horizon
#check @A366724.Horizon.rateAll
#print axioms A366724.Horizon.transfer
#print axioms A366724.Horizon.rateAll

