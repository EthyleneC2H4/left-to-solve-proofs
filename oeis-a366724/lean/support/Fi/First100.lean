import Pooled100
import FarScan
namespace A366724.Depot
open Local
variable {v x m : ℕ} {u : ℕ → ℕ}

set_option maxHeartbeats 10000000 in
set_option maxRecDepth 20000 in
theorem checked100 : chunk 70 30 = true := by decide +kernel

theorem terminal100 (hv : 2 ≤ v) (hm : 1 ≤ m)
    (p : Cross.path v x m u) (cap : u (v+1) < 100) : False := by
  have high := (Merged.after_70 hv hm p).2
  rcases le_or_gt (u (v+1)) (16*v) with near|far
  · obtain ⟨low,cost⟩ := Pool.minimum hv hm p near
    have e : start 100=4244921 := by decide +kernel
    have last := (as_pos (p _ le_rfl)).2.2.2.trans_le (start_mono cap)
    rw [e] at last
    have le := Nat.mul_le_mul_right m (show 38 ≤ v+1 by omega)
    exact Pool.pooled p low cap (by rw [e];decide)
      (by change 38 ≤ m;omega) (by decide : 3 ≤ 23)
      (by norm_num;omega) (by norm_num;omega) Pool.certified100
  have less := Cross.all_distinct hv hm p (by omega) (show v < v+1 by omega) le_rfl
  exact cover checked100 (by omega) high cap far (endings hv p) less

theorem ones100 {t : ℕ} (low : 1026581 ≤ t) (last : t < start 100) (hm : 1 ≤ m)
    (e : ∀ i < 1+2, i*m ≤ t ∧ pos 1 (t-i*m)) : False := by
  obtain ⟨K,b,w⟩ := pair_one t m e
  have ge : 70 ≤ K := by
    by_contra! bad
    have f := w.final.hi.trans (ceil_order (by decide : 1 ≤ 1) w.final.level (show K ≤ 69 by omega))
    norm_num [ceil24,floor24,width24] at f
    omega
  have top : K < 100 := by
    by_contra! bad
    have f := (floor_order (by decide : 1 ≤ 100) bad).trans w.final.lo
    rw [show start 100=4244921 by decide +kernel] at last
    norm_num [floor24] at f
    omega
  have blt : b < K := by
    by_contra! bad
    have g := w.final.hi
    rw [ceil24,width24,if_pos rfl,if_neg (by omega : K ≠ 1)] at g
    have h := (floor_order w.final.level bad).trans w.prev.lo
    omega
  exact cover checked100 le_rfl ge top (by omega) w blt

theorem remaining : RemainingPrefix 100 := by
  intro t v m low high posv hm p
  rcases eq_or_lt_of_le posv with eq|hv
  · subst v; exact ones100 low high hm p
  obtain ⟨x,u,eq,h⟩ := extract_path hv p
  have last := (as_pos (h _ le_rfl)).2.2.1
  have cap : u (v+1) < 100 := by
    by_contra! ge
    have := start_mono ge
    omega
  exact terminal100 hv hm h cap

theorem all100 : passes 100=true := (remaining_iff (by decide : 2 ≤ 100)).mp remaining

theorem first_hundred {n : ℕ} (h : 1 < n) (le : n ≤ 100) :
    24*(OMA.S_oeis_a366724.firstIdx n : ℤ) =
    ((n:ℤ)-1)*((n:ℤ)^3+3*(n:ℤ)^2-10*n+72) := Local.certified h le all100

theorem hundred : OMA.S_oeis_a366724.firstIdx 100 = 4244922 := by
  have := first_hundred (by decide : 1 < 100) le_rfl
  norm_num at this
  omega

theorem model_through {i : ℕ} (hi : i ≤ 4244921) :
    Local.pos (OMA.S_oeis_a366724.a (i+1)) i := by
  have t := (passes_iff (by decide : 2 ≤ 100)).mp all100
  rw [show start 100=4244921 by decide +kernel] at t
  exact Local.actual t hi

end A366724.Depot
#check @A366724.Depot.first_hundred
#check @A366724.Depot.hundred
#check @A366724.Depot.model_through
#print axioms A366724.Depot.checked100
#print axioms A366724.Depot.first_hundred
#print axioms A366724.Depot.hundred
#print axioms A366724.Depot.model_through
