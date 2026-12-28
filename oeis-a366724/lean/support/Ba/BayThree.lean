import BayProjectionMap

namespace A366724.Bay

variable {x m : ℤ} {P : Base}

theorem Base.d3 (P : Base) : 3 ∣ P.g ↔ (3:ℤ) ∣ P.u+214*P.v := by
  constructor
  · intro y
    have t := (Int.ofNat_dvd.mpr y).trans P.right
    exact t
  intro e
  exact Int.dvd_gcd (by decide) e

theorem Base.d8 (P : Base) : 8 ∣ P.g ↔ (8:ℤ) ∣ P.u+214*P.v := by
  constructor
  · intro y
    have t := (Int.ofNat_dvd.mpr y).trans P.right
    exact t
  intro e
  exact Int.dvd_gcd (by decide) e

theorem triple (h : den x m*(P.u+214*P.v)=24*line x m*P.v) :
    3 ∣ P.g ↔ ¬(3:ℤ) ∣ x := by
  have a : ((den x m:ℤ):ZMod 3) = 2*x := by
    unfold den
    push_cast
    rw [show (126:ZMod 3)=0 by decide,show (318:ZMod 3)=0 by decide,show (5:ZMod 3)=2 by decide]
    ring
  constructor
  · intro z q
    have k := P.vunit z
    have w : (3:ℤ) ∣ den x m := by unfold den;omega
    obtain ⟨l,y⟩ := w
    obtain ⟨t,r⟩ := P.d3.mp z
    rw [y,r] at h
    have b : 3*l*t=8*line x m*P.v := by
      apply mul_left_cancel₀ (by decide : (3:ℤ)≠0)
      linear_combination h
    have f : (3:ℤ) ∣ 8*line x m :=
      A366724.Ark.unit_dvd k (by rw [mul_comm,← b];exact dvd_mul_of_dvd_left (dvd_mul_right _ _) _)
    unfold line at f
    omega
  intro n
  have k : ((x:ℤ):ZMod 3) ≠ 0 := by
    intro t
    exact n ((ZMod.intCast_zmod_eq_zero_iff_dvd _ 3).mp t)
  apply P.d3.mpr
  apply A366724.Ark.unit_dvd (t:=den x m) (p:=3) (by rw [a]; exact mul_ne_zero (by decide) k)
  rw [h]
  exact dvd_mul_of_dvd_left (dvd_mul_of_dvd_left (by decide : ((3:ℕ):ℤ) ∣ 24) _) _

theorem special (e : plane x m=0) (d : den x m=0) : m=3 ∧ x= -12 := by
  have k : (m-3)^2*(311721*m-591683)=0 := by
    apply mul_left_cancel₀ (by decide : (-6:ℤ) ≠ 0)
    unfold plane at e
    unfold den at d
    linear_combination 125*e-(14701*m^2-80136*m+25*x^2+x*(1590-630*m)+100399)*d
  have z : m-3=0 := eq_zero_of_pow_eq_zero ((mul_eq_zero.mp k).resolve_right (by omega))
  unfold den at d
  omega

end A366724.Bay
#print axioms A366724.Bay.triple
#print axioms A366724.Bay.special
