import ArborForm

namespace A366724.Arbor
open Polynomial
noncomputable section

def size (w : K) := max w.num.natDegree w.denom.natDegree

def pair (x y : K) : triple P := join x.denom x.num y.denom y.num

theorem lead_choice (x : K) :
    x.denom.coeff (size x) ≠ 0 ∨ x.num.coeff (size x) ≠ 0 := by
  rcases lt_or_ge x.denom.natDegree x.num.natDegree with h|h
  · right
    have a : x.num ≠ 0 := by
      intro n
      rw [n,natDegree_zero] at h
      omega
    rw [size,max_eq_left h.le,coeff_natDegree]
    exact leadingCoeff_ne_zero.mpr a
  left
  rw [size,max_eq_right h,coeff_natDegree]
  exact leadingCoeff_ne_zero.mpr x.denom_ne_zero

theorem either (x : K) (p : P) (ip : Irreducible p) :
    AdjoinRoot.mk p x.denom ≠ 0 ∨ AdjoinRoot.mk p x.num ≠ 0 := by
  by_contra! e
  have d := AdjoinRoot.mk_eq_zero.mp e.1
  have n := AdjoinRoot.mk_eq_zero.mp e.2
  exact ip.not_isUnit (x.isCoprime_num_denom.isUnit_of_dvd' n d)

theorem pair_frame (x y : K) : Frame (pair x y) (size x+size y) := by
  have a (w : K) : Level w.num (size w) (w.num.coeff (size w)) := ⟨le_max_left _ _,rfl⟩
  have b (w : K) : Level w.denom (size w) (w.denom.coeff (size w)) := ⟨le_max_right _ _,rfl⟩
  let l := join (x.denom.coeff (size x)) (x.num.coeff (size x))
    (y.denom.coeff (size y)) (y.num.coeff (size y))
  have t : l ≠ 0 := inject (lead_choice x) (lead_choice y)
  have h (i : Fin 3) : Level (pair x y i) (size x+size y) (l i) := by
    fin_cases i
    · exact (b x).mul (b y)
    · exact ((b x).mul (a y)).add ((a x).mul (b y))
    exact (a x).mul (a y)
  refine ⟨fun i ↦ (h i).bound,?_,?_⟩
  · exact fun e ↦ t ((funext (fun i ↦ (h i).value)).symm.trans e)
  intro p ip
  let : Fact (Irreducible p) := ⟨ip⟩
  unfold pair
  rw [apply_join]
  exact inject (either x p ip) (either y p ip)

end
end A366724.Arbor
#print axioms A366724.Arbor.lead_choice
#print axioms A366724.Arbor.either
#print axioms A366724.Arbor.pair_frame
