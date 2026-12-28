import StratumRatio

/-! Cleaning an arbitrary lower row with previously constructed terms. -/
namespace A366724.Horizon
open Polynomial
noncomputable section

abbrev Family := ℕ → Pair V

/-- Allowed corrections to the raw next row, with indices starting at G₂. -/
inductive Mix (s : Family) (m : ℕ) (initial : Pair V) : Pair V → Prop where
  | adjust (a : ℚ) : Mix s m initial (initial.shift (scalar a*X))
  | combine {p : Pair V} (v : Mix s m initial p) (j : ℕ) (h : j < m) (a : ℚ) :
      Mix s m initial (p.add ((s j).scale (scalar a)))

variable {c : Chords} {s : Family} {m n : ℕ} {p q : Pair V} {f g : U}

/-- An uncleaned row, with unspecified leading polynomial in u. -/
structure Raw (c : Chords) (m : ℕ) (p : Pair V) (f : U) : Prop where
  skin : Shell m p (c.top (m+2))
  van : p.a.coeff 0=0
  row : Row c m p f

theorem scalar_row (j : ℕ) (a : ℚ) : Layer (liftAt j (scalar a*X)) j (C a*X) := by
  rw [map_mul,lift_scalar]
  exact (layer_E _).cmul _

theorem Raw.adjust (h : Raw c m p f) (a : ℚ) :
    Raw c m (p.shift (scalar a*X)) (f+C a*X) := by
  refine ⟨h.skin.shift ((scalar_row 2 _).le.trans_lt (by omega)),?_,?_⟩
  · simp [Pair.shift,h.van]
  unfold Row baseMap
  rw [Pair.lift_shift]
  exact Gauge.shift h.row (scalar_row 1 a) (by decide)

theorem Raw.add (h : Raw c m p f) (v : Simple c n q) (l : n < m) {a : ℚ} (ne : a ≠ 0) :
    Raw c m (p.add (q.scale (scalar a))) (f+C a*X^(n+2)) := by
  have a1 := h.skin.lower (v.skin.scale (layer_scalar 2 a)) (by omega)
  refine ⟨a1,?_,?_⟩
  · simp [Pair.add,Pair.scale,h.van,v.van]
  unfold Row baseMap
  rw [Pair.lift_add,Pair.lift_scale]
  exact Gauge.sum h.row (Gauge.scale v.row (layer_scalar 1 a) (C_ne_zero.mpr ne)) l (by decide)

theorem Raw.eliminate (h : Raw c m p f) (r : ∀ j < m, Simple c j (s j))
    (l : n ≤ m) :
    ∃ q g, Mix s m p q ∧ Raw c m q g ∧ ∀ i < n+2, g.coeff i=0 := by
  induction n with
  | zero =>
    have z := (Row.lead h.skin h.van h.row).2
    refine ⟨_,_,Mix.adjust (-(f.coeff 1)), h.adjust _,?_⟩
    intro i e
    rcases (show i=0 ∨ i=1 by omega) with rfl|rfl <;> simp [z]
  | succ n ih =>
    obtain ⟨q,g,w,u,t⟩ := ih (by omega)
    by_cases e : g.coeff (n+2)=0
    · refine ⟨q,g,w,u,?_⟩
      intro i v
      rcases (show i < n+2 ∨ i=n+2 by omega) with b|rfl
      · exact t i b
      exact e
    refine ⟨_,_,w.combine n (by omega) (-(g.coeff (n+2))),
      u.add (r n (by omega)) (by omega) (neg_ne_zero.mpr e),?_⟩
    intro i v
    rw [coeff_add,coeff_C_mul_X_pow]
    split
    · next hi => rw [hi,add_neg_cancel]
    next hi => rw [t i (by omega),add_zero]

theorem Raw.clean (h : Raw c m p f) (r : ∀ j < m, Simple c j (s j)) :
    ∃ q, Mix s m p q ∧ Simple c m q := by
  obtain ⟨q,g,w,u,t⟩ := h.eliminate r (le_refl m)
  refine ⟨q,w,u.skin,u.van,?_⟩
  have b := (Row.lead u.skin u.van u.row).1
  have e : g=X^(m+2) := by
    ext i
    rw [coeff_X_pow]
    split
    · next hi => rw [hi,b.atK]
    next hi =>
      rcases lt_or_gt_of_ne hi with v|v
      · exact t i v
      exact coeff_eq_zero_of_natDegree_lt (b.le.trans_lt v)
  exact e ▸ u.row

end
end A366724.Horizon
#print axioms A366724.Horizon.Raw.clean
