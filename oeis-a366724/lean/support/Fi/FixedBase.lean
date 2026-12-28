import SunEntry
import FoldTall
import PeakRay
import LensTransfer

namespace A366724.Fixed
open Contact Dec26 Quartic
variable {a m d : ℕ}

theorem five (f : Peak.Exhausted) (e : Hit a m d) : d ≠ 4*m := by
  intro q
  have h := e.eq
  rw [q,show m+4*m=5*m by omega] at h
  apply Peak.no_jump f a m (by exact_mod_cast (show 0 < m from e.hl).ne')
  unfold Peak.value
  unfold Moving.P at h
  push_cast at h
  exact_mod_cast h

theorem fourth (f : Vale.Reviewed) (e : Hit a m (3*m)) : 10^(10^308:ℕ) < m := by
  have y := Through1000001.spread e
  have h := e.eq
  rw [show m+3*m=4*m by omega] at h
  have v := Vale.Lens.ordinary f a m (by exact_mod_cast e.ha) (by omega)
  apply Int.ofNat_lt.mp
  rw [Nat.cast_pow,Nat.cast_ofNat]
  apply v
  unfold Moving.P at h
  push_cast at h
  exact h

theorem three (e : Hit a m d) : d ≠ 2*m := by
  intro q
  have h := e.eq
  rw [q,show m+2*m=3*m by omega] at h
  exact Ark.jumps _ _ e.hl h

theorem options (e : Hit a m d) (dv : m ∣ d) : d=m ∨ d=3*m ∨ d=4*m := by
  obtain ⟨k,rfl⟩ := dv
  have p := e.positive
  have r := e.right
  have u : 10*k < 43 := by
    apply Nat.lt_of_mul_lt_mul_left (a:=m)
    rw [mul_left_comm,mul_comm m 43]
    exact r
  have z : k ≠ 0 := by intro b;rw [b,mul_zero] at p;omega
  have q : k ≠ 2 := by intro b;exact three e (by rw [b,mul_comm])
  rcases (show k=1 ∨ k=3 ∨ k=4 by omega) with rfl|rfl|rfl <;> simp [mul_comm m]

def restrictions (m d : ℕ) :=
  m ∣ d → (d=m ∨ d=3*m) ∧ 10^(10^308:ℕ) < m

theorem obtain_limits (f : Peak.Exhausted) (b : Vale.Reviewed) (e : Hit a m d) :
    restrictions m d := by
  intro p
  rcases options e p with rfl|v|v
  · exact ⟨Or.inl rfl,Bay.Fold.gap e⟩
  · subst d
    exact ⟨Or.inr rfl,fourth b e⟩
  exact (five f e v).elim

def rest (C : ℕ → ℕ) : Prop := ∀ a m d : ℕ, 1 ≤ a → 1 ≤ m → 7 ≤ d →
  1000000 < m+d+m → Atlas.factors a m d → Sun.improved a m d →
  d ≠ 2*m → restrictions m d → PowerRestrictions a m d → LargeRatio a m d →
  PowerData a m d → Supports a m d → Triple.Extra a m d → Cover.Rule a m d → Incidence a m d →
  let Y := 2*(a+(m+d))+1
  let L := m+d+m
  d*Y < 4*L^2 →
  (∀ n : ℕ, 0 < n → L^(2*n) ≤ C n*d^(3*n+1) ∧
    Y^n ≤ C n*d^(2*n+1) ∧ Y^(3*n+1) ≤ C n*L^(4*n+2)) →
  Pencil.cubic (Pencil.slope m d) (Pencil.center a m d) (Pencil.scale m d) 1 ≠ 0






theorem remainder (f : Peak.Exhausted) (g : Vale.Reviewed) (C : ℕ → ℕ) :
    Sun.triples C ↔ rest C := by
  constructor
  · intro h a m d ha hm hd r u v z _
    exact h a m d ha hm hd r u v z
  intro h a m d ha hm hd r u v z p w b e x i o Y L k t y
  have j := to_ray ha hm (by omega) y
  exact h a m d ha hm hd r u v z (obtain_limits f g j) p w b e x i o k t y

theorem main_step (f : Peak.Exhausted) (g : Vale.Reviewed) :
    ∃ C : ℕ → ℕ, (∀ n, 0 < C n) ∧
    ((type_of% @OMA.S_oeis_a366724.main) ↔ Joint.Beyond ∧ rest C ∧ Sun.paths) := by
  obtain ⟨C,p,e⟩ := Sun.mother
  exact ⟨C,p,e.trans (and_congr_right fun _ ↦ and_congr (remainder f g C) Iff.rfl)⟩

end A366724.Fixed
#print axioms A366724.Fixed.five
#print axioms A366724.Fixed.fourth
#print axioms A366724.Fixed.obtain_limits
#print axioms A366724.Fixed.main_step
