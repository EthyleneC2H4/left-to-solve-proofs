import MicaLaw
namespace A366724.Briar.Mica
open WeierstrassCurve WeierstrassCurve.Affine MW
noncomputable section

theorem min_den {x y : ℚ} (a : 0 ≤ x) (b : 0 ≤ y) :
    10000^4 ≤ same (1:ℚ) x y := by
  unfold same
  have q : 0 ≤ 25243512000000000*1^2*x*y := by positivity
  have r : 0 ≤ 15926697133503984*x^2*y^2 := by positivity
  have s : 0 ≤ 41753188496160000*1*x*y*(x+y) := by positivity
  linarith only [q,r,s]

theorem subadd (P Q : W.Point) : V (P+Q) ≤ 2*(V P+V Q) := by
  have h := (law P Q).2
  obtain ⟨a,_⟩ := sign P
  obtain ⟨c,_⟩ := sign Q
  have p := (sign (P+Q)).1
  have q := (sign (P-Q)).1
  have e : mid (V P) (V Q) ≤ 10000^4*(2*(V P+V Q)) := by
    unfold mid
    linarith only [a,c,mul_nonneg a c,
      show 0 ≤ V P*V Q*(V P+V Q) by positivity,
      show 0 ≤ (V P)^2*(V Q)^2 by positivity]
  have w := mul_le_mul_of_nonneg_left (min_den a c) (add_nonneg p q)
  linarith only [w,h,e,q]

theorem small (P : W.Point) {i d : ℕ} (v : i ≤ 2^d) :
    V (i • P) ≤ 4^d*V P := by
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
    V (i • P) ≤ 4^d*V P := by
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

theorem far_large {R P : W.Point} {i : ℤ} (a : |i| ≤ (2:ℤ)^1280)
    (u : 100*4^1280*V (times • P) < 1)
    (w : 1 < 4*V (times • R)) : R ≠ i • P := by
  intro t
  rw [t,← natCast_zsmul,← mul_zsmul,mul_comm (times:ℤ) i,mul_zsmul,natCast_zsmul] at w
  have e := signed (times • P) a
  generalize (4:ℚ)^1280=g at *
  linarith only [u,w,e]

end
end A366724.Briar.Mica
#print axioms A366724.Briar.Mica.small
#print axioms A366724.Briar.Mica.far_large
