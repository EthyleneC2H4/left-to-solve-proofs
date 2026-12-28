import MoveNorm
import MoveNe

namespace A366724.Moving

variable {a h u b y z n : ℕ}

theorem reduce_common (hb : 0 < b) (h : b^n ∣ y^n*z) :
    b^n ∣ (b.gcd y)^n*z := by
  let g := b.gcd y
  have gp : 0 < g := Nat.gcd_pos_of_pos_left y hb
  have f := Nat.coprime_div_gcd_div_gcd gp
  have u : g*(b/g)=b := Nat.mul_div_cancel' (Nat.gcd_dvd_left _ _)
  have v : g*(y/g)=y := Nat.mul_div_cancel' (Nat.gcd_dvd_right _ _)
  have q : (b/g)^n ∣ (y/g)^n*z := by
    apply Nat.dvd_of_mul_dvd_mul_left (pow_pos gp n)
    rw [← mul_pow,u,← mul_assoc,← mul_pow,v]
    exact h
  have e : (b/g)^n ∣ z :=
    ((f.pow_left n).pow_right n).dvd_of_dvd_mul_left q
  have t := mul_dvd_mul (dvd_refl (g^n)) e
  rw [← mul_pow,u] at t
  exact t


theorem height_F (ha : 1 ≤ a) (ah : a ≤ h) (hu : u ≤ 2*h) :
    (F.atPt a h u).natAbs ≤ 10^17 * a^17 * h^6 := by
  have t : Form.valid 17 3 F := by decide +kernel
  have k : F.weight ≤ 10^17 := by decide +kernel
  exact (Form.bound ha ah hu t).trans (Nat.mul_le_mul_right _ (Nat.mul_le_mul_right _ k))

theorem lower (ha : 1 ≤ a) (hh : 1 ≤ h) (up : 1 ≤ u) (hu : u ≤ 2*h)
    (e : Point a h u) : h ≤ (10*a)^17 * (h.gcd u)^7 := by
  have gp : 0 < h.gcd u := Nat.gcd_pos_of_pos_left _ hh
  rcases lt_or_ge h a with small|big
  · exact (by omega : h ≤ 10*a).trans ((Nat.le_self_pow (by decide : 17 ≠ 0) _).trans
      (Nat.le_mul_of_pos_right _ (pow_pos gp _)))
  let t := (F.atPt a h u).natAbs
  have t0 : 0 < t := Int.natAbs_pos.mpr (ne_F (by omega) (by omega) (by omega))
  have dv : h^7 ∣ u^7*t := by
    simpa only [Int.natAbs_mul,Int.natAbs_pow,Int.natAbs_natCast] using
      (Int.natAbs_dvd_natAbs.mpr (exact_F e))
  apply Nat.le_of_mul_le_mul_right _ (pow_pos hh 6)
  rw [show h*h^6=h^7 by ring]
  have k := Nat.le_of_dvd (mul_pos (pow_pos gp 7) t0) (reduce_common hh dv)
  exact k.trans ((Nat.mul_le_mul_left _ (height_F ha big hu)).trans_eq (by ring))

end A366724.Moving
#print axioms A366724.Moving.lower
