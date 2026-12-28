import VistaApprox

namespace A366724.Vista
variable {z x y b t Z e : ℤ}

theorem strip (bp : 0 < b) (s : b ≤ x) (r : x ≤ t)
    (zp : 0 ≤ z) (a : z ≤ Z) (y₀ : 4*x^3*E x y ≤ D*(116*x^2+z^4)+16*x^4)
    (q : D*(116*b^2+Z^4)+16*b^3*t < 4*b^3*(e+1)) : E x y ≤ e := by
  have d := dpos
  have xp := bp.trans_le s
  have h := mul_le_mul_of_nonneg_right y₀ (pow_nonneg bp.le 3)
  have w := mul_lt_mul_of_pos_right q (pow_pos xp 3)
  have p₁ := mul_le_mul_of_nonneg_left s (show 0 ≤ D*116*b^2*x^2 by positivity)
  have p₂ := mul_le_mul_of_nonneg_left
    (mul_le_mul (pow_le_pow_left₀ zp a 4) (pow_le_pow_left₀ bp.le s 3)
      (pow_nonneg bp.le 3) (pow_nonneg (zp.trans a) 4)) d.le
  have p₃ := mul_le_mul_of_nonneg_left r (show 0 ≤ 16*b^3*x^3 by positivity)
  suffices E x y < e+1 by omega
  apply lt_of_mul_lt_mul_left _ (show 0 ≤ 4*b^3*x^3 by positivity)
  linarith only [h,w,p₁,p₂,p₃]

structure Grid where
  b : ℤ
  t : ℤ
  a : ℤ
  p : ℤ
  c : ℤ
  d : ℤ
  k : ℤ
  j : ℤ
  lo : ℤ
  hi : ℤ

def good (Z : ℤ) (g : Grid) : Prop :=
  0 < g.b ∧ 0 < g.a ∧ 0 < g.c ∧ g.a*g.d-g.c*g.p=1 ∧
  0 ≤ g.d*D-g.c*A ∧ 0 ≤ g.a*A-g.p*D ∧
  D*(116*g.b^2+Z^4)+16*g.b^3*g.t < 4*g.b^3*(g.k+1) ∧
  (g.d*D-g.c*A)*g.t+g.c*g.k < D*(g.j+1) ∧
  D*(g.lo-1) < (g.a*A-g.p*D)*g.b-g.a*g.k ∧
  (g.a*A-g.p*D)*g.t < D*(g.hi+1)

instance (Z : ℤ) (g : Grid) : Decidable (good Z g) := by unfold good;infer_instance

theorem isolate {g : Grid} (q : good Z g) (s : g.b ≤ x) (r : x ≤ g.t)
    (lo : 1000 ≤ x) (zp : 0 ≤ z) (a : z ≤ Z) (v : x ≤ y)
    (n : y+z ≤ 2*x) (f : Q z+Q y=2*Q x) :
    ∃ i j : ℤ, 0 ≤ i ∧ i ≤ g.j ∧ g.lo ≤ j ∧ j ≤ g.hi ∧
      x=g.a*i+g.c*j ∧ y=g.p*i+g.d*j := by
  obtain ⟨bp,au,cu,h,pp,cp,w,d₁,d₂,d₃⟩ := q
  obtain ⟨a₁,a₂⟩ := frame lo zp v n f
  obtain ⟨e₀,e₁⟩ := approx (by omega) v a₁ a₂
  have bounds := strip bp s r zp a e₁ w
  let i := g.d*x-g.c*y
  let j := g.a*y-g.p*x
  have b : D*i=(g.d*D-g.c*A)*x+g.c*E x y := by unfold i E;ring
  have c : D*j=(g.a*A-g.p*D)*x-g.a*E x y := by unfold j E;ring
  have d := dpos
  refine ⟨i,j,?_,?_,?_,?_,?_,?_⟩
  · apply nonneg_of_mul_nonneg_right _ d
    rw [b]
    exact add_nonneg (mul_nonneg pp (by omega)) (mul_nonneg cu.le e₀)
  · suffices i < g.j+1 by omega
    apply lt_of_mul_lt_mul_left _ d.le
    rw [b]
    exact lt_of_le_of_lt (add_le_add (mul_le_mul_of_nonneg_left r pp)
      (mul_le_mul_of_nonneg_left bounds cu.le)) d₁
  · suffices g.lo-1 < j by omega
    apply lt_of_mul_lt_mul_left _ d.le
    rw [c]
    exact d₂.trans_le (sub_le_sub (mul_le_mul_of_nonneg_left s cp)
      (mul_le_mul_of_nonneg_left bounds au.le))
  · suffices j < g.hi+1 by omega
    apply lt_of_mul_lt_mul_left _ d.le
    rw [c]
    exact ((sub_le_self _ (mul_nonneg au.le e₀)).trans
      (mul_le_mul_of_nonneg_left r cp)).trans_lt d₃
  · unfold i j
    linear_combination -x*h
  unfold i j
  linear_combination -y*h

end A366724.Vista
#print axioms A366724.Vista.isolate

