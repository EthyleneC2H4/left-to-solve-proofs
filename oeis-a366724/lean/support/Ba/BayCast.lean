import BayClass
import ArkValuation

/-! Specialization of a square in the rational algebra at a prime of good reduction. -/
namespace A366724.Bay
open Elm
noncomputable section

def Sqr (a : Elm ℤ) := ∃ t : Elm ℚ, rat a=t^2

variable {a b : Elm ℤ} {j : ℕ}

theorem fraction (z : Elm ℚ) :
    ∃ n : ℤ, 0 < n ∧ ∃ a : Elm ℤ, rat a=emb (n:ℚ)*z := by
  have e (x : ℚ) : (x.num:ℚ)=(x.den:ℚ)*x := by
    rw [mul_comm]
    exact ((div_eq_iff (show (x.den:ℚ) ≠ 0 by exact_mod_cast x.den_nz)).mp x.num_div_den)
  have a := z.x.den_pos
  have b := z.y.den_pos
  have c := z.z.den_pos
  refine ⟨(z.x.den:ℤ)*z.y.den*z.z.den,by positivity,
    ⟨z.x.num*z.y.den*z.z.den,(z.x.den:ℤ)*z.y.num*z.z.den,(z.x.den:ℤ)*z.y.den*z.z.num⟩,?_⟩
  rw [rat,lift_def,emul,Elm.mk.injEq]
  simp only [Int.coe_castRingHom,Int.cast_mul,Int.cast_natCast,e]
  exact ⟨by ring,by ring,by ring⟩

theorem rat_inj : Function.Injective rat := by
  intro a b h
  simp only [rat,lift_def,Elm.mk.injEq,Int.coe_castRingHom,Int.cast_inj] at h
  exact Elm.ext h.1 h.2.1 h.2.2

theorem Sqr.cleared (h : Sqr a) :
    ∃ n : ℤ, 0 < n ∧ ∃ b : Elm ℤ, emb n^2*a=b^2 := by
  obtain ⟨t,u⟩ := h
  obtain ⟨n,v,b,w⟩ := fraction t
  refine ⟨n,v,b,rat_inj ?_⟩
  rw [map_mul,map_pow,map_pow,u,w,rat,lift_emb,mul_pow]
  rfl

theorem clear_at (a : Elm ℤ) (p : ℕ) [Fact p.Prime] (D : Disc p)
    {n : ℤ} {b : Elm ℤ} (hn : 0 < n) (e : emb n^2*a=b^2) :
    ∃ m : ℤ, (m:ZMod p) ≠ 0 ∧ ∃ y : Elm ℤ, emb m^2*a=y^2 := by
  by_cases v : (n:ZMod p)=0
  · obtain ⟨j,h⟩ := (ZMod.intCast_zmod_eq_zero_iff_dvd _ p).mp v
    have k : reduceAt p b=0 := by
      apply reduced D
      rw [← map_pow,← e,map_mul,map_pow,reduceAt,lift_emb]
      simp [v]
    obtain ⟨z,q⟩ := extract k
    have pp : 1 < (p:ℤ) := by exact_mod_cast (Fact.out : p.Prime).one_lt
    have jp : 0 < j := pos_of_mul_pos_right (show 0 < (p:ℤ)*j by rwa [← h]) (by omega)
    have r : emb j^2*a=z^2 := by
      apply cancel_emb ((p:ℤ)^2) (by positivity)
      rw [h,map_mul,q,mul_pow,mul_pow,mul_assoc] at e
      rwa [map_pow]
    exact clear_at a p D jp r
  exact ⟨n,v,b,e⟩
termination_by n.toNat
decreasing_by
  have := lt_mul_of_one_lt_left jp pp
  omega

def Matches (P : Base) (j : ℕ) := Kind P.g j ∧ Sqr (P.A*delta j)

theorem choose_class (h : Reviewed) (P : Base) : ∃ i, Matches P i := by
  obtain ⟨i,u,t,g⟩ := classes h P
  obtain ⟨r,w⟩ := P.square
  refine ⟨i,u,emb (r:ℚ)*t,?_⟩
  rw [map_mul,translated,w,Int.cast_pow,map_pow,mul_pow,← g,mul_assoc]

theorem Matches.adjoint {P : Base} (h : Matches P j) :
    Sqr (adj P.A*delta j) := by
  obtain ⟨t,u⟩ := h.2
  have w : (P.w:ℚ) ≠ 0 := by exact_mod_cast P.wp.ne'
  have e : rat P.A*rat (adj P.A)=emb (P.w:ℚ)^2 := by
    rw [← map_mul,mul_adj,P.norm_A,rat,lift_emb]
    simp only [Int.coe_castRingHom,map_pow]
  have k : emb ((P.w:ℚ)⁻¹)*emb (P.w:ℚ)=1 := by rw [← map_mul, inv_mul_cancel₀ w,map_one]
  refine ⟨t*rat (adj P.A)*emb ((P.w:ℚ)⁻¹),?_⟩
  rw [mul_pow,mul_pow,← u,map_mul,map_mul]
  calc
    _ = rat (adj P.A)*rat (delta j)*(emb ((P.w:ℚ)⁻¹)*emb (P.w:ℚ))^2 := by rw [k,one_pow,mul_one]
    _ = _ := by rw [mul_pow,← e];ring

end
end A366724.Bay
#print axioms A366724.Bay.clear_at
#print axioms A366724.Bay.Matches.adjoint
