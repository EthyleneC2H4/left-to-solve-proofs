import OrbitBand
import OrbitShort
import OrbitLarge

namespace A366724.Bay.Orbit
open MW

local instance useP5 : Fact (Nat.Prime 5) := ⟨by norm_num⟩
local instance useP7 : Fact (Nat.Prime 7) := ⟨by norm_num⟩
local instance useP11 : Fact (Nat.Prime 11) := ⟨by norm_num⟩
local instance useP13 : Fact (Nat.Prime 13) := ⟨by norm_num⟩
local instance useP23 : Fact (Nat.Prime 23) := ⟨by norm_num⟩
local instance useP163 : Fact (Nat.Prime 163) := ⟨by norm_num⟩

def Free (x m : ℤ) := ∀ p : ℕ, p.Prime → 2 < p → p ≤ 50000 →
    ¬(p:ℤ) ∣ m ∧ ¬(p:ℤ) ∣ J x m

variable {x m i j : ℤ}

theorem odd_index (e : plane x m=0) (s : 6 ≤ m) (u : Free x m)
    (f : point e s=word i j) (o : ¬4 ∣ x) : (i+3*j)%6=1 := by
  obtain ⟨v,w⟩ := u 5 (by decide) (by decide) (by decide)
  have h := sieve m5 tab5 e s f v w trivial
  have a := actual_odd e s f o
  change (i+3*j)%6=0 ∨ (i+3*j)%6=1 at h
  omega

theorem direct (e : plane x m=0) (s : 6 ≤ m) (u : Free x m) (z : ℤ) :
    m ≠ z^2 ∧ m ≠ z^3 ∧ m ≠ z^5 ∧ m ≠ z^11 ∧ m ≠ z^17 := by
  obtain ⟨i,j,f⟩ := word_of e s
  obtain ⟨a,b⟩ := u 13 (by decide) (by decide) (by decide)
  obtain ⟨c,d⟩ := u 11 (by decide) (by decide) (by decide)
  have y := never_power e s z
  refine ⟨y.1,?_,?_,y.2.2⟩
  · intro h
    exact sieve third1 tab13 e s f a b (is_power (r:=1) (n:=3) (b:=z) (by simpa using h))
  intro h
  exact sieve fifth1 tab11 e s f c d (is_power (r:=1) (n:=5) (b:=z) (by simpa using h))

theorem twice (e : plane x m=0) (s : 6 ≤ m) (u : Free x m) (o : ¬4 ∣ x) (z : ℤ) :
    m ≠ 2*z^2 ∧ m ≠ 2*z^3 ∧ m ≠ 2*z^5 ∧ m ≠ 2*z^11 := by
  obtain ⟨i,j,f⟩ := word_of e s
  have w := odd_index e s u f o
  obtain ⟨a,b⟩ := u 5 (by decide) (by decide) (by decide)
  obtain ⟨c,d⟩ := u 163 (by norm_num) (by decide) (by decide)
  obtain ⟨l,k⟩ := u 11 (by decide) (by decide) (by decide)
  obtain ⟨v,t⟩ := u 23 (by decide) (by decide) (by decide)
  refine ⟨?_,?_,?_,?_⟩
  · intro h
    have g := sieve pair5 tab5 e s f a b (is_power (r:=2) (n:=2) (b:=z) h)
    change (i+3*j)%6=0 at g
    omega
  · intro h
    have g := sieve third2 tab163 e s f c d (is_power (r:=2) (n:=3) (b:=z) h)
    change (i+15*j)%24%6 ≠ 1 at g
    omega
  · intro h
    have g := sieve fifth2 tab11 e s f l k (is_power (r:=2) (n:=5) (b:=z) h)
    change (i+6*j)%15%3 ≠ 1 at g
    omega
  intro h
  exact sieve eleven2 tab23 e s f v t (is_power (r:=2) (n:=11) (b:=z) h) w

theorem gap (e : plane x m=0) (s : 6 ≤ m) (u : Free x m) (z : ℤ) :
    J x m ≠ 8*z^11 ∧ J x m ≠ 2*z^11 ∧ J x m ≠ 8*z^3 := by
  obtain ⟨i,j,f⟩ := word_of e s
  obtain ⟨a,b⟩ := u 23 (by decide) (by decide) (by decide)
  obtain ⟨c,d⟩ := u 7 (by decide) (by decide) (by decide)
  exact ⟨fun h ↦ sieve gap11a tab23 e s f a b (is_power (r:=8) (n:=11) (b:=z) h),
    fun h ↦ sieve gap11b tab23 e s f a b (is_power (r:=2) (n:=11) (b:=z) h),
    fun h ↦ sieve gap3a tab7 e s f c d (is_power (r:=8) (n:=3) (b:=z) h)⟩

end A366724.Bay.Orbit
#print axioms A366724.Bay.Orbit.direct
#print axioms A366724.Bay.Orbit.twice
#print axioms A366724.Bay.Orbit.gap
