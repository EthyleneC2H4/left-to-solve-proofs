import FrontWeight

/-! A lower E-degree equation cannot vanish on the limiting branch. -/
namespace A366724.Horizon
open Filter Topology Polynomial
noncomputable section

variable {l : Filter Item} {s n : ℕ} {t : ℚ} {Z : V}

theorem to_terms (Z : V) (v : Item) :
    atB Z v=∑ i ∈ Z.support, eval (dx v) (Z.coeff i)*ex v^i := by
  unfold atB
  conv => lhs;arg 2;rw [Z.as_sum_support_C_mul_X_pow]
  simp only [map_sum,map_mul,map_pow,read_C,read_E]

theorem lower_impossible [l.NeBot] (h : 0 < s) (g : Small l)
    (tend : Tendsto (growth s) l (𝓝 t)) (tn : t ≠ 0)
    (b : Z ≠ 0) (d : Z.natDegree < s) (e : ∀ᶠ v in l, atB Z v=0) : False := by
  let k (i : ℕ) := indexWt s (Z.coeff i).natDegree i
  have bound (i : ℕ) (z : i ∈ Z.support) : i < s := (le_natDegree_of_mem_supp _ z).trans_lt d
  obtain ⟨j,v,w⟩ := Finset.exists_max_image Z.support k (support_nonempty.mpr b)
  let a := (Z.coeff j).leadingCoeff*t^((Z.coeff j).natDegree+j)
  have ne : a ≠ 0 := mul_ne_zero (leadingCoeff_ne_zero.mpr (mem_support_iff.mp v)) (pow_ne_zero _ tn)
  let f (i : ℕ) (x : Item) := eval (dx x) (Z.coeff i)*ex x^i*x.u^k j
  have u : ∀ i ∈ Z.support, Tendsto (f i) l (𝓝 (if i=j then a else 0)) := by
    intro i p
    split
    · next r => subst i;exact index_limit h g tend _ _
    next r =>
      have y : k i < k j := lt_of_le_of_ne (w i p) (fun q ↦ r (separate (bound i p) (bound j v) q))
      have a1 := (index_limit h g tend (Z.coeff i) i).mul (g.u_pow (show 0 < k j-k i by omega))
      rw [mul_zero] at a1
      refine a1.congr' (.of_forall (fun x ↦ ?_))
      dsimp only [f]
      rw [mul_assoc (_*_),← pow_add,show indexWt s (Z.coeff i).natDegree i+(k j-k i)=k j from
        Nat.add_sub_of_le y.le]
  have r := tendsto_finsetSum Z.support u
  rw [Finset.sum_ite_eq' _ j (fun _ ↦ a),if_pos v] at r
  have result : Tendsto (fun _ : Item ↦ (0:ℚ)) l (𝓝 a) := by
    apply r.congr'
    filter_upwards [e] with x z
    dsimp only [f]
    rw [← Finset.sum_mul,← to_terms,z,zero_mul]
  exact ne (tendsto_nhds_unique result tendsto_const_nhds)

theorem forbidden [l.NeBot] (c : Chords) (a : ∀ᶠ v in l, 0 < cx v) (g : Small l)
    (f : Tendsto (growth n) l (𝓝 0)) : False := by
  obtain ⟨s,h⟩ := construct c (n+2)
  obtain ⟨j,t,z,k,Z,b,d,e⟩ := cutoff h a g f
  exact lower_impossible (by omega : 0 < j+2) g k z b d e

end
end A366724.Horizon
#print axioms A366724.Horizon.lower_impossible
#print axioms A366724.Horizon.forbidden
