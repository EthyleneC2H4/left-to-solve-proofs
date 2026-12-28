import MirrorGaps
namespace A366724.Mirror
open A366724.Fiber
variable {b c m t d : ℕ}

theorem avoid_three (h : cross m t) : (m^2).gcd (t^2) |>.Coprime (3^2) := by
  have r : Nat.Prime 3 := by decide
  have q : ¬3 ∣ (m^2).gcd (t^2) := by
    intro e
    exact no_three h ⟨r.dvd_of_dvd_pow (e.trans (Nat.gcd_dvd_left _ _)),
      r.dvd_of_dvd_pow (e.trans (Nat.gcd_dvd_right _ _))⟩
  exact (r.coprime_iff_not_dvd.mpr q).symm.pow_right 2

theorem overlap (a : Cone b c) (z : cross (near b c) (far b c)) :
    (near b c^2).gcd (far b c^2) ∣ 749^2 := by
  let d := (near b c^2).gcd (far b c^2)
  have l : d ∣ near b c ^ 2 := Nat.gcd_dvd_left _ _
  have r : d ∣ far b c ^ 2 := Nat.gcd_dvd_right _ _
  have v : (d:ℤ) ∣ 16*Fiber.residual b c :=
    Int.dvd_natAbs.mp (Int.ofNat_dvd.mpr (l.trans ((gap_dvd a).mp z).1))
  obtain ⟨u,t,eq⟩ := tail_id a
  have p := paired_squares u t l r
  apply (avoid_three z).dvd_of_dvd_mul_left
  rw [show (3:ℕ)^2*749^2=2247^2 by decide]
  apply Int.ofNat_dvd.mp
  rw [Nat.cast_pow,Nat.cast_ofNat,eq,add_sq]
  exact dvd_add (dvd_add (v.pow (by decide : 2 ≠ 0))
    (dvd_mul_of_dvd_left (dvd_mul_of_dvd_right v _) _)) p

theorem exact_cross (a : Cone b c) :
    cross (near b c) (far b c) ↔ hits b c := by
  rw [divides a]
  constructor
  · intro z
    obtain ⟨q,r⟩ := (gap_dvd a).mp z
    have s : near b c^2 * far b c^2 ∣ 749^2 * (16*Fiber.residual b c).natAbs := by
      rw [← Nat.gcd_mul_lcm]
      exact mul_dvd_mul (overlap a z) (Nat.lcm_dvd q r)
    rw [Int.natAbs_mul,show (16:ℤ).natAbs=16 from rfl,← mul_assoc] at s
    have zero : Fiber.residual b c = 0 := by
      by_contra nz
      have u := Nat.le_of_dvd
        (Nat.mul_pos (by decide : 0<749^2*16) (Int.natAbs_pos.mpr nz)) s
      have l := Nat.mul_le_mul_left 9 u
      rw [← mul_assoc 9 (749^2*16)] at l
      exact (coarse a).not_ge ((scale a).trans (l.trans
        (Nat.mul_le_mul_right _ (by decide : 9*(749^2*16) ≤ 10^8))))
    rw [zero]
    exact ⟨dvd_zero _,dvd_zero _⟩
  intro e
  rw [gap_dvd a,Int.natAbs_mul]
  exact ⟨dvd_mul_of_dvd_right e.1 _,dvd_mul_of_dvd_right e.2 _⟩

end A366724.Mirror
#print axioms A366724.Mirror.overlap
#print axioms A366724.Mirror.exact_cross
