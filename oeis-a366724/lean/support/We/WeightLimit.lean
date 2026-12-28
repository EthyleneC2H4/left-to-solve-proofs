import WeightAll
namespace A366724.Powers
variable {m n s i K v x D C : ℕ} {u : ℕ → ℕ} {z : Fin n → ℤ}

theorem limit_aux (hn : 2 ≤ n) (lim : 2*n^2 ≤ v+1)
    (hm : 1 ≤ m) (p : Cross.path v x m u) (last : K=u (v+1))
    (large : C^n < 2^(v-1))
    (e : K^(2*n-1) ≤ (C*(u 0+2)^2)^n) :
    K^(n-1) < (u 0+2)^n := by
  have vp := (spacing hn lim).1
  have lb := Ladder.exponent (by omega) hm p last
  have z := large.trans_le lb
  have kp : 0 < K := lt_of_le_of_lt (Nat.zero_le _) z
  by_contra! bad
  have t := Nat.pow_le_pow_left bad 2
  rw [mul_pow,← pow_mul, Nat.mul_comm 2 n,pow_mul] at e
  have j := e.trans (Nat.mul_le_mul_left _ t)
  have f := Nat.mul_lt_mul_of_pos_right z (pow_pos (pow_pos kp (n-1)) 2)
  have eq : K^(n*2-1)=K*(K^(n-1))^2 := by
    rw [← pow_mul,← pow_succ',show n*2-1=(n-1)*2+1 by omega]
  exact f.not_ge (eq.symm.le.trans j)

theorem limit (n : ℕ) (hn : 2 ≤ n) : ∃ V : ℕ, ∀ v x m (u : ℕ → ℕ),
    V ≤ v → 1 ≤ m → Cross.path v x m u → u (v+1)^(n-1) < (u 0+2)^n := by
  obtain ⟨C,t⟩ := uniform n hn
  refine ⟨max (2*n^2) ((C^n).log2+2),fun v x m u hv hm p ↦ ?_⟩
  have h : 2*n^2 ≤ v+1 := by omega
  have large : C^n < 2^(v-1) := Nat.lt_log2_self.trans_le
    (Nat.pow_le_pow_right (by decide : 0 < 2) (by omega))
  exact limit_aux hn h hm p rfl large (t _ _ _ _ h hm p)

def z3 : Fin 3 → ℤ := ![815,-1624,891]

theorem good3 : Matches 240 z3 := by
  intro d h
  interval_cases d <;> norm_num [Fin.sum_univ_succ,Finset.sum_range_succ,
    coeff,conv,node,slot,z3,half,quarter]

theorem example3 (lim : 17 ≤ v) (hm : 1 ≤ m) (p : Cross.path v x m u)
    (last : K=u (v+1)) :
    K^5 ≤ (2^73*(u 0+2)^2)^3 := by
  have j := weighted (by decide : 2 ≤ 3) good3 (by decide) (by norm_num;omega) hm p last
  have h : multiplier 240 z3 ≤ 2^73 := by
    norm_num [multiplier,toll,budget,z3,slot,Fin.sum_univ_succ]
  exact j.trans (Nat.pow_le_pow_left (Nat.mul_le_mul_right _ h) _)

end A366724.Powers
#check @A366724.Powers.limit
#print axioms A366724.Powers.limit
#print axioms A366724.Powers.example3
