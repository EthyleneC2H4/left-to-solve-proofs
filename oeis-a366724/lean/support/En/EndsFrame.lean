import EndsForm
import EndsRun

namespace A366724.LastFour
open Depot

structure Frame (r d b t : ℕ) : Prop where
  rp : 1 ≤ r
  dp : 1 ≤ d
  start : 2049 ≤ t
  step : t < b-(r+d)
  lo : lower r ≤ b
  hi : b ≤ upper r
  before : floor24 (b-(r+d))+floor24 (b+r) ≤ 2*floor24 b+6528*(b+r)
  after : 2*floor24 b ≤ floor24 (b-(r+d))+floor24 (b+r)+6528*(b+r)
  narrow : floor24 t+2*floor24 (b+r) ≤ 3*floor24 b+9792*(b+r)
  final : 3*floor24 b ≤ floor24 t+2*floor24 (b+r)+9792*(b+r)

variable {r d b t n i : ℕ}
namespace Frame
variable (w : Frame r d b t)
include w

theorem bottom (nd : d ≤ n) (nr : n ≤ r) : left r n b ≠ true := by
  have bound := w.lo
  unfold lower at bound
  have l := floor_order (by omega : 1 ≤ b-(r+n)) (by omega : b-(r+n) ≤ b-(r+d))
  intro h
  rw [pre,relation (by omega : r+n < b)] at h
  have q := w.before
  omega

theorem top (nd : n ≤ d) : right r n b ≠ true := by
  have bound := w.lo
  unfold lower at bound
  have a := w.step
  have l := floor_order (by omega : 1 ≤ b-(r+d)) (by omega : b-(r+d) ≤ b-(r+n))
  intro h
  rw [post,relation (by omega : r+n < b)] at h
  have q := w.after
  omega

theorem fourth : missing r b ≠ true := by
  have p := w.start
  have v := w.final
  have u := w.narrow
  intro h
  simp only [missing] at h
  split at h
  · have t1 := floor_order (by decide : 1 ≤ 2049) p
    omega
  rw [decide_eq_true_eq] at h
  have miss (j : ℕ) (s : 1 < j ∧
      floor24 (j-1)+2*floor24 (b+r)+9792*(b+r) < 3*floor24 b ∧
      3*floor24 b+9792*(b+r) < floor24 j+2*floor24 (b+r)) : False := by
    rcases lt_or_ge t j with a|a
    · have := floor_order (by omega : 1 ≤ t) (by omega : t ≤ j-1)
      omega
    have := floor_order (by omega : 1 ≤ j) a
    omega
  exact miss _ h

theorem exclude (dr : d ≤ r) : point r d b ≠ true := by
  intro h
  rw [point,Bool.or_eq_true,Bool.or_eq_true] at h
  exact h.elim (fun a ↦ a.elim (w.bottom le_rfl dr) (w.top le_rfl)) w.fourth

end Frame
end A366724.LastFour
#print axioms A366724.LastFour.Frame.bottom
#print axioms A366724.LastFour.Frame.top
#print axioms A366724.LastFour.Frame.fourth
