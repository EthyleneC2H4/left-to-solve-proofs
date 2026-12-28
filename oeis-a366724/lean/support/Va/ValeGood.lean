import ValeDerivative

/-! At primes outside the discriminant and the common factor, a square-class
representative and its adjugate cannot have content of valuation one. -/
namespace A366724.Vale
open Elm

def clearAt (p : ℕ) (a : Elm ℤ) :=
  decide (a.x%p=0 ∧ a.y%p=0 ∧ a.z%p=0)

def keeps (p : ℕ) (a : Elm ℤ) :=
  !(clearAt p a) || clearAt (p*p) a

def passes (g : ℕ) (a : Elm ℤ) (p : ℕ) :=
  decide (g%p=0) || (keeps p a && keeps p (adj a))

variable {a b t q : Elm ℤ} {p : ℕ} {u : ℤ} {P : Base}
abbrev reduceAt (p : ℕ) := lift (Int.castRingHom (ZMod p))

theorem clear_prop (p : ℕ) (a : Elm ℤ) :
    clearAt p a=true ↔ reduceAt p a=0 := by
  simp only [clearAt,decide_eq_true_eq,reduceAt,lift_def,zero_def,Elm.mk.injEq,
    Int.coe_castRingHom,ZMod.intCast_zmod_eq_zero_iff_dvd,Int.dvd_iff_emod_eq_zero]

theorem extract (h : reduceAt p a=0) : ∃ b, a=emb (p:ℤ)*b := by
  simp only [reduceAt,lift_def,zero_def,Elm.mk.injEq,Int.coe_castRingHom,
    ZMod.intCast_zmod_eq_zero_iff_dvd] at h
  obtain ⟨⟨x,hx⟩,⟨y,hy⟩,z,hz⟩ := h
  exact ⟨⟨x,y,z⟩,by rw [emul,← hx,← hy,← hz]⟩

theorem cancel_emb (u : ℤ) (v : u ≠ 0) (h : emb u*a=emb u*b) : a=b := by
  rw [emul,emul,Elm.mk.injEq] at h
  exact Elm.ext (mul_left_cancel₀ v h.1) (mul_left_cancel₀ v h.2.1) (mul_left_cancel₀ v h.2.2)

theorem scalar_clear (p : ℕ) (a : Elm ℤ) : reduceAt p (emb (p:ℤ)*a)=0 := by
  rw [map_mul,reduceAt,lift_emb]
  have h : Int.castRingHom (ZMod p) (p:ℤ)=0 := by
    change ((p:ℤ):ZMod p)=0
    rw [Int.cast_natCast,ZMod.natCast_self]
  rw [h,map_zero,zero_mul]

variable [Fact p.Prime]

theorem unit_cancel (d : t*q=emb u) (n : (u:ZMod p) ≠ 0)
    (z : reduceAt p (t*a)=0) : reduceAt p a=0 := by
  have h : reduceAt p (emb u*a)=0 := by
    rw [← d,mul_comm t q,mul_assoc,map_mul,z,mul_zero]
  rw [map_mul,reduceAt,lift_emb,emul,zero_def,Elm.mk.injEq] at h
  simp only [Int.coe_castRingHom] at h
  apply Elm.ext
  · exact (mul_eq_zero.mp h.1).resolve_left n
  · exact (mul_eq_zero.mp h.2.1).resolve_left n
  exact (mul_eq_zero.mp h.2.2).resolve_left n

theorem preserve (D : Disc p) (d : t*q=emb u) (n : (u:ZMod p) ≠ 0)
    (r : t*a=b^2) : keeps p a=true := by
  unfold keeps
  by_cases h : clearAt p a=true
  · rw [h];simp only [Bool.not_true,Bool.false_or]
    rw [clear_prop] at h ⊢
    have y : reduceAt p b=0 := reduced D (by rw [← map_pow,← r,map_mul,h,mul_zero])
    obtain ⟨f,hf⟩ := extract h
    obtain ⟨e,he⟩ := extract y
    have k : t*f=emb (p:ℤ)*e^2 := by
      apply cancel_emb (p:ℤ) (by exact_mod_cast (Fact.out : p.Prime).ne_zero)
      rw [mul_left_comm,← hf,r,he]
      ring
    obtain ⟨j,hj⟩ := extract (unit_cancel (a:=f) d n (by rw [k,scalar_clear]))
    rw [hf,hj,← mul_assoc,← map_mul,← Nat.cast_mul,scalar_clear]
  simp [h]

theorem retain (D : Disc p) (n : ((Nm t:ℤ):ZMod p) ≠ 0)
    (r : ∃ b, t*a=b^2) : keeps p a && keeps p (adj a) := by
  obtain ⟨b,r⟩ := r
  rw [Bool.and_eq_true]
  refine ⟨preserve D (mul_adj t) n r,?_⟩
  apply preserve D ((mul_comm _ _).trans (mul_adj t)) n (b:=adj b)
  rw [← adj_mul,r,sq,adj_mul,sq]

theorem linked_passes (h : Linked P a) (D : Disc p) : passes P.g a p=true := by
  rw [passes,Bool.or_eq_true,decide_eq_true_eq]
  by_cases g : p ∣ P.g
  · exact .inl (Nat.mod_eq_zero_of_dvd g)
  right
  rcases P.nonsingular D g with y|y
  · exact retain D y h.fst
  exact retain D y h.thr

end A366724.Vale
#print axioms A366724.Vale.linked_passes
