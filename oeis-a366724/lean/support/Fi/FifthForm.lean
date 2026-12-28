import FourthGain
namespace A366724.Fifth
open A366724.Fourth
variable {x y : ℝ}

def energy {R : Type} [CommRing R] (a b c d : R) :=
  71*(a^2+d^2)+324*(b^2+c^2)-370*(a*b+c*d)+2869*(a*c+b*d)-2347*a*d-3441*b*c

noncomputable def extP (x : ℝ) :=
  p x + ((-3129357/268435456))*x^10+((11094993/1073741824))*x^11

noncomputable def energyAt (f : ℝ → ℝ) (x : ℝ) :=
  energy (f 0) (f x) (f (2*x)) (f (3*x))
noncomputable def mixed (x : ℝ) :=
  energyAt (fun t ↦ extP t+q t) x-energyAt extP x-energyAt q x
noncomputable def weighted (d x : ℝ) := extP x+d*q x

set_option maxHeartbeats 1500000 in
theorem definition (x : ℝ) : Powers.head Powers.quarter 12 x = extP x := by
  norm_num [Powers.head,Finset.sum_range_succ,Powers.c,Powers.quarter,Powers.coeff,extP,p]

theorem expand (x d : ℝ) :
    energyAt (weighted d) x=energyAt extP x+d*mixed x+d^2*energyAt q x := by
  unfold mixed energyAt weighted energy
  ring

theorem inv (xp : 0 < x) (cap : 10^10*x ≤ 1) : ∃ t : ℝ, 0 ≤ t ∧ x=1/(10^10+t) := by
  refine ⟨1/x-10^10,sub_nonneg.mpr ((le_div_iff₀ xp).mpr cap),?_⟩
  rw [add_comm,sub_add_cancel,one_div,one_div,inv_inv]

set_option maxHeartbeats 6000000 in
theorem first (xp : 0 < x) (cap : 10^10*x ≤ 1) :
    31706*x^10 ≤ 100000*energyAt extP x ∧ 100000*energyAt extP x ≤ 31707*x^10 := by
  obtain ⟨t,tp,rfl⟩ := inv xp cap
  unfold energyAt energy extP p
  constructor <;> field_simp <;> rw [← sub_nonneg] <;> ring_nf <;> positivity

set_option maxHeartbeats 6000000 in
theorem second (xp : 0 < x) (cap : 10^10*x ≤ 1) :
    -(147001*x^2) ≤ 1000*mixed x ∧ 1000*mixed x ≤ -(146999*x^2) := by
  obtain ⟨t,tp,rfl⟩ := inv xp cap
  unfold mixed energyAt energy extP p q
  constructor <;> field_simp <;> rw [← sub_nonneg] <;> ring_nf <;> positivity

theorem last (xp : 0 < x) (cap : 10^10*x ≤ 1) : |energyAt q x| ≤ 10000 := by
  obtain ⟨t,tp,rfl⟩ := inv xp cap
  unfold energyAt energy q
  rw [abs_le]
  constructor <;> field_simp <;> rw [← sub_nonneg] <;> ring_nf <;> positivity

end A366724.Fifth
#print axioms A366724.Fifth.first
#print axioms A366724.Fifth.second
#print axioms A366724.Fifth.last
