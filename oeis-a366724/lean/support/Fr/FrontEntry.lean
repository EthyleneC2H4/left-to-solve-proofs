import PencilLink
import DawnEntry
import FrontTriple

namespace A366724.Dec26
open OMA.R_oeis_a366724_R2 Contact Quartic

def Tight (C : ℕ → ℕ) : Prop := ∀ a m d : ℕ, 1 ≤ a → 1 ≤ m → 7 ≤ d →
  Triple.Extra a m d → Cover.Rule a m d → Incidence a m d →
  let Y := 2*(a+(m+d))+1
  let L := m+d+m
  d*Y < 4*L^2 →
  (∀ n : ℕ, 0 < n → L^(2*n) ≤ C n*d^(3*n+1) ∧
    Y^n ≤ C n*d^(2*n+1) ∧ Y^(3*n+1) ≤ C n*L^(4*n+2)) →
  Pencil.cubic (Pencil.slope m d) (Pencil.center a m d) (Pencil.scale m d) 1 ≠ 0

theorem tight : ∃ C : ℕ → ℕ, (∀ n, 0 < C n) ∧ (H2 ↔ Tight C) := by
  have u (n : ℕ) : ∃ B : ℕ, 0 < B ∧ ∀ a d m : ℕ, 7 ≤ d →
      inc a (m+d)=inc (a+(m+d)) m → 0 < n →
      let Y := 2*(a+(m+d))+1
      let L := m+d+m
      L^(2*n) ≤ B*d^(3*n+1) ∧ Y^n ≤ B*d^(2*n+1) ∧ Y^(3*n+1) ≤ B*L^(4*n+2) := by
    by_cases v : 0 < n
    · obtain ⟨C,h,k⟩ := Horizon.reach n v
      exact ⟨C,h,fun a d m u e _ ↦ k a d m u e⟩
    exact ⟨1,by decide,fun _ _ _ _ _ l ↦ (v l).elim⟩
  choose C p f using u
  refine ⟨C,p,?_,?_⟩
  · intro s a m d ha hm hd e r i _ _ _ _
    exact second.mp s a m d ha hm (by omega) e r i
  intro test
  change FixedImbalance
  apply fixed_after_six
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
  have z : 7 ≤ d := hd
  exact test a m d ha hm z (Triple.collects t) (Cover.forced t) u
    (Horizon.center z eq.symm) (fun n hn ↦ f n _ _ _ z eq.symm hn)
    (Pencil.positive hm (by omega) t.eq)

theorem every_order : ∃ C : ℕ → ℕ, (∀ n, 0 < C n) ∧
    ((type_of% @OMA.S_oeis_a366724.main) ↔ Mirror.Left ∧ Tight C ∧ Late) := by
  obtain ⟨C,h,e⟩ := tight
  exact ⟨C,h,mother.trans (and_congr_right fun _ ↦
    and_congr (second.symm.trans e) Iff.rfl)⟩

end A366724.Dec26
#check @A366724.Dec26.every_order
#print axioms A366724.Dec26.tight
#print axioms A366724.Dec26.every_order
