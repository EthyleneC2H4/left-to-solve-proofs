import Ratio
namespace A366724.RowTest
open Local

variable {K v m P Q k j L : ℕ} {rev : Bool}

theorem small_area (hj : 2 ≤ j) (jk : j ≤ k+1) (kk : k ≤ K) :
    2*Local.span k j ≤ j^2*K := by
  have e := formula jk
  unfold T at e
  have q : (j:ℤ)*(j-1:ℤ)*(3*k+4-2*(j:ℤ)) ≤ (j:ℤ)*j*(3*K) := by
    exact mul_le_mul (mul_le_mul_of_nonneg_left (by omega) (by positivity))
      (by omega) (by omega) (by positivity)
  exact_mod_cast (show 2*(Local.span k j:ℤ) ≤ (j:ℤ)^2*K by linarith only [q,e])

theorem bounded_end (hj : 2 ≤ j) (jk : j ≤ k+1) (kk : k ≤ K)
    (fit : 20*j^2 ≤ 19*m) (le : L < Local.span k j) : 40*L < 19*m*K := by
  have t := Nat.mul_le_mul_right K fit
  have u := small_area hj jk kk
  linarith only [t,u,le]

theorem both (a : Band K v m P Q) (high : 500 ≤ K)
    (x : 40*P < 19*m*K) (y : 40*Q < 19*m*K) : False := by
  have f := Nat.mul_le_mul_right m (a.blocked_width high)
  linarith only [x,y,f,a.sum,high,Nat.zero_le m]

theorem front_only (a : Band K v m P Q) (high : 500 ≤ K)
    (large : 9*K^2 ≤ 40*m) (hj : 2 ≤ j) (jk : j ≤ K+1)
    (fit : 25*j^2 ≤ 2*K^2) (le : P < Local.span K j) : False := by
  have t := small_area hj jk (le_refl K)
  have p₁ := Nat.mul_le_mul_right K fit
  have p : 25*P < K^3 := by linarith only [le,t,p₁]
  have q : 6*Q ≤ K^3 := by
    have f := formula (k:=K-1) (j:=K) (by omega)
    rw [Nat.cast_sub (by omega)] at f
    push_cast at f
    unfold T at f
    have l : (Q:ℤ) ≤ Local.span (K-1) K := by exact_mod_cast a.cq
    exact_mod_cast (show 6*(Q:ℤ) ≤ (K:ℤ)^3 by linarith only [l,f,Int.natCast_nonneg K])
  have z := Nat.mul_le_mul large (a.blocked_width high)
  linarith only [z,p,q,a.sum,high,Nat.zero_le (K^3),Nat.zero_le m]

theorem root_room (high : 500 ≤ K) (hm : K ≤ m) (low : 100*m ≤ 7*K^2) :
    ∃ j, 17 ≤ j ∧ 4*j ≤ K ∧ 20*(j+3)^2 ≤ 19*m ∧
      2*m ≤ j*(K-2-j) ∧ 2*m < j^3 := by
  let j := Nat.sqrt (16*m/25)
  have a : j^2 ≤ 16*m/25 := Nat.le_sqrt'.mp (show j ≤ Nat.sqrt _ from le_rfl)
  have b : 16*m/25 < (j+1)^2 := Nat.sqrt_lt'.mp (show Nat.sqrt _ < j+1 from Nat.lt_succ_self j)
  have c : 17 ≤ j := Nat.le_sqrt'.mpr (by norm_num; omega)
  have d : 4*j ≤ K := by
    by_contra! bad
    have w := Nat.pow_lt_pow_left bad (by decide : 2 ≠ 0)
    linarith only [w,low,show 25*j^2 ≤ 16*m by omega,Nat.zero_le (K^2)]
  have e : 20*(j+3)^2 ≤ 19*m := by
    have t := Nat.mul_le_mul c (Nat.le_refl j)
    linarith only [show 25*j^2 ≤ 16*m by omega,t,c]
  have g : 5*m ≤ 9*j^2 := by
    have t := Nat.mul_le_mul c (Nat.le_refl j)
    linarith only [show 16*m < 25*(j+1)^2 by omega,t,c]
  have z : 2*m < j^3 := by
    linarith only [g,Nat.mul_le_mul_right (j^2) c,c,Nat.mul_le_mul c c]
  refine ⟨j,c,d,e,?_,z⟩
  by_contra! sm
  have w := Nat.pow_lt_pow_left sm (by decide : 2 ≠ 0)
  have sec : 74*K ≤ 100*(K-2-j) := by omega
  have scale := Nat.mul_le_mul g (Nat.pow_le_pow_left sec 2)
  have broad := Nat.mul_le_mul_left m low
  rw [mul_pow] at w
  linarith only [w,scale,broad,Nat.zero_le (m^2)]

theorem Band.tiny (a : Band K v m P Q) (high : 500 ≤ K) (low : 100*m ≤ 7*K^2) : False := by
  obtain ⟨j,c,d,e,s,z⟩ := root_room high a.hm low
  have hm := a.hm
  have h₁ := wide a.front (by omega) (show 2 ≤ j by omega) (by omega)
    (s.trans (Nat.mul_le_mul_left _ (by omega)))
    (z.trans_le (Nat.pow_le_pow_left (by simp only [base,Bool.false_eq_true,↓reduceIte];omega) 3))
  have h₂ := wide a.back (by omega) (show 2 ≤ j by omega) (by omega)
    (s.trans (Nat.mul_le_mul_left _ (by omega))) z
  exact both a high (bounded_end (by omega) (by omega) le_rfl e h₁)
    (bounded_end (by omega) (by omega) (by omega) e h₂)

end A366724.RowTest
#print axioms A366724.RowTest.Band.tiny
