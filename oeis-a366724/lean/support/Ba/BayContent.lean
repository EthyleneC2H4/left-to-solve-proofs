import BayNonzero
import Mathlib.RingTheory.UniqueFactorizationDomain.Nat

namespace A366724.Bay
open Elm

variable (P : Base)

theorem Base.g_w : (P.g:ℤ) ∣ P.w := by
  apply (Int.pow_dvd_pow_iff (n:=2) (by decide)).mp
  rw [← P.eqn]
  obtain ⟨x,u⟩ := P.left
  obtain ⟨y,v⟩ := P.right
  rw [show F P.u P.v = (P.u+214*P.v)^2*(P.u-429*P.v)-
        10030*48*(P.u+214*P.v)*P.v^2-386894*48^2*P.v^3 by unfold F;ring,u,v]
  exact ⟨y^2*(P.u-429*P.v)-10030*x*y*P.v^2-386894*x^2*P.v^3,by ring⟩

theorem Base.adj_right : ∃ z : Elm ℤ, adj P.A=emb (P.g:ℤ)*z := by
  obtain ⟨x,u⟩ := P.left
  obtain ⟨y,v⟩ := P.right
  refine ⟨⟨y*(P.u-215*P.v)-3343*x*P.v^2,y*P.v,x*P.v^2⟩,?_⟩
  rw [A,adj_alpha,emul,Elm.mk.injEq]
  exact ⟨by linear_combination (P.u-215*P.v)*v-3343*P.v^2*u,
    by linear_combination P.v*v,by linear_combination P.v^2*u⟩

theorem Base.shear (q : Elm ℤ) :
    (P.g:ℤ) ∣ (P.A*q).x-214*(P.A*q).y ∧ (P.g:ℤ) ∣ (P.A*q).z := by
  obtain ⟨x,u⟩ := P.left
  obtain ⟨y,v⟩ := P.right
  simp only [A,alpha,mul_def,prod]
  constructor
  · refine ⟨y*(q.x-214*q.y)-x*P.v*(6687*q.y+386894*q.z),?_⟩
    linear_combination (q.x-214*q.y)*v-P.v*(6687*q.y+386894*q.z)*u
  exact ⟨y*q.z-x*P.v*q.y,by linear_combination q.z*v-P.v*q.y*u⟩

variable {P} {q b : Elm ℤ}

theorem Block.content (h : Block P q) :
    (P.g:ℤ) ∣ q.x-214*q.y ∧ (P.g:ℤ) ∣ q.z := by
  obtain ⟨u,v,rfl⟩ := h
  obtain ⟨a,t⟩ := P.adj_right
  obtain ⟨l,e⟩ := P.g_w
  obtain ⟨⟨x,z⟩,y,w⟩ := P.shear (u^2)
  let r := emb (2*l)*u*v+a*v^2
  have k : emb (2*P.w)*u*v+adj P.A*v^2=emb (P.g:ℤ)*r := by
    unfold r
    rw [t,e,map_mul,map_mul,map_mul]
    ring
  rw [add_assoc,k,emul]
  simp only [add_def,sum]
  exact ⟨⟨x+r.x-214*r.y,by linear_combination z⟩,⟨y+r.z,by linear_combination w⟩⟩

theorem norm_square (s : P.A*q=b^2) (u : b ≠ 0) :
    ∃ z : ℕ, 0 < z ∧ Nm q=(z:ℤ)*z := by
  have e := congrArg Nm s
  rw [Nm_square,Nm_mul,P.norm_A] at e
  have y : Nm b ≠ 0 := fun h ↦ u (vanishing h)
  have d : P.w ∣ Nm b := (Int.pow_dvd_pow_iff (n:=2) (by decide)).mp ⟨_,e.symm⟩
  obtain ⟨z,r⟩ := d
  have z0 : z ≠ 0 := by intro h;rw [h,mul_zero] at r;exact y r
  refine ⟨z.natAbs,Int.natAbs_pos.mpr z0,?_⟩
  rw [Int.natCast_natAbs,← sq,sq_abs]
  apply mul_left_cancel₀ (pow_ne_zero 2 P.wp.ne')
  rw [e,r,mul_pow]

end A366724.Bay
#print axioms A366724.Bay.Block.content
#print axioms A366724.Bay.norm_square
