import BendEnd
import FenceFar
namespace A366724.Bend
variable {x m v K : ℕ} {u : ℕ → ℕ}

theorem full_cubic (hv : 3 ≤ v) (hm : 1 ≤ m) (p : Cross.path v x m u)
    (e : K=u (v+1)) (l : 2048 ≤ K) (late : 16*v < K) :
    9*(v+1)^3 < 5*(K+1) := by
  rcases le_or_gt 10 v with a|a
  · exact third_bound a hm p e l (square hv hm p e l late)
  have z := Nat.pow_le_pow_left (show v+1 ≤ 10 by omega) 3
  norm_num at z
  omega

theorem bounds (hv : 3 ≤ v) (hm : 1 ≤ m) (p : Cross.path v x m u)
    (e : K=u (v+1)) (late : 16*v < K) :
    2048 ≤ K ∧ 9*(v+1)^3 < 5*(K+1) ∧ K ≤ 2*(u 0+2)^2 := by
  subst K
  have lo := Fence.ge2048 (by omega) hm p late
  exact ⟨lo,full_cubic hv hm p rfl lo late,start_bound hv hm p rfl lo⟩

theorem bounded {B : ℕ} (hv : 3 ≤ v) (hm : 1 ≤ m) (p : Cross.path v x m u)
    (late : 16*v < u (v+1)) (h : u 0 ≤ B) :
    x+(v+1)*m < Local.start (2*(B+2)^2+1) := by
  have a := (bounds hv hm p rfl late).2.2
  have z := Nat.pow_le_pow_left (Nat.add_le_add_right h 2) 2
  exact (Local.as_pos (p _ le_rfl)).2.2.2.trans_le (Local.start_mono (by omega))

end A366724.Bend
#check @A366724.Bend.bounds
#check @A366724.Bend.bounded
#print axioms A366724.Bend.full_cubic
#print axioms A366724.Bend.bounds
#print axioms A366724.Bend.bounded
