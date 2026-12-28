import FermatPencil
import CubicAll
import Jumps50001

namespace A366724.Dec26
open OMA.R_oeis_a366724_R2 Contact Quartic

def Incidence (a m d : ℕ) : Prop :=
  ∀ A B C D : ℚ, A*Planes.odd a+B*Planes.odd (a+(m+d))+
    C*Planes.odd (a+(m+d)+m)=D → ¬Planes.Section A B C D

def Ordinary : Prop := ∀ a m d : ℕ, 1 ≤ a → 1 ≤ m → 1 ≤ d →
  Triple.Extra a m d → Cover.Rule a m d → Incidence a m d →
  Pencil.cubic (Pencil.slope m d) (Pencil.center a m d) (Pencil.scale m d) 1 ≠ 0

theorem to_ray {a m d : ℕ} (ha : 1 ≤ a) (hm : 1 ≤ m) (hd : 1 ≤ d)
    (z : Pencil.cubic (Pencil.slope m d) (Pencil.center a m d) (Pencil.scale m d) 1=0) :
    Hit a m d := by
  have t := Pencil.identity a m d hm hd
  rw [z,mul_zero,sub_eq_zero] at t
  refine ⟨ha,by omega,hm,?_⟩
  change Planes.value24 a+Planes.value24 (a+(m+d)+m)=2*Planes.value24 (a+(m+d))
  exact_mod_cast t

theorem second : H2 ↔ Ordinary := by
  constructor
  · intro h a m d ha hm hd _ _ _ hit
    have t := to_ray ha hm hd hit
    have q : inc a (m+d)=inc (a+(m+d)) m := by
      change Moving.P (a+(m+d))-Moving.P a=Moving.P (a+(m+d)+m)-Moving.P (a+(m+d))
      linarith only [t.eq]
    exact reduce_starts h _ _ _ hm (by omega) ha (start_bound ha (by omega) hm q) q
  intro test
  change FixedImbalance
  intro d m a hd hm _ ha _ _ w
  apply lt_of_le_of_ne w
  intro eq
  have t : Hit a m d := by
    refine ⟨ha,by omega,hm,?_⟩
    change P a+P (a+(m+d)+m)=2*P (a+(m+d))
    unfold inc at eq
    linarith only [eq]
  have u : Incidence a m d := fun _ _ _ _ ↦
    Planes.no_split (j:=a+(m+d)) (k:=a+(m+d)+m) ha (by omega) t.eq
  exact test a m d ha hm (by omega) (Triple.collects t) (Cover.forced t) u
    (Pencil.positive hm (by omega) t.eq)

def Late : Prop := ∀ v x m : ℕ, ∀ u : ℕ → ℕ,
    2 ≤ v → 1 ≤ m → Cross.path v x m u →
    let K := u (v+1)
    50000 < K → K^14 ≤ (10^31*(K+2-u 0))^17 →
    K^65 < (120*10^31*(v+1)*m)^17 → Energy.Required v m (u 0) K u → False

theorem third : H3 ↔ Late := by
  constructor
  · intro h v x m u hv hm p
    exact (Merged.no_model_path h hv hm p).elim
  intro h
  change Cross.Remaining
  intro v x m u hv hm p _ _ _ _
  exact h v x m u hv hm p (Jumps50001.distant hv hm p) (Jet.result hv hm p)
    (Jet.stride hv hm p rfl) (Energy.applies hv hm p)

theorem mother :
    (type_of% @OMA.S_oeis_a366724.main) ↔ Mirror.Left ∧ Ordinary ∧ Late :=
  Connected2048.root_iff.trans (and_congr Mirror.iff_left (and_congr second third))

theorem jump : (∀ r d, LastFour.screen r d=true) ↔ Mirror.Left ∧ Ordinary ∧ Late :=
  Jumps50001.mother.symm.trans mother

end A366724.Dec26
#check @A366724.Dec26.mother
#print axioms A366724.Dec26.second
#print axioms A366724.Dec26.third
#print axioms A366724.Dec26.mother
#print axioms A366724.Dec26.jump
