import SpanFull
namespace A366724.Span
open A366724.Bend A366724.Ladder
variable {x v m i k K S : ℕ} {u : ℕ → ℕ} {L R F Z : ℝ}

theorem bias (lp : 0 < L) (sp : 0 ≤ Z) (h : F*F=R*R+29/4)
    (lo : L ≤ F+R) (gap : |2*L-(F+R)| ≤ 3*Z) :
    L^2 * |F-R-29/(8*L)| ≤ 12*Z := by
  have t : 0 < F+R := lp.trans_le lo
  have a : (F-R-29/(8*L))*(F+R)*(8*L) = 29*(2*L-(F+R)) := by
    field_simp
    linear_combination 8*L*h
  have b := congrArg abs a
  rw [abs_mul,abs_mul,abs_of_pos t,abs_of_pos (show 0 < 8*L by positivity),
    abs_mul,abs_of_pos (by norm_num : (0:ℝ)<29)] at b
  have g := mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left lo
    (abs_nonneg (F-R-29/(8*L)))) (show 0 ≤ 8*L by positivity)
  linarith only [g,b,gap,sp]

theorem split_bias {d : ℝ} (lp : 0 < L) (sp : 0 ≤ Z) (h : F*F=R*R+29/4)
    (lo : L ≤ F+R) (gap : |2*L-(F+R)| ≤ 3*Z) (g : 0 ≤ F-(d+1/2))
    (e : L^2*(F-(d+1/2)) ≤ 48*Z) :
    L^2 * |d-(R+29/(8*L)-1/2)| ≤ 64*Z := by
  have t := bias lp sp h lo gap
  have z := abs_sub (F-R-29/(8*L)) (F-(d+1/2))
  rw [abs_of_nonneg g,show F-R-29/(8*L)-(F-(d+1/2))=d-(R+29/(8*L)-1/2) by ring] at z
  linarith only [t,e,sp,mul_le_mul_of_nonneg_left z (sq_nonneg L)]

theorem Short.fit (a : Short v x m K S u) (hi : i ≤ v+1) :
    (K:ℝ)^2 * |(u i:ℝ)-(root (x+i*m)+29/(8*(K:ℝ))-1/2)| ≤ 64*S := by
  let t := x+i*m
  obtain ⟨lo,kp,cap,_,_,_⟩ := a.zone hi
  obtain ⟨g,h⟩ := sharp a.hv lo (a.path i hi) kp
  have k1 : (K:ℝ) ≤ 2*u i := by exact_mod_cast kp
  have k2 : (u i:ℝ) ≤ K := by exact_mod_cast cap
  have k3 : (1500:ℝ) ≤ u i := by exact_mod_cast lo
  have sp : 2 ≤ S := by nlinarith only [a.cost,a.hv]
  have s1 : (2:ℝ) ≤ S := by exact_mod_cast sp
  have s2 : (K:ℝ)+2 ≤ u i+S := by
    have l := Cross.path_mono a.path (Nat.zero_le i) hi
    exact_mod_cast (show K+2 ≤ u i+S by have := a.size;omega)
  have sq : root t*root t=midroot t := by
    rw [← sq,root,Real.sq_sqrt (Real.sqrt_nonneg _)]
    rfl
  have eq : shifted t*shifted t=root t*root t+29/4 := by rw [sq,shifted_pow]
  have z : (u i:ℝ) ≤ root t := by
    apply less4 (root_nn t)
    rw [root_pow]
    exact_mod_cast (Trio.any_box a.hv (a.path i hi)).1
  have f : root t ≤ (K:ℝ)+2 := by
    apply less4 (by positivity)
    rw [root_pow]
    exact_mod_cast ((Trio.any_box a.hv (a.path i hi)).2.le.trans (Nat.pow_le_pow_left
      (Nat.add_le_add_right cap 2) 4))
  have pos := shifted_pos t
  have h1 : root t ≤ shifted t := by nlinarith only [eq,pos,root_nn t]
  have h2 : shifted t ≤ root t+1 := by nlinarith only [eq,pos,k3,z]
  have co : (v+1:ℝ)^2 ≤ 2*S := by exact_mod_cast a.cost
  exact split_bias (L:=(K:ℝ)) (Z:=(S:ℝ)) (by linarith) (by positivity) eq
    (by linarith only [k1,z,h1]) (by rw [abs_le];constructor <;>
      linarith only [h1,h2,z,f,k2,s1,s2]) g (by linarith only [h,co])

end A366724.Span
#print axioms A366724.Span.Short.fit
