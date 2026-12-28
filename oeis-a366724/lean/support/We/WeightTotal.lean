import WeightSum
namespace A366724.Powers
open Finset
variable {n D : ℕ} {z : Fin n → ℤ} {x y E a b : ℝ} {g : ℤ}

def toll (D : ℕ) (z : Fin n → ℤ) := 2^24 * (budget D z)^2

theorem estimate_all (q : Matches D z) (hn : 0 < n) (hx : 0 ≤ x) (ux : x ≤ 1)
    (hy : 1 ≤ y) (ep : 0 ≤ E) (p : Track y x E 1 a) (w : Track y x E 4 b)
    (gp : 0 ≤ (g:ℝ)) (e : (g:ℝ)^2=(a+29)*(b+29)) (j : Fin n → ℤ)
    (r : ∀ i, Track y x E (2*(slot i:ℝ)^2) (j i)) :
    |(D*g-∑ i, z i*j i : ℤ) - (D:ℝ)*offset| ≤
      2048*(budget D z:ℝ)*(y*x^n+x+(E+1)/y) := by
  have yp : 0 < y := by linarith
  have bp : 0 ≤ (budget D z:ℝ) := by positivity
  have one := pair hx ux hy ep p w gp e
  have a1 := mul_le_mul (show (D:ℝ) ≤ budget D z by exact_mod_cast budget_main D z) one
    (abs_nonneg _) bp
  rw [← abs_of_nonneg (Nat.cast_nonneg (α:=ℝ) D),← abs_mul] at a1
  have a2 := leading q hn hx ux hy
  have a3 := samples (z:=z) (D:=D) j hx hy ep r
  push_cast
  let A := (D:ℝ)*(g-(mid y x+offset))
  let B := D*mid y x-∑ i, (z i:ℝ)*lane y x i
  let C := (∑ i, (z i:ℝ)*j i)-(∑ i, (z i:ℝ)*lane y x i)
  rw [show (D:ℝ)*g-(∑ i, (z i:ℝ)*j i)-(D:ℝ)*offset = A+B-C by unfold A B C;ring]
  have agg := (abs_sub (A+B) C).trans (add_le_add
    ((abs_add_le A B).trans (add_le_add a1 a2)) a3)
  refine agg.trans ?_
  rw [add_div]
  linarith only [mul_nonneg bp (mul_nonneg yp.le (pow_nonneg hx n)),mul_nonneg bp hx,
    mul_nonneg bp (div_nonneg ep yp.le),mul_nonneg bp (div_nonneg (by norm_num : (0:ℝ)≤1) yp.le)]

theorem trilemma (q : Matches D z) (dp : 0 < D) (hn : 0 < n)
    (hx : 0 ≤ x) (ux : x ≤ 1) (hy : 1 ≤ y) (ep : 0 ≤ E)
    (p : Track y x E 1 a) (w : Track y x E 4 b)
    (gp : 0 ≤ (g:ℝ)) (e : (g:ℝ)^2=(a+29)*(b+29)) (j : Fin n → ℤ)
    (r : ∀ i, Track y x E (2*(slot i:ℝ)^2) (j i)) :
    1 ≤ (toll D z:ℝ)*(y*x^n) ∨ 1 ≤ (toll D z:ℝ)*x ∨ y ≤ (toll D z:ℝ)*(E+1) := by
  have yp : 0 < y := by linarith
  have d : (D:ℝ) ≤ budget D z := by exact_mod_cast budget_main D z
  have tt := estimate_all q hn hx ux hy ep p w gp e j r
  have v := spread dp ((D:ℤ)*g-∑ i, z i*j i)
  have h := v.trans (mul_le_mul (mul_le_mul_of_nonneg_left d (by norm_num : (0:ℝ) ≤ 1000))
    tt (abs_nonneg _) (by positivity))
  by_contra! f
  obtain ⟨l,u,k⟩ := f
  have g1 : (toll D z:ℝ)*((E+1)/y)<1 := by rw [← mul_div_assoc,div_lt_one yp];exact k
  unfold toll at l u g1
  push_cast at l u g1
  linarith only [h,l,u,g1]

end A366724.Powers
#print axioms A366724.Powers.trilemma

