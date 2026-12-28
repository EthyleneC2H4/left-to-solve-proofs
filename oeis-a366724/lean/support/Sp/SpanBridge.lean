import SpanLookup
import EndsLens
import EndsPath

namespace A366724.Beam
open Depot LastFour

structure Frame (r d b t : ℕ) : Prop where
  rp : 1 ≤ r
  dp : 1 ≤ d
  prior : 2049 ≤ t
  step : t < b-(r+d)
  lb : 45000 ≤ b
  lo : 9*r ≤ b
  hi : b+r ≤ 1000000
  before : floor24 (b-(r+d))+floor24 (b+r) ≤ 2*floor24 b+10080*(b+r)
  after : 2*floor24 b ≤ floor24 (b-(r+d))+floor24 (b+r)+10080*(b+r)
  narrow : floor24 t+2*floor24 (b+r) ≤ 3*floor24 b+15120*(b+r)
  final : 3*floor24 b ≤ floor24 t+2*floor24 (b+r)+15120*(b+r)

variable {r d b t : ℕ}

theorem rational (r d y : ℤ) (v : 1 ≤ d) :
    ((d:ℝ)^4*norm ((2*r+d:ℝ)/d) (y/d)+116*d^2*(y/d)-offset ((2*r+d:ℝ)/d) d:ℝ)=
    (LastFour.R r d y:ℝ) := by
  have dp : 0 < (d:ℝ) := by exact_mod_cast (show 0 < d by omega)
  unfold LastFour.R G V W X Z offset norm
  push_cast
  field_simp
  ring

namespace Frame
variable (f : Frame r d b t)
include f

theorem small : |R r d (center b)| ≤ 45000*center b := by
  have a := f.before
  have c := f.after
  have s := f.step
  have u := f.lo
  rw [center,relation (by omega),abs_le]
  omega

theorem lens : Lens r d b := by
  have g := abs_le.mp f.small
  have y : 90000 < center b := by have := f.lb;unfold center;omega
  have v : 90000*center b < center b^2 := by nlinarith only [y]
  refine ⟨f.rp,f.dp,by have := f.step;omega,?_,?_⟩ <;> omega

theorem zone : Zone ((2*(r:ℝ)+d)/d) ((2*(b:ℝ)+1)/d) d := by
  have k := f.dp
  have v : 0 < (d:ℝ) := by exact_mod_cast (show 0 < d from k)
  have p := f.lens.small f.lo
  have l : (d:ℝ) ≤ r := by exact_mod_cast p.le
  have u : 18*(r:ℝ) ≤ 2*b+1 := by exact_mod_cast (show 18*r ≤ 2*b+1 by have := f.lo;omega)
  have a : 90000 ≤ 2*(b:ℝ)+1 := by exact_mod_cast (show 90000 ≤ 2*b+1 by have := f.lb;omega)
  have w : 2*(b:ℝ)+1 ≤ 2000001 := by exact_mod_cast (show 2*b+1 ≤ 2000001 by have := f.hi;omega)
  have e := rational r d (center b) (by exact_mod_cast k)
  unfold center at e
  push_cast at e
  refine ⟨?_,by exact_mod_cast k,?_,?_,?_,?_⟩
  · rw [le_div_iff₀ v];linarith only [l]
  · rwa [mul_div_cancel₀ _ v.ne']
  · rwa [mul_div_cancel₀ _ v.ne']
  · field_simp;linarith only [u]
  rw [e,mul_div_cancel₀ _ v.ne']
  have g := (Int.cast_le (R:=ℝ)).mpr f.small
  unfold center at g;push_cast at g
  exact g

theorem gap_bound : 7*d ≤ 4*r := by
  have dp : 0 < (d:ℝ) := by exact_mod_cast (show 0 < d from f.dp)
  have a := (le_div_iff₀ dp).mp f.zone.window.1
  have h : 7*(d:ℝ) ≤ 4*r := by linarith only [a]
  exact_mod_cast h

theorem must (h : all d=true) : verify r d b=true := by
  have dp : (d:ℝ) ≠ 0 := by exact_mod_cast (Nat.ne_of_gt f.dp)
  have k := f.hi
  have a := f.lo
  exact will_check h f.zone (div_mul_cancel₀ _ dp) (mul_div_cancel₀ _ dp) (by omega)

end Frame
end A366724.Beam
#print axioms A366724.Beam.Frame.must

