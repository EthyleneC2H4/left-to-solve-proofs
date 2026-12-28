import AltoLaw
namespace A366724.Bay.Alto
open WeierstrassCurve WeierstrassCurve.Affine MW
noncomputable section

theorem min_den {x y : ℚ} (a : 0 ≤ x) (b : 0 ≤ y) :
    10^12 ≤ same (1:ℚ) x y := by
  have u := sq_le_sq₀ (by norm_num : (0:ℚ) ≤ 1000000)
    (show (0:ℚ) ≤ 1000000+619248*x*y by positivity)
  have w := u.mpr (le_add_of_nonneg_right (show (0:ℚ) ≤ 619248*x*y by positivity))
  have f : 0 ≤ 4061267712*x*y*(1000*1*(x+y)+5*x*y) := by positivity
  unfold same
  linarith only [w,f]

theorem subadd (P Q : W.Point) : V (P+Q) ≤ 3*(V P+V Q) := by
  have h := (law P Q).2
  obtain ⟨a,b⟩ := sign P
  obtain ⟨c,d⟩ := sign Q
  have p := (sign (P+Q)).1
  have q := (sign (P-Q)).1
  have e : mid (V P) (V Q) ≤ 10^12*(3*(V P+V Q)) := by
    unfold mid
    linarith only [a,c,mul_le_mul_of_nonneg_right b c,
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

theorem separate {R P Q : W.Point} {i j : ℤ} (a : |i| ≤ (2:ℤ)^1280)
    (b : |j| ≤ (2:ℤ)^1280)
    (u : 100*6^1280*V (times • P) < 1) (v : 100*6^1280*V (times • Q) < 1)
    (w : 1 < 2*V (times • R)) : R ≠ i • P+j • Q := by
  intro t
  rw [t,nsmul_add,smul_comm times i,smul_comm times j] at w
  have e := signed (times • P) a
  have f := signed (times • Q) b
  have h := subadd (i • (times • P)) (j • (times • Q))
  generalize (6:ℚ)^1280=g at *
  linarith only [h,e,f,u,v,w]

end
end A366724.Bay.Alto
#print axioms A366724.Bay.Alto.signed
#print axioms A366724.Bay.Alto.separate

