import BayCast

/-! Necessary quadratic characters evaluated at simple degree-one factors. -/
namespace A366724.Bay
open Elm
noncomputable section

variable {K : Type} [Field K] {a b : K}
def Residue (a : K) := ∃ x : K, a=x^2

theorem Residue.mul (h : Residue a) (u : Residue b) : Residue (a*b) := by
  obtain ⟨x,rfl⟩ := h
  obtain ⟨y,rfl⟩ := u
  exact ⟨x*y,(mul_pow x y 2).symm⟩

theorem Residue.cancel (z : a ≠ 0) (h : Residue a) (e : Residue (a*b)) :
    Residue b := by
  obtain ⟨x,rfl⟩ := h
  obtain ⟨y,r⟩ := e
  exact ⟨y/x,by rw [div_pow,← r,mul_div_cancel_left₀ _ z]⟩

theorem Residue.cancel_sq {x : K} (z : x ≠ 0) (e : Residue (x^2*b)) :
    Residue b := Residue.cancel (pow_ne_zero 2 z) ⟨x,rfl⟩ e

variable {p : ℕ} [Fact p.Prime] {r t : ℤ} {P : Base} {j : ℕ}
abbrev val (p : ℕ) (r t : ℤ) (a : Elm ℤ) : ZMod p := ev r t a
abbrev mark (p : ℕ) (r t : ℤ) (i : ℕ) : ZMod p := val p r t (delta i)

theorem Chart.hom (h : Chart p r t) (x y : Elm ℤ) :
    val p r t (x*y)=val p r t x*val p r t y := by
  have u := (ZMod.intCast_zmod_eq_zero_iff_dvd _ p).mpr (h.mul x y)
  rw [Int.cast_sub,Int.cast_mul,sub_eq_zero] at u
  exact u.symm

theorem Chart.evaluate {x : Elm ℤ} (h : Chart p r t) (d : Disc p) (s : Sqr x) :
    Residue (val p r t x) := by
  obtain ⟨n,k,b,e⟩ := s.cleared
  obtain ⟨m,v,z,g⟩ := clear_at x p d k e
  apply Residue.cancel_sq v
  refine ⟨val p r t z,?_⟩
  have y : val p r t (emb m)=m := by rw [emb_def];simp [val,ev]
  rw [← y,sq,sq,← h.hom,← h.hom,← h.hom,← sq,← sq,g]

theorem Matches.first (e : Matches P j) (h : Chart p r t) (d : Disc p) :
    Residue (((P.u:ZMod p)-r*P.v)*mark p r t j) := by
  have g := h.evaluate d e.2
  rw [h.hom,Base.A] at g
  have k : val p r t (alpha P.u P.v)=(P.u:ZMod p)-r*P.v := by
    unfold val
    rw [ev_alpha,Int.cast_sub,Int.cast_mul]
  rwa [k] at g

theorem Matches.at_infinity (e : Matches P j) (h : Chart p r t) (d : Disc p)
    (q : (P.v:ZMod p)=0) : Residue (mark p r t j) := by
  have g := h.evaluate d e.adjoint
  rw [h.hom,Base.A,adj_alpha] at g
  apply Residue.cancel_sq (P.nonvanish q)
  unfold mark
  unfold val ev at g ⊢
  push_cast at g ⊢
  simpa only [q,mul_zero,zero_pow (by decide : 2≠0),sub_zero,add_zero] using g

end
end A366724.Bay
#print axioms A366724.Bay.Matches.first
#print axioms A366724.Bay.Matches.at_infinity
