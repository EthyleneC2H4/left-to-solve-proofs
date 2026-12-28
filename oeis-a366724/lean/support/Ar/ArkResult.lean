import ArkDone
import ArkTranslate

/-! The three-to-one ray has no point. -/
namespace A366724.Ark

theorem ray (x y : ℚ) : x^3-23*x*y^2-72*y^3-29*x+192 ≠ 0 :=
  affine check_all x y

theorem jumps (a m : ℕ) (hm : 0 < m) :
    Moving.P a+Moving.P (a+3*m+m) ≠ 2*Moving.P (a+3*m) :=
  no_jump check_all a m hm

theorem all_indices {a b c : ℕ} (ab : a < b) (bc : b < c)
    (e : Moving.P a+Moving.P c=2*Moving.P b) : b-a ≠ 3*(c-b) := by
  intro v
  let m := c-b
  refine jumps a m (by unfold m;omega) ?_
  rw [show a+3*m=b by unfold m;omega,show b+m=c by unfold m;omega]
  exact e

end A366724.Ark
#check @A366724.Ark.ray
#check @A366724.Ark.all_indices
#print axioms A366724.Ark.ray
#print axioms A366724.Ark.jumps
#print axioms A366724.Ark.all_indices
