import WeightShape
namespace A366724.Powers
variable {n : ℕ} {x y E t a b g i : ℝ}

def Track (y x E i a : ℝ) : Prop :=
  0 ≤ a ∧ 0 ≤ y^2*(i+x)-a^2 ∧ y^2*(i+x)-a^2 ≤ E

theorem shape_lane (j : Fin n) (hx : 0 ≤ x) (hy : 0 ≤ y) :
    lane y x j^2 = y^2*(2*(slot j:ℝ)^2+x) ∧ y ≤ lane y x j := by
  have u := node_bounds j
  have h := mul_nonneg hx u.1
  have sp : 1 ≤ (slot j:ℝ) := by exact_mod_cast slot_pos j
  have st : 0 < (slot j:ℝ) := by linarith
  unfold lane
  constructor
  · rw [mul_pow,mul_pow,mul_pow,basics.2.2,half_sq h]
    unfold node
    push_cast
    field_simp
  have t := le_mul_of_one_le_left hy basics.1
  have f := le_mul_of_one_le_right (hy.trans t) sp
  exact (t.trans f).trans (le_mul_of_one_le_right (hy.trans (t.trans f)) (half_range h).1)

theorem gap (hy : 1 ≤ y) (ht : y ≤ t) (e : t^2=y^2*(i+x)) (p : Track y x E i a) :
    a ≤ t ∧ (t-a)*y ≤ E ∧ t-a ≤ E := by
  obtain ⟨u,v,r⟩ := p
  have tp : 0 < t := lt_of_lt_of_le (by norm_num) (hy.trans ht)
  have z : a ≤ t := by
    by_contra! bad
    have h := pow_lt_pow_left₀ bad tp.le (by decide : 2≠0)
    linarith only [v,h,e]
  have j := mul_le_mul_of_nonneg_left (show y ≤ t+a by linarith only [u,ht]) (sub_nonneg.mpr z)
  have q : (t-a)*y ≤ E := by linarith only [e,r,j]
  exact ⟨z,q,(le_mul_of_one_le_right (sub_nonneg.mpr z) hy).trans q⟩

theorem single (j : Fin n) (hx : 0 ≤ x) (hy : 1 ≤ y)
    (p : Track y x E (2*(slot j:ℝ)^2) a) : |a-lane y x j| ≤ E/y := by
  have yp : 0 < y := by linarith
  obtain ⟨e,f⟩ := shape_lane j hx yp.le
  obtain ⟨t,q,_⟩ := gap hy f e p
  rw [abs_sub_comm,abs_of_nonneg (sub_nonneg.mpr t),le_div_iff₀ yp]
  exact q

theorem pair_cost (hx : 0 ≤ x) (ux : x ≤ 1) (hy : 1 ≤ y)
    (p : Track y x E 1 a) (q : Track y x E 4 b) :
    0 ≤ low y x*high y x-a*b ∧ low y x*high y x-a*b ≤ 5*E ∧
      -2*E ≤ a+b-3*y ∧ a+b-3*y ≤ 2*y*x := by
  have yp : 0 < y := by linarith
  obtain ⟨e,l,u,z⟩ := shape_low hx ux yp.le
  obtain ⟨e',l',u',z'⟩ := shape_high hx ux yp.le
  obtain ⟨a0,a1,a2⟩ := gap hy l e p
  obtain ⟨b0,b1,b2⟩ := gap hy (show y ≤ high y x by linarith only [l',yp]) e' q
  have f := mul_le_mul_of_nonneg_left u' (sub_nonneg.mpr a0)
  have j := mul_le_mul_of_nonneg_right (a0.trans u) (sub_nonneg.mpr b0)
  have g := mul_le_mul a0 b0 q.1 (yp.le.trans l)
  exact ⟨sub_nonneg.mpr g,by linarith only [f,j,a1,b1],
    by linarith only [l,l',a2,b2],by linarith only [a0,b0,z,z']⟩

end A366724.Powers
#print axioms A366724.Powers.single
#print axioms A366724.Powers.pair_cost
