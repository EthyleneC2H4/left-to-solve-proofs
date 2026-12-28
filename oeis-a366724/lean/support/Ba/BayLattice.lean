import BayContent

/-! An explicit rank-three sublattice of (u-vτ,w) with index g|w|. -/
namespace A366724.Bay
open Elm

def Member (P : Base) (a : Elm ℤ) := ∃ b c : Elm ℤ, a=P.A*b+emb P.w*c

variable {P : Base} {a b : Elm ℤ}

theorem Member.sum (u : Member P a) (v : Member P b) : Member P (a+b) := by
  obtain ⟨p,q,rfl⟩ := u
  obtain ⟨i,j,rfl⟩ := v
  exact ⟨p+i,q+j,by ring⟩

theorem Member.scale (u : Member P a) (q : Elm ℤ) : Member P (q*a) := by
  obtain ⟨p,r,rfl⟩ := u
  exact ⟨q*p,q*r,by ring⟩

theorem Member.produce (u : Member P b) :
    ∃ a, Block P a ∧ P.A*a=b^2 := by
  obtain ⟨x,y,rfl⟩ := u
  refine ⟨_,⟨x,y,rfl⟩,?_⟩
  rw [map_mul,map_ofNat]
  have h : P.A*adj P.A=(emb P.w)^2 := by rw [mul_adj,P.norm_A,map_pow]
  linear_combination y^2*h

theorem Base.cow (P : Base) : IsCoprime P.v P.w := by
  have b := P.cop.symm.pow_right (n:=3)
  rw [show P.u^3=P.w^2+(P.u^2+619256*P.u*P.v+1014078420*P.v^2)*P.v by
    rw [← P.eqn];unfold F;ring] at b
  exact b.of_add_mul_right_right.of_isCoprime_of_dvd_right (dvd_pow_self _ (by decide))

theorem Base.tau_member (P : Base) : ∃ r : ℤ, Member P (tau-emb r) := by
  obtain ⟨x,y,h⟩ := P.cow
  refine ⟨x*P.u,-emb x,emb y*tau,?_⟩
  have e := congrArg emb h
  simp only [map_one,map_mul,map_add] at e
  rw [Base.A,alpha_eq,map_mul]
  linear_combination -tau*e

theorem tau_square : (tau:Elm ℤ)^2=emb 412782+emb 215*tau+emb 48*omegaE := by
  rw [sq,emul,emul]
  ext <;> simp only [mul_def,prod,sum,add_def,emb_def,tau,omegaE] <;> ring

theorem omega_times : (tau:Elm ℤ)*omegaE=emb 19286314+emb 3343*tau-emb 214*omegaE := by
  rw [emul,emul]
  ext <;> simp only [mul_def,prod,sum,add_def,sub_def,emb_def,tau,omegaE] <;> ring

theorem Member.pair {r : ℤ} (h : Member P (tau-emb r)) :
    Member P (emb 48*omegaE-emb (r^2-215*r-412782)) := by
  have e := h.scale (tau+emb r-emb 215)
  convert e using 1
  simp only [map_sub,map_pow,map_mul]
  linear_combination -tau_square

theorem Member.linear {r : ℤ} (h : Member P (tau-emb r)) :
    Member P (emb (P.u+214*P.v)*omegaE-emb (P.v*(19286314+3343*r))) := by
  have k : Member P (P.A*omegaE) := ⟨omegaE,0,by ring⟩
  have e := k.sum (h.scale (emb (P.v*3343)))
  convert e using 1
  rw [Base.A,alpha_eq]
  simp only [map_mul,map_add]
  linear_combination emb P.v*omega_times

theorem Member.omega_member {r : ℤ} (h : Member P (tau-emb r)) :
    ∃ s : ℤ, Member P (emb (P.g:ℤ)*omegaE-emb s) := by
  let x := Int.gcdA 48 (P.u+214*P.v)
  let y := Int.gcdB 48 (P.u+214*P.v)
  have e : (P.g:ℤ)=48*x+(P.u+214*P.v)*y := Int.gcd_eq_gcd_ab _ _
  refine ⟨x*(r^2-215*r-412782)+y*(P.v*(19286314+3343*r)),?_⟩
  convert (h.pair.scale (emb x)).sum (h.linear.scale (emb y)) using 1
  simp only [e,map_add,map_mul]
  ring

def vec (P : Base) (r s x y z : ℤ) : Elm ℤ := ⟨P.w*x-r*y-s*z,y,P.g*z⟩

theorem lattice (P : Base) : ∃ r s : ℤ, ∀ x y z : ℤ, Member P (vec P r s x y z) := by
  obtain ⟨r,h⟩ := P.tau_member
  obtain ⟨s,k⟩ := h.omega_member
  refine ⟨r,s,fun x y z ↦ ?_⟩
  have a : Member P (emb P.w*emb x) := ⟨0,emb x,by ring⟩
  convert (a.sum (h.scale (emb y))).sum (k.scale (emb z)) using 1
  simp only [vec,add_def,sum,sub_def,emb_def,mul_def,prod,tau,omegaE]
  ext <;> ring

end A366724.Bay
#print axioms A366724.Bay.lattice
#print axioms A366724.Bay.Member.produce
