import FreshLarge

namespace A366724.Fresh
open Contact Secant
variable {a m d : ℕ}

def Pattern (a b c W : ℕ) : Prop :=
  ∃ p q r z : ℕ, p.Prime ∧ q.Prime ∧ r.Prime ∧ z.Prime ∧
    7 < p ∧ 7 < q ∧ 7 < r ∧ 19 ≤ z ∧ z ≠ 23 ∧
    p*q*r*z ∣ W ∧ Squarefree (p*q*r*z) ∧
    p ∣ c-b ∧ q ∣ b-a ∧ r ∣ c-a ∧ ¬ z ∣ (b-a)*(c-b)*(c-a) ∧
    squares a b c ≡ 29 [MOD z] ∧ sums a b c ≡ 96 [MOD z]

theorem pattern (c : Covers 1 10081) (e : Hit a m d) (s : Squarefree (total a m d)) :
    Pattern a (a+(m+d)) (a+(m+d)+m) (total a m d) := by
  obtain ⟨p,hp,t,d1⟩ := pick c e s (f:=U m d) (.inl (.inl rfl))
  obtain ⟨q,hq,u,d2⟩ := pick c e s (f:=V m d+U m d) (.inl (.inr (.inl rfl)))
  obtain ⟨r,hr,v,d3⟩ := pick c e s (f:=V m d+2*U m d) (.inl (.inr (.inr rfl)))
  obtain ⟨z,hz,w,k,d4⟩ := extra e s
  have b : p*q*r ∣ pack m d := by
    rw [pack,factor,factor,one_mul]
    exact mul_dvd_mul (mul_dvd_mul d1 d2) d3
  have n : (p*q*r*z).Coprime 48 := by
    simp only [Nat.coprime_mul_iff_left]
    exact ⟨⟨⟨avoid hp t,avoid hq u⟩,avoid hr v⟩,avoid hz (by omega)⟩
  have y := n.dvd_of_dvd_mul_left ((mul_dvd_mul
    (b.trans (dvd_mul_left _ _)) d4).trans (product e))
  rw [Pattern,show a+(m+d)+m-(a+(m+d))=m by omega,
    show a+(m+d)-a=m+d by omega,show a+(m+d)+m-a=m+d+m by omega]
  refine ⟨p,q,r,z,hp,hq,hr,hz,t,u,v,w,k,y,s.squarefree_of_dvd y,?_,?_,?_,
    isolated e s hz (hz.coprime_iff_not_dvd.mp (avoid hz (by omega))) d4,sym d4⟩
  · exact d1.trans ((dvd_mul_left _ _).trans (dvd_of_eq (decomp m d).1))
  · rw [← (decomposed m d).1]
    exact dvd_mul_of_dvd_right (by simpa [factor] using d2) _
  rw [← (decomposed m d).2]
  exact dvd_mul_of_dvd_right d3 _


end A366724.Fresh
#print axioms A366724.Fresh.pattern
