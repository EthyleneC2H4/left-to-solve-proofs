import SpanBridge

namespace A366724.Beam
open Depot
variable {r d b t : ℕ}

theorem order {x y : ℕ} (h : 1 ≤ x) (s : x ≤ y) : date x ≤ date y := floor_order h s

namespace Frame
variable (w : Frame r d b t)
include w

theorem fourth : skip r b ≠ true := by
  have p := w.prior
  have v := w.final
  have u := w.narrow
  change 3*date b ≤ date t+2*date (b+r)+15120*(b+r) at v
  change date t+2*date (b+r) ≤ 3*date b+15120*(b+r) at u
  intro h
  simp only [skip] at h
  split at h
  · have t1 := order (by decide : 1 ≤ 2049) p
    omega
  rw [decide_eq_true_eq] at h
  have miss (j : ℕ) (s : 1 < j ∧
      date (j-1)+2*date (b+r)+15120*(b+r) < 3*date b ∧
      3*date b+15120*(b+r) < date j+2*date (b+r)) : False := by
    rcases lt_or_ge t j with a|a
    · have := order (by omega : 1 ≤ t) (by omega : t ≤ j-1)
      omega
    have := order (by omega : 1 ≤ j) a
    omega
  exact miss _ h

theorem impossible (h : all d=true) : False := by
  have k := w.must h
  rw [verify,Bool.or_eq_true] at k
  have a := k.resolve_right w.fourth
  simp only [cost,decide_eq_true_eq] at a
  have p := w.step
  have q := w.lb
  have v := w.lo
  have s := w.hi
  have y := w.before
  have z := w.after
  unfold date at a
  unfold floor24 at y z
  omega

end Frame
end A366724.Beam
#print axioms A366724.Beam.Frame.impossible

