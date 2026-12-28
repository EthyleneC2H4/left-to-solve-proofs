import PeakDone
import SunEntry
namespace A366724.Peak
open Contact Secant Dec26 Quartic

theorem remove_five {a m d : ℕ} (e : Hit a m d) : d ≠ 4*m := by
  intro q
  have h := e.eq
  rw [q,show m+4*m=5*m by omega] at h
  apply ray a m (by exact_mod_cast (show 0 < m from e.hl).ne')
  unfold value
  unfold Moving.P at h
  push_cast at h
  exact_mod_cast h

def rest (C : ℕ → ℕ) : Prop := ∀ a m d : ℕ, 1 ≤ a → 1 ≤ m → 7 ≤ d →
  1000000 < m+d+m → Atlas.factors a m d → Sun.improved a m d →
  d ≠ 2*m → d ≠ 4*m → PowerRestrictions a m d → LargeRatio a m d →
  PowerData a m d → Supports a m d → Triple.Extra a m d → Cover.Rule a m d → Incidence a m d →
  let Y := 2*(a+(m+d))+1
  let L := m+d+m
  d*Y < 4*L^2 →
  (∀ n : ℕ, 0 < n → L^(2*n) ≤ C n*d^(3*n+1) ∧
    Y^n ≤ C n*d^(2*n+1) ∧ Y^(3*n+1) ≤ C n*L^(4*n+2)) →
  Pencil.cubic (Pencil.slope m d) (Pencil.center a m d) (Pencil.scale m d) 1 ≠ 0

theorem change_step (C : ℕ → ℕ) : Sun.triples C ↔ rest C := by
  constructor
  · intro h a m d ha hm hd r u v z _
    exact h a m d ha hm hd r u v z
  intro h a m d ha hm hd r u v z p f b e x i o Y L k w y
  have j := to_ray ha hm (by omega) y
  exact h a m d ha hm hd r u v z (remove_five j) p f b e x i o k w y

theorem mother :
    ∃ C : ℕ → ℕ, (∀ n, 0 < C n) ∧
    ((type_of% @OMA.S_oeis_a366724.main) ↔ Joint.Beyond ∧ rest C ∧ Sun.paths) := by
  obtain ⟨C,p,e⟩ := Sun.mother
  exact ⟨C,p,e.trans (and_congr_right fun _ ↦ and_congr (change_step C) Iff.rfl)⟩

end A366724.Peak
#check @A366724.Peak.mother
#print axioms A366724.Peak.remove_five
#print axioms A366724.Peak.mother

