import SecantGap
namespace A366724.Secant
open A366724.Moving A366724.Contact
variable {a m d n p : ℕ}

theorem common_gaps (l : n ∣ common m d) :
    (n:ℤ) ∣ (m:ℤ)+d ∧ (n:ℤ) ∣ (m:ℤ)+d+m := by
  have u := Int.ofNat_dvd.mpr (l.trans (Nat.gcd_dvd_left d m))
  have v := Int.ofNat_dvd.mpr (l.trans (Nat.gcd_dvd_right d m))
  exact ⟨dvd_add v u,dvd_add (dvd_add v u) v⟩

theorem coeff_B (l : n ∣ common m d) (z : n ∣ Z a m d) : (n:ℤ) ∣ B a := by
  obtain ⟨u,v⟩ := common_gaps l
  have r := (Int.ofNat_dvd.mpr z).trans (cover a m d).1
  unfold jval J at r
  have g := dvd_add (dvd_add (dvd_add (u.pow (by decide : 2 ≠ 0))
    (dvd_mul_of_dvd_left u ((m:ℤ)+d+m))) (v.pow (by decide : 2 ≠ 0)))
    (dvd_mul_of_dvd_right (dvd_add u v) (A a))
  exact (dvd_add_right g).mp r

theorem coeff_C (l : n ∣ common m d) (z : n ∣ Z a m d) : (n:ℤ) ∣ C a := by
  have r := (Int.ofNat_dvd.mpr z).trans (cover a m d).2
  unfold kval K at r
  exact (dvd_sub_left (dvd_mul_of_dvd_left
    (dvd_mul_of_dvd_left (common_gaps l).1 _) _)).mp r

theorem combined (l : n ∣ common m d) (z : n ∣ Z a m d) : n ∣ target := by
  apply Int.ofNat_dvd.mp
  rw [base_identity a]
  exact dvd_add (dvd_mul_of_dvd_right (coeff_B l z) _) (dvd_mul_of_dvd_right (coeff_C l z) _)

theorem collision (a m d : ℕ) : (common m d).gcd (Z a m d) ∣ target :=
  combined (Nat.gcd_dvd_left _ _) (Nat.gcd_dvd_right _ _)

theorem nonsquare (hp : p.Prime) (l : p ∣ common m d) : ¬ p^2 ∣ Z a m d := by
  intro h
  have z : p ∣ Z a m d := (dvd_pow_self _ (by decide : 2≠0)).trans h
  have e : p = target := (Nat.prime_dvd_prime_iff_eq hp prime).mp (combined l z)
  subst p
  have c : (target:ℤ) ∣ line a := by
    rw [linear]
    exact dvd_sub (dvd_mul_of_dvd_right (coeff_B l z) _) (dvd_mul_of_dvd_right (coeff_C l z) _)
  have y : (target:ℤ)^2 ∣ C a := by
    have r := (Int.ofNat_dvd.mpr h).trans (cover a m d).2
    unfold kval K at r
    rw [Nat.cast_pow] at r
    obtain ⟨u,v⟩ := common_gaps l
    have g := mul_dvd_mul u v
    rw [← sq] at g
    exact (dvd_sub_left (dvd_mul_of_dvd_left g _)).mp r
  have s : (target:ℤ) ∣ 4*target+3456*line a+4*line a^2 :=
    dvd_add (dvd_add (dvd_mul_left _ _) (dvd_mul_of_dvd_right c _))
      (dvd_mul_of_dvd_right (c.pow (by decide : 2≠0)) _)
  have t := dvd_mul_of_dvd_right y (58^3:ℤ)
  rw [double, sq (target:ℤ)] at t
  have f : (target:ℤ)*target ∣ 384*target := (dvd_add_left (mul_dvd_mul c s)).mp t
  have g := (mul_dvd_mul_iff_right (by decide : (target:ℤ)≠0)).mp f
  exact (by decide : ¬ (target:ℤ) ∣ 384) g

end A366724.Secant
#print axioms A366724.Secant.collision
#print axioms A366724.Secant.nonsquare
