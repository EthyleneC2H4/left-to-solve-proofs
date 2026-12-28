import LadCurve
namespace A366724.Ladder
variable {K v x m n B d : ℕ} {u : ℕ → ℕ}

theorem lower (hv : 95 ≤ v) (hm : 1 ≤ m) (p : Cross.path v x m u)
    (e : K=u (v+1)) : 2^86 ≤ K := by
  have b := Step2048.distant (by omega : 2 ≤ v) hm p
  have z := Bend.full_cubic (by omega : 3 ≤ v) hm p e (b.2.trans_eq e.symm) (b.1.trans_eq e.symm)
  have first : 2^20 ≤ K := by
    have h := Nat.pow_le_pow_left (show 96 ≤ v+1 by omega) 3
    norm_num at h ⊢
    omega
  have use_at (d l : ℕ) (base : l ≤ K) (fee : (64*2*2^d)^3 ≤ l^2) :
      Nat.choose 90 (d+1) ≤ K :=
    (last _ _).trans (count hv hm p e (by omega : 90 ≤ v)
      (B:=2) (by norm_num;omega) (fee.trans (Nat.pow_le_pow_left base 2)))
  have c0 : 2^32 ≤ K := by
    refine le_trans ?_ (use_at 6 (2^20) first (by decide +kernel))
    rw [Nat.choose_eq_factorial_div_factorial (by decide)]
    decide +kernel
  have c1 : 2^55 ≤ K := by
    refine le_trans ?_ (use_at 14 (2^32) c0 (by decide +kernel))
    rw [Nat.choose_eq_factorial_div_factorial (by decide)]
    decide +kernel
  have c2 : 2^79 ≤ K := by
    refine le_trans ?_ (use_at 29 (2^55) c1 (by decide +kernel))
    rw [Nat.choose_eq_factorial_div_factorial (by decide)]
    decide +kernel
  have c3 : 2^86 ≤ K := by
    refine le_trans ?_ (use_at 44 (2^79) c2 (by decide +kernel))
    rw [Nat.choose_eq_factorial_div_factorial (by decide)]
    decide +kernel
  exact c3

theorem size (h : 1 ≤ n) :
    ∃ b : ℕ, n ≤ b^4 ∧ b^4 ≤ 16*n := by
  let r := (n.sqrt).sqrt
  have l : r^2 ≤ n.sqrt := Nat.sqrt_le' _
  have v := (Nat.pow_le_pow_left l 2).trans (Nat.sqrt_le' n)
  have u : n.sqrt < (r+1)^2 := Nat.sqrt_lt'.mp (Nat.lt_succ_self _)
  have t : n < (n.sqrt+1)^2 := Nat.sqrt_lt'.mp (Nat.lt_succ_self _)
  have hp : 1 ≤ n.sqrt := Nat.le_sqrt'.mpr (by simpa)
  have pos : 1 ≤ r := Nat.le_sqrt'.mpr (by simpa)
  refine ⟨r+1,?_,?_⟩
  · have g := Nat.pow_le_pow_left u 2
    linarith only [t,g]
  have e := Nat.pow_le_pow_left (show r+1 ≤ 2*r by omega) 4
  linarith only [v,e]

theorem bound (l : 2^86 ≤ K) (h : (v+1)^3 ≤ K)
    (z : B^4 ≤ 16*(v+1)) (d0 : 2^(2*d) ≤ K) : (64*B*2^d)^3 ≤ K^2 := by
  have e0 : 64^12*(B^4)^3 ≤ K^2 := by
    have u := Nat.pow_le_pow_left z 3
    have c := Nat.mul_le_mul_left K l
    linarith only [u,c,h,Nat.zero_le K]
  have e := Nat.pow_le_pow_left d0 6
  rw [mul_comm 2 d,pow_mul] at e
  have f := Nat.mul_le_mul e0 e
  by_contra! bad
  have w := Nat.pow_lt_pow_left bad (by decide : 4 ≠ 0)
  linarith only [w,f]

end A366724.Ladder
#print axioms A366724.Ladder.lower
#print axioms A366724.Ladder.size
#print axioms A366724.Ladder.bound
