import FrontMix

namespace A366724.Horizon
open Filter Topology Polynomial
noncomputable section

variable {s : Family} {c : Chords} {m n : ℕ} {l : Filter Item}

theorem last_index (z : ¬Stops s l 0) (k : ℕ) :
    ∃ i ≤ k, ¬Stops s l i ∧ ∀ j ≤ k, i < j → Stops s l j := by
  induction k with
  | zero => exact ⟨0,le_rfl,z,by intro j a b;omega⟩
  | succ k ih =>
    by_cases h : Stops s l (k+1)
    · obtain ⟨i,f,r,u⟩ := ih
      refine ⟨i,by omega,r,?_⟩
      intro j b w
      rcases b.eq_or_lt with e|e
      · rwa [e]
      exact u _ (by omega) w
    exact ⟨k+1,le_rfl,h,by intro j a b;omega⟩

theorem first_alive [l.NeBot] (h : Segment c s n) (a : ∀ᶠ v in l, 0 < cx v) :
    ¬Stops s l 0 := by
  intro z
  obtain ⟨v,x,e⟩ := (a.and z).exists
  have u : read (s 0) v=c.q 1*cx v := by
    simp [h.base,read,value,secondRow]
  exact mul_ne_zero (c.qne (by decide)) x.ne' (u.symm.trans e)

theorem cutoff [l.NeBot] (h : Segment c s (n+2)) (a : ∀ᶠ v in l, 0 < cx v)
    (g : Small l) (f : Tendsto (growth n) l (𝓝 0)) :
    ∃ j : ℕ, ∃ t : ℚ, t ≠ 0 ∧ Tendsto (growth (j+2)) l (𝓝 t) ∧
      ∃ Z : V, Z ≠ 0 ∧ Z.natDegree < j+2 ∧ ∀ᶠ v in l, atB Z v=0 := by
  obtain ⟨j,p,x,r⟩ := last_index (first_alive h a) (n+2)
  have u : j < n := by
    by_contra! e
    exact x ((Lattice.fixed _).eventually_zero ((h.good j p).zero g f (by omega)))
  have y := r (j+1) (by omega) (by omega)
  obtain ⟨t,z,q,v⟩ := freeze h g (by omega) x y (r _ (by omega) (by omega))
  obtain ⟨Z,b,d,w⟩ := lower_relation (h.good _ p) (h.good _ (by omega)) z
  refine ⟨j,t,z,q,Z,b,d,?_⟩
  filter_upwards [v,y] with i k u
  exact w _ _ _ (on_surface i) k u

end
end A366724.Horizon
#print axioms A366724.Horizon.cutoff

