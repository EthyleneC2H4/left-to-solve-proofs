import ValeNear
import LensTwo
namespace A366724.Vale.Lens
variable {x m : ℤ}
def radius : ℤ := S
def ref : ℤ := F
theorem spos : 0 < radius := by unfold radius;exact_mod_cast scale_pos
theorem low (h : Beam.plane x m=0) (s : 100 ≤ m) (w : 7*m ≤ x) : (ref-2)*m < radius*x := by
  obtain ⟨u,v⟩ := Beam.between h s w
  have t : 14*radius ≤ ref-2 := by decide +kernel
  have k : Beam.leading (ref-2) radius < 0 := by decide +kernel
  have mp : 0 < m := by omega
  have g := Beam.strong (mul_pos spos mp)
    (show 14*(radius*m) ≤ radius*x by linarith only [mul_le_mul_of_nonneg_left u.le spos.le])
    (show 14*(radius*m) ≤ (ref-2)*m by rw [← mul_assoc];exact mul_le_mul_of_nonneg_right t mp.le)
  apply sub_pos.mp
  apply pos_of_mul_pos_left _ ((show 0 ≤ 477*(radius*m)^2 from mul_nonneg (by decide) (sq_nonneg _)).trans g)
  rw [show (radius*x-(ref-2)*m)*Beam.der (radius*x) ((ref-2)*m) (radius*m)=
        radius^3*(261*x-5184)-Beam.leading (ref-2) radius*m^3 by
      unfold Beam.plane at h;unfold Beam.der Beam.leading;linear_combination radius^3*h]
  exact sub_pos.mpr ((mul_neg_of_neg_of_pos k (by positivity : 0 < m^3)).trans
    (mul_pos (pow_pos spos _) (by omega)))

theorem high (h : Beam.plane x m=0) (s : 100 ≤ m) (w : 7*m ≤ x) (b : radius ≤ m) :
    radius*x < (ref+2)*m := by
  obtain ⟨u,v⟩ := Beam.between h s w
  have t : 14*radius ≤ ref+2 := by decide +kernel
  have k : 500*radius^2 ≤ Beam.leading (ref+2) radius := by decide +kernel
  have mp : 0 < m := by omega
  have g := Beam.strong (mul_pos spos mp)
    (show 14*(radius*m) ≤ radius*x by linarith only [mul_le_mul_of_nonneg_left u.le spos.le])
    (show 14*(radius*m) ≤ (ref+2)*m by rw [← mul_assoc];exact mul_le_mul_of_nonneg_right t mp.le)
  apply sub_pos.mp
  apply pos_of_mul_pos_left _ ((show 0 ≤ 477*(radius*m)^2 from mul_nonneg (by decide) (sq_nonneg _)).trans g)
  rw [show ((ref+2)*m-radius*x)*Beam.der (radius*x) ((ref+2)*m) (radius*m)=
        Beam.leading (ref+2) radius*m^3-radius^3*(261*x-5184) by
      unfold Beam.plane at h;unfold Beam.der Beam.leading;linear_combination -radius^3*h]
  have p : 8*radius ≤ m^2 := by
    linarith only [b,mp,mul_le_mul_of_nonneg_left s mp.le]
  have c := spos
  linarith only [mul_le_mul_of_nonneg_left p (mul_nonneg (sq_nonneg radius) mp.le),
    mul_le_mul_of_nonneg_right k (by positivity : 0 ≤ m^3),
    mul_lt_mul_of_pos_left v (pow_pos c 3),pow_pos c 3,mul_pos (pow_pos c 3) mp]



theorem overlap : 55*(loT:ℤ)*(ref+2)+63*radius ≤ 55*radius^2 ∧
    55*radius^2 ≤ (hiT:ℤ)*(55*(ref-2)-450) := by decide +kernel

theorem squeeze (h : Beam.plane x m=0) (s : 100 ≤ m) (w : 7*m ≤ x) (b : radius ≤ m) :
    (loT:ℤ)*(55*x-450) ≤ radius*(55*m-63) ∧ radius*(55*m-63) ≤ (hiT:ℤ)*(55*x-450) := by
  have a := low h s w
  have y := high h s w b
  have p : 0 < m := by omega
  have z := spos
  constructor
  · apply le_of_mul_le_mul_left _ z
    have q := mul_le_mul_of_nonneg_right overlap.1 p.le
    have r := mul_le_mul_of_nonneg_left y.le (Int.natCast_nonneg loT)
    have t := mul_le_mul_of_nonneg_left b z.le
    have k := mul_nonneg (Int.natCast_nonneg loT) z.le
    linarith only [q,r,t,k]
  apply le_of_mul_le_mul_left _ z
  have q := mul_le_mul_of_nonneg_right overlap.2 p.le
  have r := mul_le_mul_of_nonneg_left a.le (Int.natCast_nonneg hiT)
  have t := mul_le_mul_of_nonneg_left b (Int.natCast_nonneg hiT)
  linarith only [q,r,t,sq_nonneg radius]

end A366724.Vale.Lens
#print axioms A366724.Vale.Lens.squeeze

