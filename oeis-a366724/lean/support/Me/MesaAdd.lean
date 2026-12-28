import MesaLaw
namespace A366724.Vale.Mesa
open WeierstrassCurve WeierstrassCurve.Affine MW
noncomputable section

theorem min_den {x y : ℚ} (a : 0 ≤ x) (b : 0 ≤ y) :
    8000^4 ≤ same (1:ℚ) x y := by
  unfold same
  have q : 0 ≤ 442109952000000*1^2*x*y := by positivity
  have r : 0 ≤ 5610505125888*x^2*y^2 := by positivity
  have s : 0 ≤ 16852000923648000*1*x*y*(x+y) := by positivity
  linarith only [q,r,s]

theorem subadd (P Q : W.Point) : V (P+Q) ≤ 3*(V P+V Q) := by
  have h := (law P Q).2
  obtain ⟨a,_⟩ := sign P
  obtain ⟨c,_⟩ := sign Q
  have p := (sign (P+Q)).1
  have q := (sign (P-Q)).1
  have e : mid (V P) (V Q) ≤ 8000^4*(3*(V P+V Q)) := by
    unfold mid
    linarith only [a,c,mul_nonneg a c,
      show 0 ≤ V P*V Q*(V P+V Q) by positivity,
      show 0 ≤ (V P)^2*(V Q)^2 by positivity]
  have w := mul_le_mul_of_nonneg_left (min_den a c) (add_nonneg p q)
  linarith only [w,h,e,q]

theorem small (P : W.Point) {i d : ℕ} (v : i ≤ 2^d) :
    V (i • P) ≤ 6^d*V P := by
  induction d generalizing i with
  | zero =>
    rw [pow_zero,one_mul]
    have z : i=0 ∨ i=1 := by norm_num at v;omega
    rcases z with rfl|rfl
    · rw [zero_nsmul,null];exact (sign P).1
    rw [one_nsmul]
  | succ d ih =>
    rw [pow_succ] at v
    let a := i/2
    let b := i-a
    have p := ih (i:=a) (by unfold a;omega)
    have q := ih (i:=b) (by unfold b a;omega)
    have e := subadd (a • P) (b • P)
    rw [← add_nsmul,show a+b=i by unfold b a;omega] at e
    rw [pow_succ]
    linarith only [e,p,q]

theorem signed (P : W.Point) {i : ℤ} {d : ℕ} (z : |i| ≤ (2:ℤ)^d) :
    V (i • P) ≤ 6^d*V P := by
  have h : i.natAbs ≤ 2^d := by
    apply Int.ofNat_le.mp
    rw [Int.natCast_natAbs]
    exact_mod_cast z
  have w := small P h
  cases i with
  | ofNat n => simpa using w
  | negSucc n =>
    rw [Int.negSucc_eq,neg_zsmul,reflect,← Nat.cast_add_one,natCast_zsmul]
    simpa using w

theorem separate {R P Q T : W.Point} {i j k : ℤ} (a : |i| ≤ (2:ℤ)^1280)
    (b : |j| ≤ (2:ℤ)^1280) (c : |k| ≤ (2:ℤ)^1280)
    (u : 100*6^1280*V (times • P) < 1) (v : 100*6^1280*V (times • Q) < 1)
    (z : 100*6^1280*V (times • T) < 1)
    (w : 1 < 4*V (times • R)) : R ≠ i • P+j • Q+k • T := by
  intro t
  rw [t,nsmul_add,nsmul_add,smul_comm times i,smul_comm times j,smul_comm times k] at w
  have e := signed (times • P) a
  have f := signed (times • Q) b
  have r := signed (times • T) c
  have h := subadd (i • (times • P)) (j • (times • Q))
  have h₁ := subadd (i • (times • P)+j • (times • Q)) (k • (times • T))
  generalize (6:ℚ)^1280=g at *
  linarith only [e,f,r,h,h₁,u,v,z,w]

end
end A366724.Vale.Mesa
#print axioms A366724.Vale.Mesa.separate
