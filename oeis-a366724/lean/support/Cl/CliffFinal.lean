import CliffProof
import ValeFinal

namespace A366724.Cliff

theorem two {x m : ℤ} (s : 6 ≤ m) : x^3-47*x*m^2-144*m^3-29*x+192 ≠ 0 :=
  fun h ↦ no_two (u:=x) h s

theorem four {x m : ℤ} (s : 100 ≤ m) (w : 7*m ≤ x) :
    x^3-111*x*m^2-1600*m^3-261*x+5184 ≠ 0 :=
  fun h ↦ no_four Vale.complete h s w

theorem fourth {a m : ℤ} (ha : 1 ≤ a) (hm : 100 ≤ m) :
    let f := fun k : ℤ ↦ (k-1)*(k^3+3*k^2-10*k+72)
    f a+f (a+4*m+m) ≠ 2*f (a+4*m) := by
  intro f p
  have k := Vale.Mesa.ap a m
  change 18*(f a+f (a+4*m+m)-2*f (a+4*m))= -m*Vale.Beam.plane (6*a+3+7*m) m at k
  rw [p,sub_self,mul_zero] at k
  exact four (x:=6*a+3+7*m) hm (by omega)
    ((mul_eq_zero.mp k.symm).resolve_left (by omega : -m ≠ 0))

end A366724.Cliff
#check @A366724.Cliff.two
#check @A366724.Cliff.four
#print axioms A366724.Cliff.two
#print axioms A366724.Cliff.four
#print axioms A366724.Cliff.fourth
