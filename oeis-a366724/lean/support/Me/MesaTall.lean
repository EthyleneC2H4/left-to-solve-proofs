import MesaRun
import MesaAddress
namespace A366724.Vale.Mesa
open MW

theorem A_verified : 100*6^1280*V (times • MW.A)<1 := by
  apply small_time _ one
  change Has (exactBin 8000 8220) ((8000:ℚ)/8220)
  exact exact_bin (a:=8000) (b:=8220) (by decide)

theorem B_verified : 100*6^1280*V (times • MW.B)<1 := by
  apply small_time _ two
  change Has second ((8000:ℚ)/(24496684/2209))
  rw [show (8000:ℚ)/(24496684/2209)=(((8000*2209:ℕ):ℚ)/(24496684:ℕ)) by norm_num]
  exact exact_bin (by decide)

theorem C_verified : 100*6^1280*V (times • MW.C)<1 := by
  apply small_time _ third_ok
  change Has third ((8000:ℚ)/(95586192/10609))
  rw [show (8000:ℚ)/(95586192/10609)=(((8000*10609:ℕ):ℚ)/(95586192:ℕ)) by norm_num]
  exact exact_bin (by decide)

variable {x m : ℤ}

theorem high_limit (f : Reviewed) {d : ℕ} (h : Beam.plane x m=0) (s : 100 ≤ m)
    (w : 7*m ≤ x) (r : radius ≤ m) (e : 25+4*d ≤ digits 1273) : 10^d < m := by
  by_contra! low
  obtain ⟨P,_,v,⟨u,q⟩,y⟩ := address h s w r
  have b : P.num ≤ 10^digits 1273 := by
    apply le_trans v
    apply le_trans (mul_le_mul_of_nonneg_left
      (pow_le_pow_left₀ (show 0 ≤ m by omega) low 4) (by decide))
    rw [← pow_mul,← pow_add,Nat.mul_comm d 4]
    exact pow_le_pow_right₀ (by decide) e
  obtain ⟨i,j,k,a₁,a₂,a₃,t⟩ := raised f 1273 (pt q) P rfl b
  exact separate a₁.le a₂.le a₃.le A_verified B_verified C_verified
    (large_time (P:=pt q) y three) t

set_option maxRecDepth 180000 in
theorem sufficient : 25+4*(10^760:ℕ) ≤ digits 1273 := by decide +kernel

theorem tall (f : Reviewed) (h : Beam.plane x m=0) (s : 100 ≤ m)
    (w : 7*m ≤ x) (r : radius ≤ m) : 10^(10^760:ℕ) < m :=
  high_limit f h s w r sufficient

end A366724.Vale.Mesa
#print axioms A366724.Vale.Mesa.tall
