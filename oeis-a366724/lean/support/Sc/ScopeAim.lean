import ScopeSplit
import RidgeData

namespace A366724.Bay.Scope
open Box MW

def ref : ℤ := Ridge.A*scale/Ridge.D
def dir : Box := ⟨ref,2⟩
def inv : Box := ⟨0,1⟩

variable {x m : ℤ}

theorem low (h : plane x m=0) (s : 6 ≤ m) : (ref-2)*m < scale*x := by
  obtain ⟨u,v⟩ := MW.between h s
  have t : 8*scale ≤ ref-2 := by decide +kernel
  have k : Ridge.leading (ref-2) scale < 0 := by decide +kernel
  have mp : 0 < m := by omega
  have g := Ridge.strong (mul_pos spos mp)
    (show 8*(scale*m) ≤ scale*x by linarith only [mul_le_mul_of_nonneg_left u.le spos.le])
    (show 8*(scale*m) ≤ (ref-2)*m by rw [← mul_assoc];exact mul_le_mul_of_nonneg_right t mp.le)
  apply sub_pos.mp
  apply pos_of_mul_pos_left _ ((show 0 ≤ 145*(scale*m)^2 by positivity).trans g)
  rw [show (scale*x-(ref-2)*m)*Ridge.der (scale*x) ((ref-2)*m) (scale*m)=
        scale^3*(29*x-192)-Ridge.leading (ref-2) scale*m^3 by
      unfold plane at h;unfold Ridge.der Ridge.leading;linear_combination scale^3*h]
  exact sub_pos.mpr ((mul_neg_of_neg_of_pos k (by positivity : 0 < m^3)).trans
    (mul_pos (pow_pos spos _) (by omega)))

theorem high (h : plane x m=0) (s : 6 ≤ m) (b : 10^120 ≤ m) :
    scale*x < (ref+2)*m := by
  obtain ⟨u,v⟩ := MW.between h s
  have t : 8*scale ≤ ref+2 := by decide +kernel
  have k : 150*scale^2 ≤ Ridge.leading (ref+2) scale := by decide +kernel
  have mp : 0 < m := by omega
  have g := Ridge.strong (mul_pos spos mp)
    (show 8*(scale*m) ≤ scale*x by linarith only [mul_le_mul_of_nonneg_left u.le spos.le])
    (show 8*(scale*m) ≤ (ref+2)*m by rw [← mul_assoc];exact mul_le_mul_of_nonneg_right t mp.le)
  apply sub_pos.mp
  apply pos_of_mul_pos_left _ ((show 0 ≤ 145*(scale*m)^2 by positivity).trans g)
  rw [show ((ref+2)*m-scale*x)*Ridge.der (scale*x) ((ref+2)*m) (scale*m)=
        Ridge.leading (ref+2) scale*m^3-scale^3*(29*x-192) by
      unfold plane at h;unfold Ridge.der Ridge.leading;linear_combination -scale^3*h]
  have p : 2*scale ≤ m^2 := by
    exact le_trans (by decide : 2*scale ≤ ((10:ℤ)^120)^2) (pow_le_pow_left₀ (by decide) b _)
  have c := spos
  linarith only [mul_le_mul_of_nonneg_left p (by positivity : 0 ≤ scale^2*m),
    mul_le_mul_of_nonneg_right k (by positivity : 0 ≤ m^3),
    mul_lt_mul_of_pos_left v (pow_pos c 3),pow_pos c 3,show 0 < scale^3*m by positivity]

theorem targets (h : plane x m=0) (s : 6 ≤ m) :
    dir.Has ((x:ℚ)/m) ∧ inv.Has (1/(m:ℚ)) := by
  have b := Ridge.first h s
  have p : 0 < (m:ℚ) := by exact_mod_cast (show 0 < m by omega)
  have c : scale ≤ m := le_trans (by decide : scale ≤ (10:ℤ)^120) b
  simp only [dir,inv,Has,Int.cast_ofNat,Int.cast_one,Int.cast_zero,sub_zero]
  constructor
  · rw [abs_le,← mul_div_assoc]
    constructor
    · rw [le_sub_iff_add_le,le_div_iff₀ p,add_comm,← sub_eq_add_neg]
      have k := (Int.cast_le (R:=ℚ)).mpr (low h s).le
      push_cast at k
      exact k
    rw [sub_le_iff_le_add,div_le_iff₀ p,add_comm]
    have k := (Int.cast_le (R:=ℚ)).mpr (high h s b).le
    push_cast at k
    exact k
  rw [abs_of_pos (mul_pos scale_pos (by positivity)),← mul_div_assoc,div_le_iff₀ p,mul_one,one_mul]
  exact_mod_cast c

end A366724.Bay.Scope
#print axioms A366724.Bay.Scope.targets
