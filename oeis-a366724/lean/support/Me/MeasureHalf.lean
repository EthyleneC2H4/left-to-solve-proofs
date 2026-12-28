import MeasureLine

namespace A366724.Bay.Chord
open Elm
noncomputable section

def related (x z : ℚ) : Prop := ∃ d : Elm ℚ, alpha (x+2) 1*alpha (z+2) 1=d^2
variable {x y z t : ℚ}

theorem from_class {i : ℕ} {r : ℚ} (k : Kummer x i)
    (v : rat (delta i)=alpha (z+2) 1*emb r^2) (n : r ≠ 0) : related x z := by
  obtain ⟨d,e⟩ := k
  rw [v,← mul_assoc] at e
  refine ⟨d*emb r⁻¹,?_⟩
  rw [mul_pow,← e,mul_assoc,← mul_pow,← map_mul,mul_inv_cancel₀ n,map_one,one_pow,mul_one]

theorem cancel {a b z d : Elm ℚ} (p : a=d^2) (v : a*b=z^2) (h : Nm a ≠ 0) :
    ∃ u : Elm ℚ, u^2=b := by
  let r := adj a*emb (Nm a)⁻¹
  have s : a*r=1 := by
    rw [show r=adj a*emb (Nm a)⁻¹ from rfl,← mul_assoc,mul_adj,← map_mul,mul_inv_cancel₀ h,map_one]
  refine ⟨z*d*r,?_⟩
  rw [mul_pow,mul_pow,← p,← v]
  calc
    _ = b*(a*r)^2 := by ring
    _ = b := by rw [s,one_pow,mul_one]

theorem size (p : y^2=cubic x) : Nm (alpha (x+2) 1) ≠ 0 := by
  have e : Nm (alpha (x+2) 1)=cubic x := by rw [Nm_alpha,F,cubic];ring
  rw [e,← p]
  exact pow_ne_zero 2 (nonzero p)

theorem bisect (p : y^2=cubic x) (q : t^2=cubic z) (h : x ≠ z) (a : related x z) :
    ∃ X Y, Y^2=cubic X ∧ dup (step x y z t) X := by
  obtain ⟨d,w⟩ := a
  obtain ⟨r,k⟩ := line_square p q h
  obtain ⟨u,v⟩ := cancel w k (by rw [Nm_mul];exact mul_ne_zero (size p) (size q))
  exact halve v

theorem from_zero (k : Kummer x 0) : ∃ X Y, Y^2=cubic X ∧ dup x X := by
  obtain ⟨z,e⟩ := k
  rw [show delta 0=1 from rfl,map_one,mul_one] at e
  exact halve e.symm

end
end A366724.Bay.Chord
#print axioms A366724.Bay.Chord.bisect
