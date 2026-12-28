import FreshSet
import FreshPattern

namespace A366724.Fresh
open Contact Secant

variable {a b c W m d : ℕ}

theorem four_large (e : Hit a m d) (s : Squarefree (total a m d)) :
    Pattern a (a+(m+d)) (a+(m+d)+m) (total a m d) :=
  pattern all e s

theorem ordinary (ha : 1 ≤ a) (ab : a < b) (bc : b < c)
    (l : Q b-Q a=24*(W:ℤ)) (r : Q c-Q b=24*(W:ℤ)) (s : Squarefree W) :
    ∃ p q u z : ℕ, p.Prime ∧ q.Prime ∧ u.Prime ∧ z.Prime ∧
      7 < p ∧ 7 < q ∧ 7 < u ∧ 19 ≤ z ∧ z ≠ 23 ∧
      p*q*u*z ∣ W ∧ Squarefree (p*q*u*z) ∧
      p ∣ c-b ∧ q ∣ b-a ∧ u ∣ c-a ∧ ¬ z ∣ (b-a)*(c-b)*(c-a) ∧
      (a+b+1)^2+(a+c+1)^2+(b+c+1)^2 ≡ 29 [MOD z] ∧
      (a+b+1)*(a+c+1)*(b+c+1) ≡ 96 [MOD z] := by
  obtain ⟨d,m,rfl,rfl,h,rfl⟩ := recover ha ab bc l r
  exact four_large h s

theorem strong (h : Hit a m d) (s : Squarefree (total a m d)) :
    Four a m d ∧ Pattern a (a+(m+d)) (a+(m+d)+m) (total a m d) :=
  ⟨four all h s,four_large h s⟩

end A366724.Fresh
#check @A366724.Fresh.ordinary
#print axioms A366724.Fresh.ordinary
#print axioms A366724.Fresh.strong
