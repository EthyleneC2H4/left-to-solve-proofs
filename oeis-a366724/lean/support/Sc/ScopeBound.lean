import ScopeSplit
import ScopeTarget
import MeasureDone
namespace A366724.Bay.Scope
open MW

theorem ceiling {n : ℕ} {xs : Tables} {u : ℤ}
    (f : (left (n+1) start).all (fits xs true)=true)
    (g : (right (n+1) goal other).all (fits xs false)=true)
    (a : 254000*u ≤ limit n) {x m : ℤ} (h : plane x m=0) (s : 6 ≤ m) : u < m := by
  by_contra! b
  have z := image h (project h s).1.ne'
  obtain ⟨P,t,v⟩ := address h s
  have y : P.num ≤ limit n :=
    v.le.trans ((mul_le_mul_of_nonneg_left b (by decide : (0:ℤ) ≤ 254000)).trans a)
  obtain ⟨i,j,k,l,r⟩ := by_level examined n (pt z) P t y
  exact impossible occupied nearby (located h s) f g k l r

end A366724.Bay.Scope
#print axioms A366724.Bay.Scope.ceiling

