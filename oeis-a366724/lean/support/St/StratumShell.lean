import StratumForm

/-! The leading term under weighted scaling and its effect on ordinary scaling. -/
namespace A366724.Horizon
open Polynomial
noncomputable section

/-- Weight bound m+3 for a+bC, with prescribed leading symbol. -/
structure Shell (m : ℕ) (p : Pair V) (u : Pair U) : Prop where
  left : Layer (liftAt 2 p.a) (m+3) u.a
  right : Layer (liftAt 2 p.b) m u.b

namespace Shell
variable {m n : ℕ} {p q : Pair V} {u v : Pair U}

theorem norm (h : Shell m p u) :
    Layer (liftAt 2 (p.norm L K)) (2*(m+3)) (u.norm lin con) := by
  rw [Pair.lift_norm]
  unfold Pair.norm Pair.lift
  exact ((h.left.sq.reindex (by omega)).add
    (((large_L.mul h.left).mul h.right).reindex (by omega))).add
      ((large_K.mul h.right.sq).reindex (by omega))

theorem cross (h : Shell m p u) (t : Shell n q v) :
    Layer (liftAt 2 (p.cross q)) (m+n+3) (u.cross v) := by
  simp only [Pair.cross,map_sub,map_mul]
  exact ((h.left.mul t.right).reindex (by omega)).sub
    ((t.left.mul h.right).reindex (by omega))

theorem scale {s : V} {x : U} (h : Shell m p u) (t : Layer (liftAt 2 s) n x) :
    Shell (m+n) (p.scale s) (u.scale x) := by
  constructor <;> simp only [Pair.scale,map_mul]
  · exact (t.mul h.left).reindex (by omega)
  exact (t.mul h.right).reindex (by omega)

theorem minus (h : Shell m p u) (t : Shell m q v) :
    Shell m (p.sub q) (u.sub v) := by
  constructor <;> simp only [Pair.sub,map_sub]
  · exact h.left.sub t.left
  exact h.right.sub t.right

theorem lower (h : Shell m p u) (t : Shell n q v) (l : n < m) :
    Shell m (p.add q) u := by
  constructor <;> simp only [Pair.add,map_add]
  · exact (h.left.add (t.left.raise (by omega))).rep (add_zero _)
  exact (h.right.add (t.right.raise l)).rep (add_zero _)

theorem shift (h : Shell m p u) {s : V} (l : (liftAt 2 s).natDegree < m+3) :
    Shell m (p.shift s) u := by
  refine ⟨?_,h.right⟩
  rw [Pair.shift,map_add]
  exact (h.left.add (Layer.of_lt l)).rep (add_zero _)

theorem branchA (h : Shell m p u) (z : u.a.coeff 0=0) :
    (liftAt 1 p.a).natDegree ≤ m+2 :=
  ((layer_to_one h.left).rep (by rw [z,map_zero])).down

theorem branchB (h : Shell m p u) :
    Layer (liftAt 1 p.b) m (C (u.b.coeff 0)) := layer_to_one h.right

end Shell

def baseMap (p : Pair V) := p.lift (liftAt 1)
def Row (c : Chords) (m : ℕ) (p : Pair V) (f : U) :=
  Gauge (liftAt 1 L) (liftAt 1 K) (1568:U) m 1 (baseMap p) (C (c.startB (m+2))) f

/-- The three simultaneous conditions for a simple Laurent pole. -/
structure Simple (c : Chords) (m : ℕ) (p : Pair V) : Prop where
  skin : Shell m p (c.top (m+2))
  van : p.a.coeff 0=0
  row : Row c m p (X^(m+2))

variable {c : Chords} {m : ℕ} {p : Pair V} {f : U}
theorem Row.norm (h : Row c m p f) :
    Layer (liftAt 1 (p.norm L K)) (m+4) (1568*C (c.startB (m+2))*f) := by
  rw [Pair.lift_norm]
  exact h.val

theorem smallRow (s : Shell m p (c.top (m+2)))
    (t : Layer (liftAt 1 (p.norm L K)) (m+4) (1568*C (c.startB (m+2))*f)) : Row c m p f := by
  rw [Pair.lift_norm] at t
  exact ⟨small_L,by norm_num, C_ne_zero.mpr (c.start_ne (by omega)),
    s.branchA (c.a_zero (by omega)),s.branchB,t⟩

end
end A366724.Horizon
#print axioms A366724.Horizon.Shell.norm
#print axioms A366724.Horizon.smallRow
