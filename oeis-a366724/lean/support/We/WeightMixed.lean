import WeightTerms
namespace A366724.Powers
variable {n : ℕ} {x y E t a b g : ℝ}

theorem pair_sq (hx : 0 ≤ x) (ux : x ≤ 1) (hy : 1 ≤ y) (_ep : 0 ≤ E)
    (p : Track y x E 1 a) (q : Track y x E 4 b) (e : g^2=(a+29)*(b+29)) :
    |g^2-(mid y x+offset)^2| ≤ 2000*(E+1+x*y) := by
  have yp : 0 < y := by linarith
  obtain ⟨l,u,t,v⟩ := pair_cost hx ux hy p q
  obtain ⟨le,lo,hi⟩ := shape_mid hx yp.le
  obtain ⟨op,oq,oe,rt2⟩ := offset_size
  have up : 2*offset*(mid y x-rt*y) ≤ 176*y*x := by
    have r := mul_le_mul oq (show mid y x-rt*y ≤ 2*y*x by linarith only [hi])
      (sub_nonneg.mpr lo) (by norm_num : (0:ℝ) ≤ 44)
    linarith only [r]
  have ot := mul_nonneg op.le (sub_nonneg.mpr lo)
  have k := congrArg (fun a : ℝ ↦ a*y) rt2
  rw [abs_le]
  constructor <;> linarith only [e,le,l,u,t,v,oe,k,up,ot,mul_nonneg hx yp.le]

theorem pair (hx : 0 ≤ x) (ux : x ≤ 1) (hy : 1 ≤ y) (ep : 0 ≤ E)
    (p : Track y x E 1 a) (q : Track y x E 4 b) (gp : 0 ≤ g)
    (e : g^2=(a+29)*(b+29)) :
    |g-(mid y x+offset)| ≤ 2000*(x+(E+1)/y) := by
  have yp : 0 < y := by linarith
  have k := pair_sq hx ux hy ep p q e
  have j := (shape_mid hx yp.le).2.1
  have ot := offset_size.1
  have l : y ≤ g+(mid y x+offset) := by
    linarith only [ot,gp,j,le_mul_of_one_le_left yp.le basics.1]
  rw [sq_sub_sq,abs_mul,abs_of_pos (yp.trans_le l)] at k
  have u := (mul_le_mul_of_nonneg_right l (abs_nonneg (g-(mid y x+offset)))).trans k
  apply le_of_mul_le_mul_right _ yp
  rw [mul_assoc,add_mul,div_mul_cancel₀ _ yp.ne']
  linarith only [u]

end A366724.Powers
#print axioms A366724.Powers.pair

