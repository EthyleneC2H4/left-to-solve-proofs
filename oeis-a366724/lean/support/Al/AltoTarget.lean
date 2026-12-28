import AltoRun
import AltoAim

namespace A366724.Bay.Alto
open MW
variable {x m : ℤ}

theorem A_verified : 100*6^1280*V (times • A)<1 := by
  apply small_time _ one
  change Has (exactBin 1000 11904) ((1000:ℚ)/11904)
  exact exact_bin (a:=1000) (b:=11904) (by decide)

theorem B_verified : 100*6^1280*V (times • B)<1 := by
  apply small_time _ two
  change Has second ((1000:ℚ)/(13668768/8281))
  rw [show (1000:ℚ)/(13668768/8281)=(((1000*8281:ℕ):ℚ)/(13668768:ℕ)) by norm_num]
  exact exact_bin (by decide)

theorem cast_bound {a b : ℕ} {t m : ℤ} (mp : 0 < m)
    (l : (a:ℤ)*m ≤ t) (r : t ≤ (b:ℤ)*m) :
    (a:ℚ) ≤ (t:ℚ)/m ∧ (t:ℚ)/m ≤ b := by
  have z : (0:ℚ) < m := by exact_mod_cast mp
  rw [le_div_iff₀ z,div_le_iff₀ z]
  exact ⟨by exact_mod_cast l,by exact_mod_cast r⟩

theorem initial (h : plane x m=0) (s : 6 ≤ m) : Has aim (1000/ratio x m) := by
  obtain ⟨l,u,v,w⟩ := encase h s
  have p : 0 < m := by omega
  obtain ⟨a,b⟩ := cast_bound p l u
  obtain ⟨c,d⟩ := cast_bound p v w
  have r := mul_le_mul_of_nonneg_right a pos.le
  have t := mul_le_mul_of_nonneg_right b pos.le
  rw [← Nat.cast_mul] at r t
  refine bracket constants.2.2.2.2 ?_ r t c d
  have f : (0:ℚ) < den x m := by exact_mod_cast (project h s).1
  have q : 0 < (num x m:ℚ)-2*(den x m:ℚ) := by exact_mod_cast (project h s).2.1
  have y : (0:ℚ) < m := by exact_mod_cast p
  unfold ratio
  rw [div_sub' f.ne',mul_comm (den x m:ℚ) 2]
  unfold radius
  push_cast
  generalize (S:ℚ)=C
  field_simp

theorem excluded (h : plane x m=0) (s : 6 ≤ m) {i j : ℤ} (a : |i| ≤ 2^1280)
    (b : |j| ≤ 2^1280) :
    pt (image h (project h s).1.ne') ≠ i • A+j • B := by
  apply separate a b A_verified B_verified
  exact large_time (P:=pt (image h (project h s).1.ne')) (initial h s) three

end A366724.Bay.Alto
#print axioms A366724.Bay.Alto.excluded

