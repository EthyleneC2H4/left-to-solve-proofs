import ScaleTall
import FoldTwo
namespace A366724.Bay.Fold
variable {x m : ℤ}
def radius : ℤ := S
def ref : ℤ := F
theorem spos : 0 < radius := by unfold radius;exact_mod_cast scale_pos
theorem small_radius (h : plane x m=0) (s : 6 ≤ m) : radius ≤ m := by
  have k := Scope.tall h s
  exact (le_trans (by decide +kernel : radius ≤ (10:ℤ)^5000)
    (pow_le_pow_right₀ (by decide) (by decide : 5000 ≤ 2009769))).trans k.le

theorem low (h : plane x m=0) (s : 6 ≤ m) : (ref-2)*m < radius*x := by
  obtain ⟨u,v⟩ := MW.between h s
  have t : 8*radius ≤ ref-2 := by decide +kernel
  have k : Ridge.leading (ref-2) radius < 0 := by decide +kernel
  have mp : 0 < m := by omega
  have g := Ridge.strong (mul_pos spos mp)
    (show 8*(radius*m) ≤ radius*x by linarith only [mul_le_mul_of_nonneg_left u.le spos.le])
    (show 8*(radius*m) ≤ (ref-2)*m by rw [← mul_assoc];exact mul_le_mul_of_nonneg_right t mp.le)
  apply sub_pos.mp
  apply pos_of_mul_pos_left _ ((show 0 ≤ 145*(radius*m)^2 from mul_nonneg (by decide) (sq_nonneg _)).trans g)
  rw [show (radius*x-(ref-2)*m)*Ridge.der (radius*x) ((ref-2)*m) (radius*m)=
        radius^3*(29*x-192)-Ridge.leading (ref-2) radius*m^3 by
      unfold plane at h;unfold Ridge.der Ridge.leading;linear_combination radius^3*h]
  exact sub_pos.mpr ((mul_neg_of_neg_of_pos k (by positivity : 0 < m^3)).trans
    (mul_pos (pow_pos spos _) (by omega)))

theorem high (h : plane x m=0) (s : 6 ≤ m) :
    radius*x < (ref+2)*m := by
  obtain ⟨u,v⟩ := MW.between h s
  have t : 8*radius ≤ ref+2 := by decide +kernel
  have k : 150*radius^2 ≤ Ridge.leading (ref+2) radius := by decide +kernel
  have mp : 0 < m := by omega
  have g := Ridge.strong (mul_pos spos mp)
    (show 8*(radius*m) ≤ radius*x by linarith only [mul_le_mul_of_nonneg_left u.le spos.le])
    (show 8*(radius*m) ≤ (ref+2)*m by rw [← mul_assoc];exact mul_le_mul_of_nonneg_right t mp.le)
  apply sub_pos.mp
  apply pos_of_mul_pos_left _ ((show 0 ≤ 145*(radius*m)^2 from mul_nonneg (by decide) (sq_nonneg _)).trans g)
  rw [show ((ref+2)*m-radius*x)*Ridge.der (radius*x) ((ref+2)*m) (radius*m)=
        Ridge.leading (ref+2) radius*m^3-radius^3*(29*x-192) by
      unfold plane at h;unfold Ridge.der Ridge.leading;linear_combination -radius^3*h]
  have p : 2*radius ≤ m^2 := by
    nlinarith only [small_radius h s,mul_le_mul_of_nonneg_left s mp.le]
  have c := spos
  linarith only [mul_le_mul_of_nonneg_left p (mul_nonneg (sq_nonneg radius) mp.le),
    mul_le_mul_of_nonneg_right k (by positivity : 0 ≤ m^3),
    mul_lt_mul_of_pos_left v (pow_pos c 3),pow_pos c 3,mul_pos (pow_pos c 3) mp]


theorem constants :
    (lowerN:ℤ)=1000*(5*(ref-2)+126*radius-318) ∧
    (upperN:ℤ)=1000*(5*(ref+2)+126*radius) ∧
    (lowerD:ℤ)=51144*(ref-2)-207432*radius-412680 ∧
    (upperD:ℤ)=51144*(ref+2)-207432*radius ∧
    0 < lowerD := by decide +kernel

theorem encase (h : plane x m=0) (s : 6 ≤ m) :
    (lowerN:ℤ)*m ≤ 1000*radius*den x m ∧ 1000*radius*den x m ≤ (upperN:ℤ)*m ∧
    (lowerD:ℤ)*m ≤ radius*(num x m-2*den x m) ∧
    radius*(num x m-2*den x m) ≤ (upperD:ℤ)*m := by
  obtain ⟨f,g,a,b,_⟩ := constants
  rw [f,g,a,b]
  unfold num den
  have l := low h s
  have r := high h s
  have y := small_radius h s
  refine ⟨?_,?_,?_,?_⟩ <;> linarith only [l,r,y,spos]

end A366724.Bay.Fold
#print axioms A366724.Bay.Fold.encase

