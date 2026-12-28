import SecantProduct
namespace A366724.Secant
open A366724.Moving A366724.Contact
variable {a m d : ℕ}

theorem shift (n v : ℕ) : P (n+v)-P n=(v:ℤ)*R n v := by
  unfold P R A B C
  push_cast
  ring

theorem whole (n : ℕ) : (24:ℤ) ∣ P n := by
  have p : ∀ i : Fin 24, let x := (i.val:ZMod 24)
      (x-1)*(x^3+3*x^2-10*x+72) = 0 := by decide +kernel
  rw [← show ((24:ℕ):ℤ)=(24:ℤ) from rfl,← ZMod.intCast_zmod_eq_zero_iff_dvd]
  unfold P
  push_cast
  simpa only [ZMod.natCast_mod] using p ⟨n%24,Nat.mod_lt n (by decide)⟩

theorem relate (a m d : ℕ) : gap a m d=24*total a m d := by
  have p : (24:ℕ) ∣ gap a m d :=
    Int.ofNat_dvd.mp (Int.dvd_natAbs.mpr (dvd_sub (whole _) (whole _)))
  exact (Nat.mul_div_cancel' p).symm

theorem firstDiv (a m d : ℕ) : m+d ∣ gap a m d := by
  rw [gap,shift,Int.natAbs_mul,Int.natAbs_natCast]
  exact dvd_mul_right _ _

theorem secant_div (a m d : ℕ) : Z a m d ∣ gap a m d := by
  have v : (Z a m d:ℤ) ∣ R a ((m:ℤ)+d) := by
    rw [first a _ ((m:ℤ)+d+m)]
    exact dvd_add (dvd_mul_of_dvd_left (cover a m d).1 _) (cover a m d).2
  apply Int.ofNat_dvd.mp
  unfold gap
  rw [Int.dvd_natAbs,shift,Nat.cast_add]
  exact dvd_mul_of_dvd_right v _

namespace Solution
variable (p : Hit a m d)
include p

theorem secondDiv : m ∣ gap a m d := by
  apply Int.ofNat_dvd.mp
  unfold gap
  rw [Int.dvd_natAbs,show P (a+(m+d))-P a=P (a+(m+d)+m)-P (a+(m+d)) by
    linarith only [p.eq],shift]
  exact dvd_mul_right _ _

theorem pairDiv : m+d+m ∣ 2*gap a m d := by
  have t : ((m+d+m:ℕ):ℤ) ∣ 2*(P (a+(m+d))-P a) := by
    rw [show 2*(P (a+(m+d))-P a)=P (a+(m+d)+m)-P a by linarith only [p.eq],
      Nat.add_assoc a (m+d) m,shift]
    exact dvd_mul_right _ _
  simpa only [gap,Int.natAbs_mul,Int.natAbs_natCast,show (2:ℤ).natAbs=2 by rfl] using
    (Int.natAbs_dvd_natAbs.mpr t)

theorem date_pos : 0 < total a m d := by
  have j : 0 < P (a+(m+d))-P a := by
    apply sub_pos.mpr
    exact Quartic.p_strict (by have := p.hl;omega)
  have q : 0 < gap a m d := Int.natAbs_pos.mpr j.ne'
  rw [relate] at q
  omega

end Solution
end A366724.Secant
#print axioms A366724.Secant.secant_div
#print axioms A366724.Secant.Solution.pairDiv
#print axioms A366724.Secant.Solution.date_pos
