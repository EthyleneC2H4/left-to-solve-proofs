import OrbitStrong
namespace A366724.Bay.Orbit
open MW

local instance p5 : Fact (Nat.Prime 5) := ⟨by norm_num⟩
local instance p19 : Fact (Nat.Prime 19) := ⟨by norm_num⟩
local instance p23 : Fact (Nat.Prime 23) := ⟨by norm_num⟩
local instance p103 : Fact (Nat.Prime 103) := ⟨by norm_num⟩

variable {x m : ℤ}

theorem word_of (e : plane x m=0) (s : 6 ≤ m) : ∃ i j, point e s=word i j :=
  generates examined (point e s)

theorem never_power (e : plane x m=0) (s : 6 ≤ m) (u : ℤ) :
    m ≠ u^2 ∧ m ≠ u^9 ∧ m ≠ u^11 ∧ m ≠ u^17 := by
  obtain ⟨i,j,f⟩ := word_of e s
  refine ⟨?_,?_,?_,?_⟩
  · intro h
    have a := loose sq5 tab5 e s f (is_power (r:=1) (n:=2) (b:=u) (by simpa using h))
    have b := loose sq23 tab23 e s f (is_power (r:=1) (n:=2) (b:=u) (by simpa using h))
    change (i+3*j)%6=1 ∨ (i+3*j)%6=3 at a
    change (i+3*j)%6 ≠ 1 ∧ (i+3*j)%6 ≠ 3 at b
    exact a.elim b.1 b.2
  · intro h
    exact loose no9 tab19 e s f (is_power (r:=1) (n:=9) (b:=u) (by simpa using h))
  · intro h
    exact loose no11 tab23 e s f (is_power (r:=1) (n:=11) (b:=u) (by simpa using h))
  intro h
  exact loose no17 tab103 e s f (is_power (r:=1) (n:=17) (b:=u) (by simpa using h))

end A366724.Bay.Orbit
#check @A366724.Bay.Orbit.never_power
#print axioms A366724.Bay.Orbit.never_power

