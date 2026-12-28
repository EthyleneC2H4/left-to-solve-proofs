import PairCancel

namespace A366724.Pair
open Contact Secant
variable {a m d p q i j r s n z : ℕ}

theorem natural (a m d : ℕ) : Z a m d ∣ (jval a m d).natAbs :=
  Int.ofNat_dvd.mp (Int.dvd_natAbs.mpr (cover a m d).1)

namespace Sources
variable (e : Sources a m d p q)
include e

theorem q_large : q ∣ (jval a m d).natAbs := by
  suffices h : q ∣ Z a m d from h.trans (natural _ _ _)
  by_contra x
  obtain ⟨i,j,f⟩ := e.covered
  have w := secant_div a m d
  rw [relate] at w
  have g := w.trans (mul_dvd_mul (dvd_refl 24) f)
  rw [mul_comm,mul_assoc] at g
  have b := (e.hq.coprime_iff_not_dvd.mpr x).symm
  rw [mul_left_comm (p^i)] at g
  have k := small e.hp (nonsquare e.hp e.inside)
    ((b.pow_right j).dvd_of_dvd_mul_left g)
  have t := (Solution.large e.hit).trans_le
    (Nat.le_of_dvd (Nat.mul_pos e.hp.pos (by decide)) k)
  have l := Nat.le_of_dvd e.hit.cp e.inside
  have u := Filters.beyond e.hit
  nlinarith only [u,l,t,Nat.zero_le a,e.hp.pos]

theorem p_part (n : ℕ) : (Z a m d).gcd (p^n) ∣ target := by
  obtain ⟨k,_,r⟩ := (Nat.dvd_prime_pow e.hp).mp (Nat.gcd_dvd_right (Z a m d) (p^n))
  have w := Nat.gcd_dvd_left (Z a m d) (p^n)
  rw [r] at w ⊢
  have t : k ≤ 1 := by
    by_contra! b
    exact nonsquare e.hp e.inside ((pow_dvd_pow p (by omega : 2 ≤ k)).trans w)
  exact combined ((show p^k ∣ p by simpa using pow_dvd_pow p t).trans e.inside) w

theorem p_in_J (w : p^i ∣ (jval a m d).natAbs) : p^i ∣ V m d*target := by
  have u := Int.natAbs_dvd_natAbs.mpr (Solution.divides e.hit)
  rw [Int.natAbs_mul,Int.natAbs_natCast,Int.natAbs_natCast,mul_comm] at u
  have t : p^i ∣ (p^i).gcd (Z a m d)*V m d := dvd_gcd_mul_of_dvd_mul (w.trans u)
  rw [Nat.gcd_comm,mul_comm] at t
  exact t.trans (mul_dvd_mul (dvd_refl _) (e.p_part i))

theorem shape_J :
    ∃ z s : ℕ, 0 < z ∧ ¬q ∣ z ∧ 0 < s ∧ (jval a m d).natAbs=q^s*z ∧
    z ∣ (C (U m d) (V m d)).lcm (V m d*target) := by
  have t := Solution.largeJ e.hit
  have jp : 0 < (jval a m d).natAbs := by omega
  obtain ⟨s,z,f,h⟩ := Nat.exists_eq_pow_mul_and_not_dvd jp.ne' q e.hq.ne_one
  have g : z ∣ (jval a m d).natAbs := by rw [h];exact dvd_mul_left _ _
  have zp := Nat.pos_of_dvd_of_pos g jp
  have sp : 0 < s := by
    have l := e.q_large
    by_contra! b
    rw [h,show s=0 by omega,pow_zero,one_mul] at l
    exact f l
  refine ⟨z,s,zp,f,sp,h,?_⟩
  obtain ⟨i,k,x,y⟩ := Nat.exists_eq_pow_mul_and_not_dvd zp.ne' p e.hp.ne_one
  have kq : ¬q ∣ k := fun r ↦ f (by rw [y];exact dvd_mul_of_dvd_right r _)
  have a1 := e.left (dvd_mul_of_dvd_right
    (((dvd_mul_left k (p^i)).trans (dvd_of_eq y.symm)).trans g) _) x kq
  have a2 := e.p_in_J (((dvd_mul_right (p^i) k).trans (dvd_of_eq y.symm)).trans g)
  rw [y]
  exact ((e.hp.coprime_iff_not_dvd.mpr x).pow_left i).mul_dvd_of_dvd_of_dvd
    (a2.trans (Nat.dvd_lcm_right _ _)) (a1.trans (Nat.dvd_lcm_left _ _))

theorem both_bound (cp : ¬p ∣ V m d*target) (b : common m d=p^i*r)
    (x : ¬p ∣ r) (y : ¬q ∣ r) (jv : (jval a m d).natAbs=q^j*z)
    (zq : ¬q ∣ z) : r^2*z ∣ C (U m d) (V m d) := by
  have g : r ∣ common m d := by rw [b];exact dvd_mul_left _ _
  have f : z ∣ (jval a m d).natAbs := by rw [jv];exact dvd_mul_left _ _
  have zp : ¬ p ∣ z := by
    intro w
    exact cp (by simpa using e.p_in_J (i:=1) (by simpa using w.trans f))
  exact e.left (mul_dvd_mul (pow_dvd_pow_of_dvd g 2) f)
    (e.hp.not_dvd_mul (fun t ↦ x (e.hp.dvd_of_dvd_pow t)) zp)
    (e.hq.not_dvd_mul (fun t ↦ y (e.hq.dvd_of_dvd_pow t)) zq)

end Sources
end A366724.Pair
#print axioms A366724.Pair.Sources.shape_J
#print axioms A366724.Pair.Sources.both_bound
