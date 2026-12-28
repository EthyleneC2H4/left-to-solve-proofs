import ScopeLeft
import ScopeRight
import ScopeBound

namespace A366724.Bay.Scope
open MW

theorem beyond {x m : ℤ} (h : x^3-47*x*m^2-144*m^3-29*x+192=0)
    (s : 6 ≤ m) : 10^5086 < m :=
  ceiling (n:=9) oneSide otherSide (by decide +kernel) h s

end A366724.Bay.Scope
#check @A366724.Bay.Scope.beyond
#print axioms A366724.Bay.Scope.beyond

