import FreshEntry
import DeepPrefix

namespace A366724.Dec26
open OMA.R_oeis_a366724_R2 Contact Quartic Secant

variable {a m d N w t : ℕ}
theorem large_span (s : Deep.Safe 50001 w) (top : N ≤ 1000000) (lim : 53*N ≤ 63*(50001+w))
    (e : Hit a m d) : N < m+d+m := by
  have y := Filters.beyond e
  have g := Secant.Solution.imbalance e
  have z := e.right
  by_contra! bad
  apply s a (m+d) m (by omega) (by omega) _ _ e
  · unfold Deep.lo;omega
  unfold Deep.hi;omega

def FarOrdinary (N : ℕ) (C : ℕ → ℕ) : Prop := ∀ a m d : ℕ, 1 ≤ a → 1 ≤ m → 7 ≤ d →
  N < m+d+m →
  d ≠ 2*m → PowerRestrictions a m d → LargeRatio a m d →
  PowerData a m d → Supports a m d → Triple.Extra a m d → Cover.Rule a m d → Incidence a m d →
  let Y := 2*(a+(m+d))+1
  let L := m+d+m
  d*Y < 4*L^2 →
  (∀ n : ℕ, 0 < n → L^(2*n) ≤ C n*d^(3*n+1) ∧
    Y^n ≤ C n*d^(2*n+1) ∧ Y^(3*n+1) ≤ C n*L^(4*n+2)) →
  Pencil.cubic (Pencil.slope m d) (Pencil.center a m d) (Pencil.scale m d) 1 ≠ 0

def FarPath (N : ℕ) : Prop := ∀ v x m : ℕ, ∀ u : ℕ → ℕ,
    2 ≤ v → 1 ≤ m → Cross.path v x m u →
    let K := u (v+1)
    N < K → K^14 ≤ (10^31*(K+2-u 0))^17 →
    K^65 < (120*10^31*(v+1)*m)^17 → Energy.Required v m (u 0) K u → False

theorem next_bound (s : Deep.Safe 50001 w) (top : N ≤ 1000000)
    (lim : 53*N ≤ 63*(50001+w)) (C : ℕ → ℕ) :
    AfterSupport C ↔ FarOrdinary N C := by
  constructor
  · intro h a m d ha hm hd _ b
    exact h a m d ha hm hd b
  intro h a m d ha hm hd z p r f b e x i Y L k u y
  have v := to_ray ha hm (by omega) y
  exact h a m d ha hm hd (large_span s top lim v) z p r f b e x i k u y

theorem next_path (g : Beam.Ready 1 t) (top : N ≤ 1000000) (y : 50000 ≤ N)
    (lim : 4*N ≤ 70*t) : Late ↔ FarPath N := by
  constructor
  · intro h v x m u hv hm p K a
    exact h v x m u hv hm p (y.trans_lt a)
  intro h v x m u hv hm p K _
  exact h v x m u hv hm p (Beam.last_bound g top lim hv hm p)

theorem advance (s : Deep.Safe 50001 w) (g : Beam.Ready 1 t) (top : N ≤ 1000000)
    (y : 50000 ≤ N) (lo : 53*N ≤ 63*(50001+w)) (hi : 4*N ≤ 70*t) :
    ∃ C : ℕ → ℕ, (∀ n, 0 < C n) ∧
    ((type_of% @OMA.S_oeis_a366724.main) ↔ Mirror.Left ∧ FarOrdinary N C ∧ FarPath N) := by
  obtain ⟨C,h,e⟩ := after_support
  exact ⟨C,h,e.trans (and_congr_right fun _ ↦ and_congr (next_bound s top lo C)
    (next_path g top y hi))⟩

end A366724.Dec26
#print axioms A366724.Dec26.advance
