import DiaFinish
import MoveHundred

namespace A366724.Ranges
open Quartic Moving OMA.R_oeis_a366724_R2
variable {a h l d : ℕ}

structure Guard (a d l : ℕ) : Prop where
  d7 : 7 ≤ d
  lower : d < 5*l
  power : 2*(l+d)^4 < (l+d+l)^4
  length : l+d+l ≤ 3*d^2
  perimeter : Diagonal.mixed d l
  full : d ∣ 54*l^2 → (l+d+l)^10 ≤ 10^50*d^13
  side : l+d ≤ (10*a)^17*((l+d).gcd l)^7 ∧ ((l+d).gcd l)^2 ≤ 82*a^3*(l+d)
  line : Rigid a l d
  large : (2*a+1)^2 ≤ 2*(a+(l+d))+1 →
    (10:ℤ)^2320 < 2*((a+(l+d):ℕ):ℤ)+1 ∧ 10^2302 < a^17*((l+d).gcd l)^7 ∧
    ∀ t k m : ℕ, 1 ≤ t → t ≤ 2 → 1 ≤ m →
      Lump (t*l+k*d) m → 10^2286 < a^38*m^7
  hundred : a ≤ 100 →
    (2*a+1)^2 ≤ 2*(a+(l+d))+1 ∧ 10^324 < (l+d).gcd l ∧
    ∀ t k m : ℕ, 1 ≤ t → t ≤ 2 → 1 ≤ m → Lump (t*l+k*d) m → 10^315 < m

theorem necessary (a1 : 1 ≤ a) (h1 : 1 ≤ h) (l1 : 1 ≤ l)
    (eq : inc a h = inc (a+h) l) : Guard a (h-l) l := by
  have fall := descending_jump a1 h1 l1 eq
  obtain ⟨d,rfl⟩ := Nat.exists_eq_add_of_le fall.le
  rw [Nat.add_sub_cancel_left]
  have d7 : 7 ≤ d := by
    by_contra! z
    by_cases t : d=1
    · subst d
      exact exclude_one a1 l1 eq
    exact exclude_small a1 (by omega) (by omega) l1 eq
  have x : Actual a (l+d) l := by
    refine ⟨a1,h1,l1,?_⟩
    change Quartic.P a + Quartic.P (a+(l+d)+l)=2*Quartic.P (a+(l+d))
    unfold inc at eq
    omega
  refine ⟨d7,short_jump_lower a1 (by omega) l1 eq,power_cut a1 l1 eq,sharp_jumps d7 eq,
    Diagonal.jump d7 eq,Diagonal.thirteen d7 eq,x.bounds,?_,?_,?_⟩
  · simpa only [Nat.add_sub_cancel_left] using x.all_lanes
  · intro sm
    refine ⟨(x.tall sm).2,x.primitive sm,?_⟩
    intro t k m t0 t1 mp w
    exact x.lane (k:=k) sm t0 t1 mp (by simpa only [Nat.add_sub_cancel_left] using w)
  · intro ca
    refine ⟨x.first100 ca,x.large_gcd ca,?_⟩
    intro t k m t0 t1 mp w
    exact x.all_heavy (k:=k) ca t0 t1 mp (by simpa only [Nat.add_sub_cancel_left] using w)

def Exclusion : Prop :=
  ∀ a d l : ℕ, 1 ≤ a → 1 ≤ l → a < 4*l*(l+d+l+1) →
    Guard a d l → inc a (l+d) ≠ inc (a+(l+d)) l

theorem exact_H2 : H2 ↔ Exclusion := by
  constructor
  · intro x a d l a1 l1 h g
    exact reduce_starts x _ _ _ l1 (by have := g.d7;omega) a1 h
  intro x
  change FixedImbalance
  intro d l a _ l1 _ a1 size _ now
  apply lt_of_le_of_ne now
  intro q
  have z := necessary a1 (by omega) l1 q.symm
  rw [Nat.add_sub_cancel_left] at z
  exact x a d l a1 l1 size z q.symm

end A366724.Ranges
#check @A366724.Ranges.exact_H2
#print axioms A366724.Ranges.necessary
#print axioms A366724.Ranges.exact_H2
