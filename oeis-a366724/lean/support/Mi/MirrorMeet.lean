import MirrorSize
namespace A366724.Mirror
open A366724.Fiber
variable {b t m : ℕ}

theorem line_overlap (k : cross m t) : m.gcd t ∣ 749 ∧ m.gcd (t+5) ∣ 6912 := by
  have e := short_support k
  constructor
  · let d := m.gcd t
    have l : (d:ℤ) ∣ shortPoly t :=
      (Int.ofNat_dvd.mpr (Nat.gcd_dvd_left _ _)).trans e
    have r : (d:ℤ) ∣ t := Int.ofNat_dvd.mpr (Nat.gcd_dvd_right _ _)
    have s : d ∣ 2247 := by
      apply Int.ofNat_dvd.mp
      rw [Nat.cast_ofNat,show (2247:ℤ)=(t:ℤ)*((t:ℤ)^3-58*(t:ℤ)+768)-shortPoly t by unfold shortPoly;ring]
      exact dvd_sub (dvd_mul_of_dvd_left r _) l
    have q : (3:ℕ).Coprime d :=
      (by decide : Nat.Prime 3).coprime_iff_not_dvd.mpr
        fun f ↦ no_three k ⟨f.trans (Nat.gcd_dvd_left _ _),f.trans (Nat.gcd_dvd_right _ _)⟩
    exact q.symm.dvd_of_dvd_mul_left (show d ∣ 3*749 from s)
  let d := m.gcd (t+5)
  have l : (d:ℤ) ∣ shortPoly t :=
    (Int.ofNat_dvd.mpr (Nat.gcd_dvd_left _ _)).trans e
  have r : (d:ℤ) ∣ (t:ℤ)+5 := by exact_mod_cast (show d ∣ t+5 from Nat.gcd_dvd_right _ _)
  apply Int.ofNat_dvd.mp
  rw [Nat.cast_ofNat,show (6912:ℤ)=((t:ℤ)+5)*((t:ℤ)^3-5*(t:ℤ)^2-33*t+933)-shortPoly t
    by unfold shortPoly;ring]
  exact dvd_sub (dvd_mul_of_dvd_left r _) l

theorem pair_overlap (h : Candidate b (b+m)) (r : t=m+2*b+1) (k : cross m t) :
    (overlap1 m t).gcd (piece1 m t) ∣ 2192 ∧
    (overlap6 m t).gcd (piece6 m t) ∣ 1968 := by
  obtain ⟨x,y⟩ := split h r k
  constructor
  · let d := (overlap1 m t).gcd (piece1 m t)
    have f : d ∣ m+1 := (Nat.gcd_dvd_left _ _).trans (Nat.gcd_dvd_left _ _)
    have a : (d:ℤ) ∣ (m:ℤ)+1 := by exact_mod_cast f
    have w : (d:ℤ) ∣ left m := (Int.ofNat_dvd.mpr (Nat.gcd_dvd_right _ _)).trans x
    apply Int.ofNat_dvd.mp
    rw [Nat.cast_ofNat,show (2192:ℤ)=((m:ℤ)+1)*((m:ℤ)^2-2*m-55)-left m by unfold left;ring]
    exact dvd_sub (dvd_mul_of_dvd_left a _) w
  let d := (overlap6 m t).gcd (piece6 m t)
  have f : d ∣ m+6 := (Nat.gcd_dvd_left _ _).trans (Nat.gcd_dvd_left _ _)
  have a : (d:ℤ) ∣ (m:ℤ)+6 := by exact_mod_cast f
  have w : (d:ℤ) ∣ right m := (Int.ofNat_dvd.mpr (Nat.gcd_dvd_right _ _)).trans y
  apply Int.ofNat_dvd.mp
  rw [Nat.cast_ofNat,show (1968:ℤ)=right m-((m:ℤ)+6)*((m:ℤ)^2+48*m-520) by unfold right;ring]
  exact dvd_sub w (dvd_mul_of_dvd_left a _)

end A366724.Mirror
#print axioms A366724.Mirror.line_overlap
#print axioms A366724.Mirror.pair_overlap
