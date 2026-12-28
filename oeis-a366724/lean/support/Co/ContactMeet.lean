import ContactFactors
namespace A366724.Contact
open A366724.Moving
variable {a m d i j k : ℕ}

def overlap (a : ℕ) := 2*(B a).natAbs*(C a).natAbs

theorem overlap_bound (ha : 1 ≤ a) :
    0 < overlap a ∧ overlap a ≤ 1968*a^5 := by
  have z : 0 < (B a).natAbs ∧ (B a).natAbs ≤ 12*a^2 := by
    have t : (1:ℤ) ≤ a := by omega
    have j := mul_nonneg (sub_nonneg.mpr t) (Int.natCast_nonneg a)
    have u : |B a| ≤ 12*(a:ℤ)^2 := by
      unfold B
      rw [abs_le]
      constructor <;> linarith only [j,t]
    have v : B a ≠ 0 := by
      unfold B
      omega
    refine ⟨Int.natAbs_pos.mpr v,?_⟩
    apply Int.ofNat_le.mp
    rw [Int.natCast_natAbs]
    exact_mod_cast u
  obtain ⟨p,t⟩ := slope_size ha
  have r := Int.natAbs_pos.mpr p.ne'
  unfold overlap
  refine ⟨by have := z.1;positivity,?_⟩
  have q := Nat.mul_le_mul (Nat.mul_le_mul_left 2 z.2) t
  linarith only [q]

namespace Hit
variable (h : Hit a m d)
include h

theorem uf (k : ℕ) : (U m d).Coprime (factor m d k) :=
  (Nat.coprime_add_mul_right_right _ _ _).mpr h.primitive.symm

theorem ut : (U m d).Coprime (T m d) := h.primitive.symm.of_dvd_right h.tv

theorem gu : (common m d).gcd (U m d) ∣ (C a).natAbs := by
  have t : (common m d).gcd (U m d) ∣ common m d := Nat.gcd_dvd_left _ _
  exact ((h.primitive.symm).of_dvd_left (Nat.gcd_dvd_right _ _)).dvd_of_dvd_mul_left
    (t.trans h.tangent_part)

theorem gt : (common m d).gcd (T m d) ∣ 2*(B a).natAbs := by
  let n := (common m d).gcd (T m d)
  have r : n ∣ common m d := Nat.gcd_dvd_left _ _
  have u : (n:ℤ) ∣ d := Int.ofNat_dvd.mpr (r.trans (Nat.gcd_dvd_left d m))
  have v : (n:ℤ) ∣ m := Int.ofNat_dvd.mpr (r.trans (Nat.gcd_dvd_right d m))
  have y : n ∣ (2*bend a m d).natAbs :=
    (Nat.gcd_dvd_right _ _).trans h.split.1
  have f : (n:ℤ) ∣ 2*bend a m d := Int.dvd_natAbs.mp (Int.ofNat_dvd.mpr y)
  have e : (n:ℤ) ∣ 2*B a := by
    rw [show 2*B a=2*bend a m d -
      ((m:ℤ)*(14*m+6*A a+24*d)+(d:ℤ)*(6*A a+12*d)) by unfold bend;ring]
    exact dvd_sub f (dvd_add (dvd_mul_of_dvd_left v _) (dvd_mul_of_dvd_left u _))
  simpa only [Int.natAbs_mul,Int.natAbs_natCast,show (2:ℤ).natAbs=2 from rfl] using
    Int.natAbs_dvd_natAbs.mpr e

theorem gf (k : ℕ) :
    (common m d).gcd (factor m d k) ∣ k*(C a).natAbs := by
  let g := (common m d).gcd (factor m d k)
  have u : g ∣ factor m d k := Nat.gcd_dvd_right _ _
  have v : g ∣ V m d*(C a).natAbs := (Nat.gcd_dvd_left _ _).trans h.tangent_part
  have e : g ∣ (V m d+k*U m d)*(C a).natAbs := dvd_mul_of_dvd_left u _
  rw [add_mul,← Nat.dvd_add_iff_right v,mul_right_comm k] at e
  exact (h.uf k).symm.of_dvd_left u |>.dvd_of_dvd_mul_right e

theorem tf (k : ℕ) : (T m d).gcd (factor m d k) ∣ k := by
  have f : (T m d).gcd (factor m d k) ∣ V m d := (Nat.gcd_dvd_left _ _).trans h.tv
  have g : (T m d).gcd (factor m d k) ∣ V m d + k*U m d := Nat.gcd_dvd_right _ _
  exact (h.ut.symm.of_dvd_left (Nat.gcd_dvd_left _ _)).dvd_of_dvd_mul_right
    ((Nat.dvd_add_iff_right f).mpr g)

theorem ff (lt : i < j) :
    (factor m d i).gcd (factor m d j) ∣ j-i := by
  let g := (factor m d i).gcd (factor m d j)
  have f : g ∣ factor m d i := Nat.gcd_dvd_left _ _
  have q : g ∣ factor m d j := Nat.gcd_dvd_right _ _
  rw [show factor m d j=factor m d i+(j-i)*U m d by
    unfold factor;rw [add_assoc,← add_mul,Nat.add_sub_of_le lt.le]] at q
  exact ((h.uf i).symm.of_dvd_left f).dvd_of_dvd_mul_right ((Nat.dvd_add_iff_right f).mpr q)

end Hit
end A366724.Contact
#print axioms A366724.Contact.Hit.gt
#print axioms A366724.Contact.Hit.gf
#print axioms A366724.Contact.Hit.tf
#print axioms A366724.Contact.Hit.ff
