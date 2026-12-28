import SecantThree
namespace A366724.Secant
open A366724.Contact A366724.Moving
variable {a m d p q i j w : ℕ}

def pack (m d : ℕ) := U m d * factor m d 1 * factor m d 2

theorem decomposed (m d : ℕ) :
    common m d*factor m d 1=m+d ∧ common m d*factor m d 2=m+d+m := by
  rw [raw,raw]
  omega

namespace Solution
variable (e : Hit a m d)
include e

theorem vp : 0 < V m d := by
  have t := (decomp m d).2.1
  have l := e.positive
  exact Nat.pos_of_ne_zero (by intro h;rw [h,mul_zero] at t;omega)

theorem split :
    V m d*gap a m d=common m d^2*pack m d*(jval a m d).natAbs := by
  apply Nat.eq_of_mul_eq_mul_left e.cp
  obtain ⟨h,l⟩ := decomposed m d
  rw [← mul_assoc,(decomp m d).2.1,exact_product e]
  conv =>
    lhs
    rw [← show common m d^3*pack m d=(m+d)*m*(m+d+m) by
      have t := (decomp m d).1
      unfold pack
      rw [show common m d^3*(U m d*factor m d 1*factor m d 2)=
        (common m d*factor m d 1)*(common m d*U m d)*(common m d*factor m d 2) by ring,h,t,l]]
  ring

theorem packed_coprime : (pack m d).gcd (V m d) ∣ 2 := by
  have w : (U m d * factor m d 1).Coprime (V m d) :=
    Nat.coprime_mul_iff_left.mpr ⟨e.primitive.symm,by
      rw [factor,one_mul,add_comm]
      exact Nat.coprime_add_self_left.mpr e.primitive.symm⟩
  have t : (factor m d 2).gcd (V m d) ∣ V m d := Nat.gcd_dvd_right _ _
  have h : (factor m d 2).gcd (V m d) ∣ V m d+2*U m d := Nat.gcd_dvd_left _ _
  rw [pack,w.gcd_mul_left_cancel]
  exact (e.primitive.of_dvd_left t).dvd_of_dvd_mul_right ((Nat.dvd_add_iff_right t).mpr h)

theorem largeJ : 24*V m d < (jval a m d).natAbs := by
  have p := big e
  have u : 3*(a+(m+d))^2 < (jval a m d).natAbs := by
    apply Int.ofNat_lt.mp
    rw [Int.natCast_natAbs,Nat.cast_mul,Nat.cast_ofNat,Nat.cast_pow,Nat.cast_add,Nat.cast_add]
    exact p.trans_le (le_abs_self _)
  have r := Filters.beyond e
  have k : V m d ≤ d := Nat.div_le_self _ _
  nlinarith only [u,k,r,Nat.zero_le a,Nat.zero_le m]

theorem square_pair (hp : p.Prime) (hq : q.Prime) (c : total a m d ∣ p^2*q) :
    ∃ y : ℕ, 0 < y ∧ common m d=p*y ∧ y^2*pack m d ∣ 24*V m d := by
  obtain ⟨_,h,_,_⟩ := prime_times e hp hq c
  obtain ⟨y,u⟩ := h
  have xy : 0 < y := by have := e.cp; exact Nat.pos_of_ne_zero (by intro t;rw [t,mul_zero] at u;omega)
  have w : y^2*pack m d*(jval a m d).natAbs ∣ 24*V m d*q := by
    have f := mul_dvd_mul (dvd_refl (V m d)) (mul_dvd_mul (dvd_refl 24) c)
    rw [← relate,split e,u,mul_pow p,
      show V m d*(24*(p^2*q))=p^2*(24*V m d*q) by ring,
      mul_assoc (p^2) (y^2),mul_assoc (p^2)] at f
    exact Nat.dvd_of_mul_dvd_mul_left (pow_pos hp.pos _) f
  have z : q ∣ (jval a m d).natAbs := by
    by_contra no
    have k := (dvd_mul_left _ _).trans w
    have t := (hq.coprime_iff_not_dvd.mpr no).symm.dvd_of_dvd_mul_right k
    exact (largeJ e).not_ge (Nat.le_of_dvd (Nat.mul_pos (by decide) (vp e)) t)
  refine ⟨y,xy,u,?_⟩
  exact Nat.dvd_of_mul_dvd_mul_right hq.pos ((mul_dvd_mul (dvd_refl _) z).trans w)

end Solution
end A366724.Secant
#print axioms A366724.Secant.Solution.square_pair
#print axioms A366724.Secant.Solution.packed_coprime
