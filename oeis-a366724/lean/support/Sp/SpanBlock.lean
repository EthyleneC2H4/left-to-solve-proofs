import SpanRun

namespace A366724.Beam

def Ready (lo width : ℕ) := ∀ d, lo ≤ d → d < lo+width → all d=true

variable {i l n j r : ℕ}

theorem verify_part (v : part i n=true) : Ready i n := by
  intro d a b
  induction n with
  | zero => omega
  | succ n ih =>
    rw [part,Bool.and_eq_true] at v
    by_cases k : d=i+n
    · rw [k];exact v.1
    exact ih v.2 (by omega)

theorem concat (a : Ready i l) (b : Ready j r) (v : j=i+l) :
    Ready i (l+r) := by
  intro d x y
  rcases lt_or_ge d j with q|q
  · exact a d x (by omega)
  exact b d q (by omega)

end A366724.Beam
#print axioms A366724.Beam.concat
