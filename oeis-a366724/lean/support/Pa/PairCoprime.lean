import PairRays

namespace A366724.Pair
open Contact Secant
variable {a m d p : ℕ}

theorem bad_shift {a : ℕ} (x : (target:ℤ) ∣ Moving.B a)
    (y : (target:ℤ)^2 ∣ Moving.C a) : False := by
  have u : (target:ℤ) ∣ Moving.C a := (dvd_pow_self _ (by decide : 2≠0)).trans y
  have c : (target:ℤ) ∣ line a := by
    rw [linear]
    exact dvd_sub (dvd_mul_of_dvd_right x _) (dvd_mul_of_dvd_right u _)
  have s : (target:ℤ) ∣ 4*target+3456*line a+4*line a^2 :=
    dvd_add (dvd_add (dvd_mul_left _ _) (dvd_mul_of_dvd_right c _))
      (dvd_mul_of_dvd_right (c.pow (by decide : 2≠0)) _)
  have t := dvd_mul_of_dvd_right y (58^3:ℤ)
  rw [double, sq (target:ℤ)] at t
  have f : (target:ℤ)*target ∣ 384*target := (dvd_add_left (mul_dvd_mul c s)).mp t
  exact (by decide : ¬ (target:ℤ) ∣ 384)
    ((mul_dvd_mul_iff_right (by decide : (target:ℤ)≠0)).mp f)

theorem Ray.avoid (r : Ray m d) (e : Hit a m d) (hp : p.Prime) (l : p ∣ m) :
    ¬p ∣ (jval a m d).natAbs := by
  intro q
  have t : (p:ℤ) ∣ jval a m d := Int.dvd_natAbs.mp (Int.ofNat_dvd.mpr q)
  have u : (p:ℤ)^2 ∣ kval a m d := by
    have f := mul_dvd_mul (Int.ofNat_dvd.mpr l) t
    rw [sq]
    rcases r.KJ e with h|h
    · rwa [h]
    rw [h,neg_mul,dvd_neg]
    exact f
  have j : p ∣ Z a m d := by
    have c : (p:ℤ) ∣ kval a m d := (dvd_pow_self _ (by decide : 2≠0)).trans u
    exact Nat.dvd_gcd q (Int.ofNat_dvd.mp (Int.dvd_natAbs.mpr c))
  have k : p ∣ common m d := by rwa [r.cm]
  have z : (p:ℤ)^2 ∣ Moving.C a :=
    (dvd_sub_left u).mp ((pow_dvd_pow_of_dvd (Int.ofNat_dvd.mpr l) 2).trans r.subtract)
  have f := coeff_B k j
  have w := (Nat.prime_dvd_prime_iff_eq hp prime).mp (combined k j)
  subst p
  exact bad_shift f z

end A366724.Pair
#print axioms A366724.Pair.bad_shift
#print axioms A366724.Pair.Ray.avoid
