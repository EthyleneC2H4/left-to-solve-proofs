import FiberScore
namespace A366724.Fiber
variable {b c a d m n j : ℕ}

theorem b_plain (b : ℕ) : b.gcd (partB b).natAbs ∣ 164 := by
  let d := b.gcd (partB b).natAbs
  have x : (d:ℤ) ∣ (b:ℤ) := by exact_mod_cast (show d ∣ b from Nat.gcd_dvd_left _ _)
  have y : (d:ℤ) ∣ partB b := Int.dvd_natAbs.mp
    (by exact_mod_cast (show d ∣ (partB b).natAbs from Nat.gcd_dvd_right _ _))
  have q : (d:ℤ) ∣ 164 := by
    rw [show (164:ℤ)=partB b-(b:ℤ)*(2*(b:ℤ)^2+4*b-26) by unfold partB;ring]
    exact dvd_sub y (dvd_mul_of_dvd_left x _)
  exact_mod_cast q

theorem combin (b : ℕ) :
    ((quadA b).natAbs*(quadB b).natAbs).gcd (partB b).natAbs ∣
      202232871364832570370816 * 313901796384 := by
  have a : (quadA b).natAbs.gcd (partB b).natAbs ∣ 202232871364832570370816 := by
    let d := (quadA b).natAbs.gcd (partB b).natAbs
    have x : (d:ℤ) ∣ quadA b := Int.dvd_natAbs.mp
      (by exact_mod_cast (show d ∣ (quadA b).natAbs from Nat.gcd_dvd_left _ _))
    have y : (d:ℤ) ∣ partB b := Int.dvd_natAbs.mp
      (by exact_mod_cast (show d ∣ (partB b).natAbs from Nat.gcd_dvd_right _ _))
    have q : (d:ℤ) ∣ 202232871364832570370816 := by
      rw [show (202232871364832570370816:ℤ)=
          (1162857066146338858819-81924897260055369779*(b:ℤ))*partB b+
          (12177194833066*(b:ℤ)^2-104483978029914*b-869593720202980)*quadA b by
        unfold partB quadA;ring]
      exact dvd_add (dvd_mul_of_dvd_right y _) (dvd_mul_of_dvd_right x _)
    exact_mod_cast q
  have r : (quadB b).natAbs.gcd (partB b).natAbs ∣ 313901796384 := by
    let d := (quadB b).natAbs.gcd (partB b).natAbs
    have x : (d:ℤ) ∣ quadB b := Int.dvd_natAbs.mp
      (by exact_mod_cast (show d ∣ (quadB b).natAbs from Nat.gcd_dvd_left _ _))
    have y : (d:ℤ) ∣ partB b := Int.dvd_natAbs.mp
      (by exact_mod_cast (show d ∣ (partB b).natAbs from Nat.gcd_dvd_right _ _))
    have q : (d:ℤ) ∣ 313901796384 := by
      rw [show (313901796384:ℤ)=(3270616981-501073721*(b:ℤ))*partB b+
          (1624226*(b:ℤ)^2-9485514*b+13504060)*quadB b by unfold partB quadB;ring]
      exact dvd_add (dvd_mul_of_dvd_right y _) (dvd_mul_of_dvd_right x _)
    exact_mod_cast q
  rw [Nat.gcd_comm] at a r ⊢
  exact (gcd_mul_dvd_mul_gcd _ _ _).trans (mul_dvd_mul a r)

def axis (b c : ℕ) := (sqLeft b c).lcm (sqRight b c)
def side (b c : ℕ) := (firstPart b c).lcm (lastPart b c)

theorem base_div (b c : ℕ) : axis b c ∣ b^2 := by
  exact Nat.lcm_dvd
    ((Nat.gcd_dvd_left _ _).trans (pow_dvd_pow_of_dvd (Nat.gcd_dvd_left _ _) 2))
    ((Nat.gcd_dvd_left _ _).trans (pow_dvd_pow_of_dvd (Nat.gcd_dvd_left _ _) 2))

theorem gc_mono (a : b ∣ n) (u : c ∣ m) : b.gcd c ∣ n.gcd m :=
  Nat.dvd_gcd ((Nat.gcd_dvd_left _ _).trans a) ((Nat.gcd_dvd_right _ _).trans u)

theorem between_two (b c : ℕ) :
    (axis b c).gcd (side b c) ≤ 10^24 := by
  have l : side b c ∣ firstPart b c * lastPart b c :=
    Nat.lcm_dvd (dvd_mul_right _ _) (dvd_mul_left _ _)
  have y : (side b c).gcd b ∣ 13252525 * 16475 := by
    have a := commonA b c
    have u := commonB b c
    rw [Nat.gcd_comm] at a u
    rw [Nat.gcd_comm]
    exact (gc_mono (dvd_refl _) l).trans ((gcd_mul_dvd_mul_gcd _ _ _).trans (mul_dvd_mul a u))
  have r : (axis b c).gcd (side b c) ∣ (13252525 * 16475)^2 := by
    rw [Nat.gcd_comm] at y
    exact (gc_mono (base_div b c) (dvd_refl _)).trans
      (gcd_pow_left_dvd_pow_gcd.trans (pow_dvd_pow_of_dvd y 2))
  exact (Nat.le_of_dvd (by decide) r).trans (by decide)

theorem outer_gcd (b c : ℕ) :
    ((axis b c).lcm (side b c)).gcd (crossing b c) ≤ 10^41 := by
  have sides : side b c ∣ (quadA b).natAbs*(quadB b).natAbs :=
    Nat.lcm_dvd ((Nat.gcd_dvd_right _ _).trans (dvd_mul_right _ _))
      ((Nat.gcd_dvd_right _ _).trans (dvd_mul_left _ _))
  have axisPart : (axis b c).gcd (partB b).natAbs ∣ 164^2 :=
    (gc_mono (base_div b c) (dvd_refl _)).trans
      (gcd_pow_left_dvd_pow_gcd.trans (pow_dvd_pow_of_dvd (b_plain b) _))
  have sidePart : (side b c).gcd (partB b).natAbs ∣
      202232871364832570370816 * 313901796384 :=
    (gc_mono sides (dvd_refl _)).trans (combin b)
  have z : ((axis b c).lcm (side b c)).gcd (crossing b c) ∣
      164^2*(202232871364832570370816 * 313901796384) := by
    rw [Nat.gcd_comm] at sidePart axisPart ⊢
    have k : (axis b c).lcm (side b c) ∣ (axis b c)*(side b c) :=
      Nat.lcm_dvd (dvd_mul_right _ _) (dvd_mul_left _ _)
    exact (gc_mono (Nat.gcd_dvd_right _ _) k).trans
      ((gcd_mul_dvd_mul_gcd _ _ _).trans (mul_dvd_mul axisPart sidePart))
  exact (Nat.le_of_dvd (by decide) z).trans (by decide +kernel)
end A366724.Fiber
#print axioms A366724.Fiber.between_two
#print axioms A366724.Fiber.outer_gcd
