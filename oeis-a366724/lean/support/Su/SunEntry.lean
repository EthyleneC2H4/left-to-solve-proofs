import SunPath
import VistaAttach
namespace A366724.Sun
open Contact Secant Dec26 Quartic
variable {a m d : ℕ}

def improved (a m d : ℕ) : Prop := a ≤ 20000 →
  let W := total a m d
  10^2318 < m ∧ 5 ≤ W.primeFactors.card ∧
  (∀ p q r i j k w : ℕ, p.Prime → q.Prime → r.Prime → 0 < w → W ∣ p^i*q^j*r^k*w →
    10^1133 < w) ∧
  (∀ p q r t i j k l w : ℕ, p.Prime → q.Prime → r.Prime → t.Prime → 0 < w →
    W ∣ p^i*q^j*r^k*t^l*w → 10^296 < w)

theorem new_factors (e : Hit a m d) : improved a m d :=
  fun cap ↦ ⟨Vista.large e cap,Vista.five_primes e cap,
    fun _ _ _ _ _ _ _ hp hq hr wp s ↦ Vista.three_remain e cap hp hq hr wp s,
    fun _ _ _ _ _ _ _ _ _ hp hq hr ht wp s ↦ Vista.four_remain e cap hp hq hr ht wp s⟩

def triples (C : ℕ → ℕ) : Prop := ∀ a m d : ℕ, 1 ≤ a → 1 ≤ m → 7 ≤ d →
  1000000 < m+d+m → Atlas.factors a m d → improved a m d →
  d ≠ 2*m → PowerRestrictions a m d → LargeRatio a m d →
  PowerData a m d → Supports a m d → Triple.Extra a m d → Cover.Rule a m d → Incidence a m d →
  let Y := 2*(a+(m+d))+1
  let L := m+d+m
  d*Y < 4*L^2 →
  (∀ n : ℕ, 0 < n → L^(2*n) ≤ C n*d^(3*n+1) ∧
    Y^n ≤ C n*d^(2*n+1) ∧ Y^(3*n+1) ≤ C n*L^(4*n+2)) →
  Pencil.cubic (Pencil.slope m d) (Pencil.center a m d) (Pencil.scale m d) 1 ≠ 0


theorem shift (C : ℕ → ℕ) : Atlas.residual C ↔ triples C := by
  constructor
  · intro h a m d ha hm hd r t _
    exact h a m d ha hm hd r t
  intro h a m d ha hm hd r t z p f b e x i o Y L k u y
  have v := to_ray ha hm (by omega) y
  exact h a m d ha hm hd r t (new_factors v) z p f b e x i o k u y

def paths : Prop := ∀ v x m : ℕ, ∀ u : ℕ → ℕ,
    2 ≤ v → 1 ≤ m → Cross.path v x m u →
    let K := u (v+1)
    1000000 < K → (321 ≤ v → 3125^((v-1)/10) ≤ 2*K) →
    K^14 ≤ (10^31*(K+2-u 0))^17 →
    K^65 < (120*10^31*(v+1)*m)^17 → Energy.Required v m (u 0) K u → False

theorem constrain : FarPath 1000000 ↔ paths := by
  constructor
  · intro t v x m u a b p K g _
    exact t v x m u a b p g
  intro t v x m u a b p K g
  exact t v x m u a b p g (fun w ↦ growth w b p rfl)

theorem mother :
    ∃ C : ℕ → ℕ, (∀ n, 0 < C n) ∧
    ((type_of% @OMA.S_oeis_a366724.main) ↔ Joint.Beyond ∧ triples C ∧ paths) := by
  obtain ⟨C,p,e⟩ := Atlas.mother
  exact ⟨C,p,e.trans (and_congr_right fun _ ↦ and_congr (shift C) constrain)⟩

end A366724.Sun
#check @A366724.Sun.mother
#print axioms A366724.Sun.mother
#print axioms A366724.Sun.constrain
#print axioms A366724.Sun.new_factors
