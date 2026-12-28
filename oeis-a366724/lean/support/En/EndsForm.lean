import EndsForce
namespace A366724.LastFour
open Quartic Depot
variable {r d b m n : ℕ}

theorem read (r d y : ℕ) :
    (plus r d y:ℤ) - minus r d y = R r d y := by
  unfold plus minus xcoord R G V W X Z
  push_cast
  ring

theorem expand (h : r+d ≤ b) :
    R r d (2*b+1) = 8*(P (b-(r+d))+P (b+r)-2*P b) := by
  unfold R G V W X Z P
  push_cast [Nat.cast_sub h]
  ring

theorem pre (r d b : ℕ) :
    left r d b=true ↔ 32768*(2*(b:ℤ)+1) < R r d (2*b+1) := by
  have f := read r d (2*b+1)
  push_cast at f
  rw [left,decide_eq_true_eq,← Int.ofNat_lt,← f]
  push_cast
  omega

theorem post (r d b : ℕ) :
    right r d b=true ↔ R r d (2*b+1) < -(32768*(2*(b:ℤ)+1)) := by
  have f := read r d (2*b+1)
  push_cast at f
  rw [right,decide_eq_true_eq,← Int.ofNat_lt,← f]
  push_cast
  omega

theorem ordered (hd : 1 ≤ d) (dr : d ≤ r) (lm : lower r ≤ m) (mn : m ≤ n) :
    (left r d n=true → left r d m=true) ∧
    (right r d m=true → right r d n=true) := by
  rw [pre,pre,post,post]
  unfold lower at lm
  exact tilt (by omega) (by omega) (by omega) (by omega) (by omega) (by omega) (by omega)

theorem relation (h : r+d < b) :
    R r d (2*b+1) =
      8*((floor24 (b-(r+d)):ℤ)+floor24 (b+r)-2*floor24 b) := by
  rw [cast_floor (by omega),cast_floor (by omega),cast_floor (by omega),expand h.le]

end A366724.LastFour
#print axioms A366724.LastFour.ordered
#print axioms A366724.LastFour.relation
