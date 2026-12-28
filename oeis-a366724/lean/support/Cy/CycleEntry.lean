import CycleDates
namespace A366724.Dec26
open OMA.R_oeis_a366724_R2 Contact Quartic

def PowerData (a m d : ℕ) : Prop :=
  d=m → Bay.Cycle.Restrictions (2*a+1-(m:ℤ)) m (Secant.total a m d) ∧
    ∀ p q i j : ℕ, p.Prime → q.Prime → Secant.total a m d ∣ p^i*q^j →
      Bay.Exponents m (Secant.total a m d) p q ∨ Bay.Exponents m (Secant.total a m d) q p

theorem data_of_hit {a m d : ℕ} (e : Hit a m d) : PowerData a m d := by
  intro eq
  subst d
  have g := Bay.on_ray e
  refine ⟨g,?_⟩
  intro p q i j hp hq w
  obtain ⟨_,u,v,_⟩ := Bay.new_pair Bay.examined e hp hq w
  have ns : ∀ t : ℕ, Secant.total a m m ≠ t^2 := by
    intro t z
    apply (g.2.1 t).1
    exact_mod_cast z
  rcases Pair.detailed e hp hq w with s|s
  · exact Or.inl (Bay.power_orientation e hp hq u v ns s)
  exact Or.inr (Bay.power_orientation e hq hp v u ns s)

def AfterPowers (C : ℕ → ℕ) : Prop := ∀ a m d : ℕ, 1 ≤ a → 1 ≤ m → 7 ≤ d →
  d ≠ 2*m → PowerRestrictions a m d → LargeRatio a m d →
  PowerData a m d → Triple.Extra a m d → Cover.Rule a m d → Incidence a m d →
  let Y := 2*(a+(m+d))+1
  let L := m+d+m
  d*Y < 4*L^2 →
  (∀ n : ℕ, 0 < n → L^(2*n) ≤ C n*d^(3*n+1) ∧
    Y^n ≤ C n*d^(2*n+1) ∧ Y^(3*n+1) ≤ C n*L^(4*n+2)) →
  Pencil.cubic (Pencil.slope m d) (Pencil.center a m d) (Pencil.scale m d) 1 ≠ 0

theorem add_powers (C : ℕ → ℕ) : DeepRatio C ↔ AfterPowers C := by
  constructor
  · intro h a m d ha hm hd n u z _ e r i
    exact h a m d ha hm hd n u z e r i
  intro t a m d ha hm hd n u z e r i Y L s b w
  have v := to_ray ha hm (by omega) w
  exact t a m d ha hm hd n u z (data_of_hit v) e r i s b w

theorem after_powers : ∃ C : ℕ → ℕ, (∀ n, 0 < C n) ∧
    ((type_of% @OMA.S_oeis_a366724.main) ↔ Mirror.Left ∧ AfterPowers C ∧ Late) := by
  obtain ⟨C,g,e⟩ := after_rank
  exact ⟨C,g,e.trans (and_congr_right fun _ ↦ and_congr (add_powers C) Iff.rfl)⟩

end A366724.Dec26
#check @A366724.Dec26.after_powers
#print axioms A366724.Dec26.after_powers
