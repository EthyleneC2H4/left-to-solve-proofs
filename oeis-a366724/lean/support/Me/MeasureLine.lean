import MeasureChord

namespace A366724.Bay.Chord
open Elm
noncomputable section

def root : Elm ℚ := tau-emb 2

theorem equation : cubic root=0 := by
  have u : (tau:Elm ℚ)^3-tau^2-emb 619256*tau-emb 1014078420=0 := by
    apply Elm.ext <;>
      simp [pow_succ,mul_def,emb_def,prod,sub_def,tau,zero_def] <;> norm_num
  rw [map_ofNat,map_ofNat] at u
  unfold cubic root
  rw [map_ofNat]
  linear_combination u

theorem adapt (x : ℚ) : alpha (x+2) 1=emb x-root := by
  rw [alpha_eq,map_add,map_one,one_mul,root];ring

variable {x y z t : ℚ}

theorem nonzero (p : y^2=cubic x) : y ≠ 0 := by
  obtain ⟨P,h,_⟩ := model p
  have v := P.eq_X
  intro w
  rw [h,← p,w,zero_pow (by decide),zero_mul,eq_comm,sq_eq_zero_iff] at v
  exact P.wp.ne' (by exact_mod_cast v)

theorem secant (p : y^2=cubic x) (q : t^2=cubic z) (h : x ≠ z) :
    2*y*((y-t)/(x-z))=(x^2+x*z+z^2+5*(x+z)-619248)+((y-t)/(x-z))^2*(x-z) := by
  have e := sub_ne_zero.mpr h
  unfold cubic at p q
  field_simp
  linear_combination p-q

theorem factor {R : Type} [CommRing R] {a b c l : R}
    (p : b^2=cubic a) (s : 2*b*l=a^2+a*c+c^2+5*(a+c)-619248+l^2*(a-c))
    (u : R) : cubic u-(b+l*(u-a))^2=(u-a)*(u-c)*(u-(l^2-a-c-5)) := by
  unfold cubic at p ⊢
  linear_combination -p-(u-a)*s

theorem line_square (p : y^2=cubic x) (q : t^2=cubic z) (h : x ≠ z) :
    ∃ r : Elm ℚ, alpha (x+2) 1*alpha (z+2) 1*alpha (step x y z t+2) 1=r^2 := by
  have u := congrArg emb p
  have v := congrArg emb (secant p q h)
  simp only [cubic,map_pow,map_mul,map_sub,map_add,map_ofNat] at u v
  have k := factor (c:=emb z) (l:=emb ((y-t)/(x-z))) u v root
  rw [equation] at k
  refine ⟨emb y+emb ((y-t)/(x-z))*(root-emb x),?_⟩
  rw [adapt,adapt,adapt,step,map_sub,map_sub,map_sub,map_pow,map_ofNat]
  linear_combination k

theorem reflected (p : y^2=cubic x) (q : t^2=cubic z) (h : x ≠ z) :
    ∃ w, w^2=cubic (step x y z t) := by
  have u := factor p (secant p q h) (step x y z t)
  refine ⟨y+(y-t)/(x-z)*(step x y z t-x),?_⟩
  rw [show step x y z t-(((y-t)/(x-z))^2-x-z-5)=0 from sub_self _,mul_zero] at u
  exact (sub_eq_zero.mp u).symm

end
end A366724.Bay.Chord
#print axioms A366724.Bay.Chord.line_square
#print axioms A366724.Bay.Chord.reflected
