import FrontTerminal

/-! Distinct growth rates for all terms of lower E-degree. -/
namespace A366724.Horizon
open Filter Topology Polynomial
noncomputable section

variable {l : Filter Item} {s i j k n : ℕ} {t : ℚ}

def indexWt (s k i : ℕ) := s*k+(s-1)*i

theorem separate (a : i < s) (b : j < s)
    (e : indexWt s k i=indexWt s n j) : i=j := by
  have u : s*(k+i)+j=s*(n+j)+i := by
    unfold indexWt at e
    rw [Nat.sub_mul,Nat.sub_mul,one_mul,one_mul] at e
    have p : i ≤ s*i := Nat.le_mul_of_pos_left _ (by omega)
    have q : j ≤ s*j := Nat.le_mul_of_pos_left _ (by omega)
    rw [Nat.left_distrib,Nat.left_distrib]
    omega
  have v := congrArg (· % s) u
  rw [Nat.add_mod, Nat.mul_mod_right,zero_add,Nat.mod_mod,Nat.mod_eq_of_lt b,
      Nat.add_mod,Nat.mul_mod_right,zero_add,Nat.mod_mod,Nat.mod_eq_of_lt a] at v
  exact v.symm

theorem index_identity (x : Item) (h : 0 < s) (i k : ℕ) :
    dx x^k*ex x^i*x.u^indexWt s k i=growth s x^(k+i) := by
  have y : ex x*x.u^(s-1)=growth s x := by
    nth_rw 1 [← left x]
    unfold growth
    rw [mul_comm x.u, mul_assoc,← pow_succ',Nat.sub_add_cancel h]
  rw [indexWt,pow_add,pow_mul,pow_mul,pow_add,← y]
  have z : dx x*x.u^s=ex x*x.u^(s-1) := y.symm
  calc
    _ = (dx x*x.u^s)^k * (ex x*x.u^(s-1))^i := by rw [mul_pow,mul_pow];ring
    _ = _ := by rw [z]

theorem poly_lc (h : Small l) (p : U) :
    Tendsto (fun x ↦ eval (dx x) p/dx x^p.natDegree) l (𝓝 p.leadingCoeff) := by
  have e : Layer (p.map (C : ℚ →+* U)) p.natDegree (C p.leadingCoeff) :=
    ⟨natDegree_map_le,coeff_map _ _⟩
  simpa only [atU,map_e,coeff_C_zero] using limit_U h e

theorem index_limit (h : 0 < s) (g : Small l) (tend : Tendsto (growth s) l (𝓝 t))
    (p : U) (i : ℕ) :
    Tendsto (fun x ↦ eval (dx x) p*ex x^i*x.u^indexWt s p.natDegree i) l
      (𝓝 (p.leadingCoeff*t^(p.natDegree+i))) := by
  refine ((poly_lc g p).mul (tend.pow (p.natDegree+i))).congr' (.of_forall (fun x ↦ ?_))
  dsimp only
  rw [← index_identity x h]
  have v := dxp x
  field_simp

end
end A366724.Horizon
#print axioms A366724.Horizon.separate
#print axioms A366724.Horizon.index_limit
