import Frontier

/-! Leading coefficients control the limits of the two-variable polynomials. -/
namespace A366724.Horizon
open Filter Topology Polynomial
noncomputable section

abbrev Item := A366724.Dawn.Input

variable {l : Filter Item} {p : V} {a : U} {m : ℕ}

theorem Layer.remove (h : Layer p (m+1) a) :
    (p-C a*X^(m+1)).natDegree ≤ m :=
  ((h.sub (Layer.monom a _)).rep (sub_self _)).down

theorem eval_q (s : Small l) (a : U) :
    Tendsto (fun v ↦ eval v.u a) l (𝓝 (a.coeff 0)) := by
  rw [coeff_zero_eq_eval_zero]
  exact (a.continuous.tendsto 0).comp s

theorem limit_U (s : Small l) (h : Layer p m a) :
    Tendsto (fun v ↦ atU p v/dx v^m) l (𝓝 (a.coeff 0)) := by
  induction m generalizing p a with
  | zero =>
    have w : p=C a := by
      ext i
      by_cases t : i=0
      · rw [t,h.atK,coeff_C_zero]
      rw [coeff_eq_zero_of_natDegree_lt (h.le.trans_lt (by omega : 0 < i)),coeff_C,if_neg t]
    simpa [w,atU] using eval_q s a
  | succ m ih =>
    have b := ih (Layer.actual h.remove)
    have t := (eval_q s a).add (b.mul s.invD)
    rw [mul_zero,add_zero] at t
    refine t.congr' (.of_forall (fun v ↦ ?_))
    dsimp only [atU]
    rw [map_sub,map_mul,read_C,map_pow,read_E]
    have z := dxp v
    field_simp
    ring

theorem limit_B (s : Small l) (h : Layer (liftAt 1 p) m a) :
    Tendsto (fun v ↦ atB p v/dx v^m) l (𝓝 (a.coeff 0)) := by
  simpa only [lift_B] using limit_U s h

theorem correction_B (s : Small l) (h : Layer (liftAt 1 p) (m+1) a) :
    ∃ t : ℚ, Tendsto (fun v ↦ (atB p v-eval v.u a*dx v^(m+1))/dx v^m) l (𝓝 t) := by
  have k := limit_U s (Layer.actual h.remove)
  refine ⟨_,k.congr' (.of_forall (fun v ↦ ?_))⟩
  simp only [atU,atB,map_sub,map_mul,read_C,map_pow,read_E]
  rw [show atDE v.u (dx v) (liftAt 1 p)=atDE (dx v) (ex v) p from lift_B _ _]

theorem correction_zero (s : Small l) (h : Layer (liftAt 1 p) (m+1) a)
    (z : p.coeff 0=0) :
    Tendsto (fun v ↦ (atB p v-eval v.u a*dx v^(m+1))/dx v^m) l (𝓝 0) := by
  have k := limit_U s (Layer.actual h.remove)
  have j : ((liftAt 1 p-C a*X^(m+1)).coeff m).coeff 0=0 := by
    simp only [coeff_sub,coeff_C_mul_X_pow,if_neg (by omega : m≠m+1),sub_zero]
    rw [lift_coeff,z,coeff_zero,ite_self]
  rw [j] at k
  refine k.congr' (.of_forall (fun v ↦ ?_))
  dsimp only [atU]
  rw [map_sub,map_mul,map_pow,read_C,read_E,show atDE v.u (dx v) (liftAt 1 p)=atB p v from lift_B _ _]

end
end A366724.Horizon
#print axioms A366724.Horizon.limit_B
#print axioms A366724.Horizon.correction_zero
