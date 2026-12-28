import BayModel

namespace A366724.Bay
open Elm
noncomputable section

abbrev rat := lift (Int.castRingHom ℚ)
def Kummer (x : ℚ) (i : ℕ) := ∃ z : Elm ℚ, alpha (x+2) 1 * rat (delta i) = z^2

theorem clear_class {P : Base} {a d t b : Elm ℤ}
    (eq : P.A*a=d^2) (r : a*t=b^2) :
    (d*b*adj a)^2=emb ((Nm a)^2)*P.A*t := by
  rw [mul_pow,mul_pow,← eq,← r,map_pow,← mul_adj]
  ring

theorem translated (P : Base) : rat P.A=emb (P.v:ℚ)*alpha (P.X+2) 1 := by
  have y : (P.v:ℚ) ≠ 0 := by exact_mod_cast P.vp.ne'
  rw [Base.A,rat,lift_alpha,emul,P.index]
  simp [alpha,mul_div_cancel₀ _ y]

theorem classes (h : Reviewed) (P : Base) : ∃ i, Kind P.g i ∧ Kummer P.X i := by
  obtain ⟨a,d,e,t,i,j,b,u⟩ := base_verified h P
  obtain ⟨n,hn,f⟩ := norm_square e t
  obtain ⟨k,v⟩ := P.square
  have y : (k:ℚ) ≠ 0 := by
    have t : k ≠ 0 := by intro z;rw [z] at v;have := P.vp;nlinarith
    exact_mod_cast t
  have p : ((Nm a:ℤ):ℚ) ≠ 0 := by
    have t : Nm a ≠ 0 := by rw [f];positivity
    exact_mod_cast t
  have vp : (k:ℚ)^2=(P.v:ℚ) := by exact_mod_cast v.symm
  refine ⟨i,j,rat (d*b*adj a)*emb ((((Nm a:ℤ):ℚ)*k)⁻¹),?_⟩
  rw [mul_pow,← map_pow,clear_class e u,map_mul,map_mul,translated,← map_pow]
  have x : rat (emb ((Nm a)^2))=emb (((Nm a:ℤ):ℚ)^2) := by simp [rat]
  rw [x]
  have s : emb (((Nm a:ℤ):ℚ)^2)*emb (P.v:ℚ)*emb ((((Nm a:ℤ):ℚ)*k)⁻¹^2)=1 := by
    rw [← map_mul,← map_mul,← vp,show ((Nm a:ℤ):ℚ)^2*(k:ℚ)^2*(((Nm a:ℤ):ℚ)*k)⁻¹^2=1 by field_simp,map_one]
  linear_combination -(alpha (P.X+2) (1:ℚ)*rat (delta i))*s

theorem cosets (h : Reviewed) {x y : ℚ} (q : y^2=cubic x) :
    ∃ i, Kind (indexG x) i ∧ Kummer x i := by
  obtain ⟨P,k,b⟩ := model q
  have u := classes h P
  rwa [k,b] at u

theorem parity_transfer (h : Reviewed) {x y : ℚ} (q : y^2=cubic x) :
    3 ∣ indexG x ↔ 8 ∣ indexG x := by
  obtain ⟨i,k,_⟩ := cosets h q
  unfold Kind at k
  omega

end
end A366724.Bay
#print axioms A366724.Bay.cosets
#print axioms A366724.Bay.parity_transfer
