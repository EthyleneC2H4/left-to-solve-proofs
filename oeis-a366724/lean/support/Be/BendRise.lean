import BendDist
namespace A366724.Bend
variable {i t u x m n a b c d : ℕ} {r : ℝ}

noncomputable def step (t m : ℕ) : ℝ := 24*(m:ℝ)/stamp t

theorem zero_step (t m : ℕ) : 0 ≤ step t m := by unfold step;positivity

theorem climb (e : n*m ≤ t) : (n:ℝ)*step t m ≤ 1 := by
  have h : (n:ℝ)*m ≤ t := by exact_mod_cast e
  rw [step,← mul_div_assoc,div_le_iff₀ (show (0:ℝ) < stamp t by unfold stamp;positivity)]
  unfold stamp
  push_cast
  linarith only [h]

theorem relative (e : x+i*m=t) :
    (stamp x:ℝ)=stamp t*(1-i*step t m) := by
  have pos : (0:ℝ) < stamp t := by unfold stamp;positivity
  have g : (x:ℝ)+i*m=t := by exact_mod_cast e
  have eq : step t m*(stamp t:ℝ)=24*m := div_mul_cancel₀ _ pos.ne'
  have f : (stamp x:ℝ)+24*i*m=stamp t := by
    unfold stamp
    push_cast
    linarith only [g]
  linarith only [f,congrArg (fun w : ℝ ↦ w*i) eq]

theorem cubic (rp : 0 ≤ r) (small : 11*r ≤ 1)
    (a0 : (stamp a:ℝ)=stamp d*(1-3*r))
    (b0 : (stamp b:ℝ)=stamp d*(1-2*r))
    (c0 : (stamp c:ℝ)=stamp d*(1-r)) :
    15*(root d-3*root c+3*root b-root a) ≤ 8*root d*r^3 := by
  have u := (quarter_scale a d (3*r) (by positivity) (by linarith only [small]) a0).1
  have v := (quarter_scale b d (2*r) (by positivity) (by linarith only [small]) b0).2
  have w := (quarter_scale c d _ rp (by linarith only [small]) c0).1
  have z := mul_le_mul_of_nonneg_left (bend rp small) (root_nn d)
  linarith only [u,v,w,z]

theorem growth {A B C D : ℕ} (n0 : 11 ≤ n) (mn : n*m ≤ d)
    (a0 : a+3*m=d) (b0 : b+2*m=d) (c0 : c+m=d)
    (aa : root a ≤ half A ∧ half A ≤ root a+1/100)
    (bb : root b ≤ half B ∧ half B ≤ root b+1/100)
    (cc : root c ≤ half C ∧ half C ≤ root c+1/100)
    (dd : root d ≤ half D ∧ half D ≤ root d+1/100)
    (diff : A+3*C+1 ≤ D+3*B) :
    9*n^3 < 5*(D+1) := by
  let r := step d m
  have rp : 0 ≤ r := zero_step d m
  have cap : (n:ℝ)*r ≤ 1 := climb mn
  have small : 11*r ≤ 1 :=
    (mul_le_mul_of_nonneg_right (by exact_mod_cast n0 : (11:ℝ) ≤ n) rp).trans cap
  have z : a+3*m=d := a0
  have a' := relative z
  have b' := relative b0
  have c' := relative (i:=1) (show c+1*m=d by omega)
  norm_num only [Nat.cast_one,Nat.cast_ofNat,one_mul] at a' b' c'
  have f := cubic rp small a' b' c'
  have h : (A:ℝ)+3*C+1 ≤ D+3*B := by exact_mod_cast diff
  unfold half at aa bb cc dd
  have g : 9 ≤ 5*root d*r^3 := by
    linarith only [f,h,aa.1,bb.2,cc.1,dd.2]
  have y := pow_le_pow_left₀ (show 0 ≤ (n:ℝ)*r by positivity) cap 3
  have u := mul_le_mul_of_nonneg_right g (by positivity : 0 ≤ (n:ℝ)^3)
  have v := mul_le_mul_of_nonneg_left y (root_nn d)
  exact_mod_cast (show 9*(n:ℝ)^3 < 5*((D:ℝ)+1) by linarith only [u,v,dd.1])

end A366724.Bend
#print axioms A366724.Bend.cubic
#print axioms A366724.Bend.growth
