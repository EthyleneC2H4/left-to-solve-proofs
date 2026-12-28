import NineShapes

namespace A366724.Nine
open Seven
variable {i s k d t : ℤ}

def lead (i s : ℤ) := 4*i^3*s+18*i^2*s-12*s^3-12*s^2
def mid (i s : ℤ) := 16*s^3-i^4-6*i^3-12*i*s^2
def base (i s : ℤ) := i^4*s+6*i^3*s-i^2*s-12*i*s^3-12*i*s^2+8*s^4-8*s^2
def toll (i s : ℤ) := 10*|3*lead i s+2*mid i s|+|mid i s|+270*s^2+300

set_option maxHeartbeats 2000000 in
theorem base_small (hi : |i| ≤ 4) (hs : |s| ≤ 30) : |base i s| ≤ 10000000 := by
  have t : ∀ i : Fin 9, ∀ s : Fin 61,
      |base ((i.val:ℤ)-4) ((s.val:ℤ)-30)| ≤ 10000000 := by decide +kernel
  have i0 := abs_le.mp hi
  have s0 := abs_le.mp hs
  have v := t ⟨(i+4).toNat,by omega⟩ ⟨(s+30).toNat,by omega⟩
  simpa only [show ((i+4).toNat:ℤ)-4=i by omega,
    show ((s+30).toNat:ℤ)-30=s by omega] using v

theorem tail (kp : 1000000 ≤ k) (dc : Period k d) (hi : |i| ≤ 4) (hs : |s| ≤ 30)
    (tok : Token (k+i) (d+s) t) :
    30*|tailX k d i s t| ≤ toll i s*k := by
  obtain ⟨t0,t1⟩ := height kp hi hs dc tok
  obtain ⟨dl,du⟩ := dc
  have a : |30*d-20*k| ≤ k := by rw [abs_le];omega
  have c : |30*base i s| ≤ 300*k := by
    rw [abs_mul]
    have z := base_small hi hs
    norm_num
    omega
  have h : 30*tailX k d i s t = 10*k*(3*lead i s+2*mid i s)+
      (30*d-20*k)*mid i s+720*t*s^2+30*base i s := by
    unfold tailX lead mid base
    ring
  have pk : 0 < k := by omega
  have pt : 0 < t := by omega
  have z := Seven.I.plus (Seven.I.plus (Seven.I.plus
    (Seven.I.times (show |10*k| ≤ 10*k by rw [abs_of_pos (by positivity)])
      (le_refl |3*lead i s+2*mid i s|))
    (Seven.I.times a (le_refl |mid i s|)))
    (show |720*t*s^2| ≤ 270*k*s^2 by
      rw [abs_of_nonneg (by positivity)];exact mul_le_mul_of_nonneg_right (by omega) (sq_nonneg s))) c
  rw [← h,abs_mul,abs_of_pos (by decide : (0:ℤ)<30)] at z
  exact z.trans_eq (by unfold toll;ring)

end A366724.Nine
#print axioms A366724.Nine.tail
