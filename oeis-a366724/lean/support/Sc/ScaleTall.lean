import ScopeDone
import ScaleRise

namespace A366724.Bay.Scope
open MW

theorem high_limit {n : ℕ} {xs : Tables} {d : ℕ}
    (f : (left (n+1) start).all (fits xs true)=true)
    (g : (right (n+1) goal other).all (fits xs false)=true)
    (a : 6+d ≤ digits n) {x m : ℤ} (h : plane x m=0) (s : 6 ≤ m) : 10^d < m := by
  by_contra! b
  have z := image h (project h s).1.ne'
  obtain ⟨P,t,v⟩ := address h s
  have y : P.num ≤ 10^digits n := by
    apply le_trans v.le
    apply le_trans (mul_le_mul (by decide : (254000:ℤ) ≤ 10^6) b
      (show 0 ≤ m by omega) (by decide))
    rw [← pow_add]
    exact pow_le_pow_right₀ (by decide) a
  obtain ⟨i,j,k,l,r⟩ := raised n (pt z) P t y
  exact impossible occupied nearby (located h s) f g k l r

theorem tall {x m : ℤ} (h : x^3-47*x*m^2-144*m^3-29*x+192=0)
    (s : 6 ≤ m) : 10^2009769 < m :=
  high_limit (n:=9) oneSide otherSide (by decide +kernel) h s

end A366724.Bay.Scope
#check @A366724.Bay.Scope.tall
#print axioms A366724.Bay.Scope.tall
