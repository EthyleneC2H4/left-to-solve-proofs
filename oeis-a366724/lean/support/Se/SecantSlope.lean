import SecantPrime
namespace A366724.Secant
open A366724.Contact A366724.Moving
variable {a m d p q i j w : ℕ}
namespace Solution
variable (e : Hit a m d)
include e

theorem exact_product :
    d*gap a m d=(m+d)*m*(m+d+m)*(jval a m d).natAbs := by
  have s : (d:ℤ)*(P (a+(m+d))-P a)=
      ((m:ℤ)+d)*m*(m+d+m)*jval a m d := by
    rw [shift,Nat.cast_add,first a ((m:ℤ)+d) ((m:ℤ)+d+m)]
    have r := core e
    unfold jval kval at r
    unfold jval
    linear_combination ((m:ℤ)+d)*r
  rw [← Nat.cast_add,← Nat.cast_add] at s
  simpa only [gap,Int.natAbs_mul,Int.natAbs_natCast] using congrArg Int.natAbs s

theorem square_div : common m d^2 ∣ V m d*gap a m d := by
  let g := common m d
  have a1 : g ∣ m := Nat.gcd_dvd_right _ _
  have a2 : g ∣ d := Nat.gcd_dvd_left _ _
  have a3 := dvd_add a1 a2
  have h := mul_dvd_mul a3 (mul_dvd_mul a1 (dvd_add a3 a1))
  rw [← sq g,← mul_assoc] at h
  apply (Nat.mul_dvd_mul_iff_left e.cp).mp
  rw [← mul_assoc,(decomp m d).2.1,exact_product e]
  exact dvd_mul_of_dvd_left h _

theorem force (hp : p.Prime) (hq : q.Prime) (ne : p ≠ q) (dv : p ∣ common m d)
    (z : gap a m d ∣ p*q^i*w) : p ∣ V m d*w := by
  have t := (pow_dvd_pow_of_dvd dv 2).trans (square_div e)
  have s := t.trans (mul_dvd_mul (dvd_refl _) z)
  rw [sq,show V m d*(p*q^i*w)=p*(V m d*w*q^i) by ring] at s
  have g := Nat.dvd_of_mul_dvd_mul_left hp.pos s
  exact (hp.dvd_mul.mp g).resolve_right
    (fun y ↦ ne ((Nat.prime_dvd_prime_iff_eq hp hq).mp (hp.dvd_of_dvd_pow y)))

end Solution
end A366724.Secant
#print axioms A366724.Secant.Solution.exact_product
#print axioms A366724.Secant.Solution.force
