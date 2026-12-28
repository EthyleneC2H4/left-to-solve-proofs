import ValeRoots

namespace A366724.Vale.Sky
open Elm
noncomputable section

variable (e : Sky)

def a (p : Elm ℤ) : ℝ := p.x+e.t*p.y+e.u*p.z
def b (p : Elm ℤ) : ℝ := p.x+e.r*p.y+e.v*p.z
def c (p : Elm ℤ) : ℝ := e.s*p.y+e.w*p.z
def mag (p : Elm ℤ) : ℝ := (e.b p)^2+(e.c p)^2

theorem root : e.t^3-3*e.t^2-3453984*e.t-526625028864=0 := by simpa [F] using e.cubic

theorem mult_a (p q : Elm ℤ) : e.a (p*q)=e.a p*e.a q := by
  have t : 2302224+435*e.t+768*e.u=e.t^2 := by unfold u;ring
  have l : 684414672+1255*e.t-432*e.u=e.t*e.u := by
    unfold u
    linear_combination -e.root/768
  have h : -768877903+890459*e.t-1255*e.u=e.u^2 := by
    unfold u
    linear_combination -(e.t-867)*e.root/589824
  simp only [a,mul_def,prod]
  push_cast
  linear_combination (p.y:ℝ)*q.y*t+((p.y:ℝ)*q.z+p.z*(q.y:ℝ))*l+(p.z:ℝ)*q.z*h

theorem mult_b (p q : Elm ℤ) : e.b (p*q)=e.b p*e.b q-e.c p*e.c q := by
  have t : 2302224+435*e.r+768*e.v=e.r^2-e.s^2 := by
    unfold v u r
    linear_combination e.quad/4
  have l : 684414672+1255*e.r-432*e.v=e.r*e.v-e.s*e.w := by
    unfold v u w r
    linear_combination -(e.t+432)*e.quad/3072-e.root/768
  have h : -768877903+890459*e.r-1255*e.v=e.v^2-e.w^2 := by
    unfold v u w r
    linear_combination (e.t+432)^2*e.quad/2359296+(e.t+1731)*e.root/1179648
  simp only [b,c,mul_def,prod]
  push_cast
  linear_combination (p.y:ℝ)*q.y*t+((p.y:ℝ)*q.z+p.z*(q.y:ℝ))*l+(p.z:ℝ)*q.z*h

theorem mult_c (p q : Elm ℤ) : e.c (p*q)=e.b p*e.c q+e.c p*e.b q := by
  have t : 435*e.s+768*e.w=2*e.r*e.s := by unfold w r;ring
  have l : 1255*e.s-432*e.w=e.r*e.w+e.s*e.v := by unfold v u w r;ring
  have h : 890459*e.s-1255*e.w=2*e.v*e.w := by
    unfold v u w
    linear_combination -e.s*e.root/589824
  simp only [b,c,mul_def,prod]
  push_cast
  linear_combination (p.y:ℝ)*q.y*t+((p.y:ℝ)*q.z+p.z*(q.y:ℝ))*l+(p.z:ℝ)*q.z*h

theorem mag_mul (p q : Elm ℤ) : e.mag (p*q)=e.mag p*e.mag q := by
  unfold mag
  rw [mult_b,mult_c]
  ring

theorem original (P : Base) : e.a P.A*e.mag P.A=(P.w:ℝ)^2 := by
  have h := congrArg (Int.castRingHom ℝ) P.eqn
  simp only [F,Int.coe_castRingHom,map_sub,map_mul,map_pow,map_ofNat] at h
  simp only [mag,a,b,c,Base.A,alpha,v,w,u,r]
  push_cast
  linear_combination h - (P.v:ℝ)^2*(-(P.u:ℝ)+P.v*e.t)*e.quad/4 - (P.v:ℝ)^3*e.root

theorem alpha_positive (P : Base) : 0 < e.a P.A ∧ 0 < e.mag P.A := by
  have y : 0 < (P.w:ℝ) := by exact_mod_cast P.wp
  have z : 0 < e.a P.A*e.mag P.A := by rw [original];positivity
  have k : 0 ≤ e.mag P.A := by unfold mag;positivity
  have h := pos_of_mul_pos_left z k
  exact ⟨h,pos_of_mul_pos_right z h.le⟩

end
end A366724.Vale.Sky
#print axioms A366724.Vale.Sky.original
#print axioms A366724.Vale.Sky.mag_mul
