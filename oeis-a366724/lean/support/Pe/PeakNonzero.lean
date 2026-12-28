import PeakGood

/-! Nondegeneracy of the norm by a single irreducible reduction. -/
namespace A366724.Peak
open Elm

local instance fact13 : Fact (Nat.Prime 13) := ⟨by decide⟩

set_option maxHeartbeats 6000000 in
theorem field13 : ∀ a b : Fin 13,
    Nm (⟨a.val,b.val,1⟩ : Elm (ZMod 13)) ≠ 0 ∧
    Nm (⟨a.val,1,0⟩ : Elm (ZMod 13)) ≠ 0 := by decide +kernel

theorem Nm_emb {R : Type} [CommRing R] (r : R) : Nm (emb r)=r^3 := by
  simp [Nm,emb_def]

theorem zero13 (v : Elm (ZMod 13)) (h : Nm v=0) : v=0 := by
  have check (a b : ZMod 13) : Nm (⟨a,b,1⟩ : Elm (ZMod 13)) ≠ 0 ∧
      Nm (⟨a,1,0⟩ : Elm (ZMod 13)) ≠ 0 := by
    simpa only [ZMod.natCast_zmod_val] using field13 ⟨_,a.val_lt⟩ ⟨_,b.val_lt⟩
  have f (t : ZMod 13) : Nm (⟨t*v.x,t*v.y,t*v.z⟩ : Elm (ZMod 13))=0 := by
    rw [← emul,Nm_mul,h,mul_zero]
  have s : v.z=0 := by
    by_contra k
    have u := f (v.z)⁻¹
    rw [inv_mul_cancel₀ k] at u
    exact (check _ _).1 u
  have l : v.y=0 := by
    by_contra k
    have u := f (v.y)⁻¹
    rw [inv_mul_cancel₀ k,s,mul_zero] at u
    exact (check _ 0).2 u
  have y : v=emb v.x := Elm.ext rfl l s
  have p := Nm_emb v.x
  rw [← y,h] at p
  exact y.trans (by rw [eq_zero_of_pow_eq_zero p.symm,map_zero])

theorem descend13 {a : Elm ℤ} (h : Nm a=0) : ∃ b : Elm ℤ, a=emb 13*b ∧ Nm b=0 := by
  have t : reduceAt 13 a=0 := zero13 _ (by simp [reduceAt,h])
  obtain ⟨b,hb⟩ := extract t
  push_cast at hb
  rw [hb,Nm_mul,Nm_emb] at h
  exact ⟨b,hb,(mul_eq_zero.mp h).resolve_left (by decide)⟩

theorem vanishing {a : Elm ℤ} (h : Nm a=0) : a=0 := by
  by_cases q : a=0
  · exact q
  obtain ⟨b,hb,u⟩ := descend13 h
  exact hb.trans (by rw [vanishing u,mul_zero])
termination_by a.x.natAbs+a.y.natAbs+a.z.natAbs
decreasing_by
  rw [emul] at hb
  have t : b.x ≠ 0 ∨ b.y ≠ 0 ∨ b.z ≠ 0 := by
    by_contra! v
    exact q (by rw [hb,v.1,v.2.1,v.2.2,zero_def];norm_num)
  rw [hb]
  simp only [Int.natAbs_mul]
  norm_num
  omega

end A366724.Peak
#print axioms A366724.Peak.vanishing
