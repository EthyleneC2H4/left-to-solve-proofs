import HorizonNorm
namespace A366724.Horizon
open Polynomial
noncomputable section
namespace Chords
variable {c : Chords} {i : ℕ} {p q : Pair U}

/-- Multiplication by the conjugate line through the two points. -/
theorem Relation.dual (v : c.Relation i p q) (h : 1 ≤ i) :
    (lin-C (c.r i)*X)*q.a+con*q.b = C (c.q i)*784*X*(X-C (c.x (i+1)))*p.a ∧
    -q.a-C (c.r i)*X*q.b = C (c.q i)*784*X*(X-C (c.x (i+1)))*p.b := by
  constructor
  · apply mul_left_cancel₀ (X_sub_C_ne_zero (c.x i))
    linear_combination (lin-C (c.r i)*X)*v.a+con*v.b+C (c.q i)*p.a*c.factor h
  apply mul_left_cancel₀ (X_sub_C_ne_zero (c.x i))
  linear_combination -v.a-C (c.r i)*X*v.b+C (c.q i)*p.b*c.factor h

def mult (c : Chords) (n : ℕ) := 784*c.q n*c.q (n+1)
theorem mult_ne (h : 1 ≤ i) : c.mult i ≠ 0 :=
  mul_ne_zero (mul_ne_zero (by decide) (c.qne h)) (c.qne (by omega))

def advance (c : Chords) (j : ℕ) (p q : Pair U) :=
  (q.sub (p.scale X)).scale (C (c.mult j))

theorem translate (c : Chords) (h : 1 ≤ i) :
    C (c.q i)*784*(X-C (c.x (i+1)))=lin-C (c.r i)*X-C (c.r (i+1))*X := by
  have s := congrArg (C : ℚ →+* U) (c.step h)
  have u := congrArg (C : ℚ →+* U) (c.qx h)
  simp only [map_zero,map_add,map_mul,map_neg,map_ofNat] at s u
  unfold lin
  linear_combination X*s-784*u

theorem Relation.advance (v : c.Relation i p q) (h : 1 ≤ i) :
    c.Relation (i+1) q (c.advance i p q) := by
  obtain ⟨u,w⟩ := v.dual h
  have g := c.translate h
  constructor
  · simp only [Chords.advance,Pair.scale,Pair.sub,mult,map_mul,map_ofNat]
    linear_combination C (c.q (i+1))*(u + q.a*g)
  simp only [Chords.advance,Pair.scale,Pair.sub,mult,map_mul,map_ofNat]
  linear_combination C (c.q (i+1))*(w + q.b*g)

def top : Chords → ℕ → Pair U
  | _,0 => ⟨1,0⟩
  | _,1 => ⟨X,0⟩
  | c,2 => ⟨0,C (c.q 1)⟩
  | c,n+3 => c.advance (n+1) (top c (n+1)) (top c (n+2))

theorem top_step (c : Chords) (h : 1 ≤ i) :
    c.top (i+2)=c.advance i (c.top i) (c.top (i+1)) := by
  cases i with
  | zero => omega
  | succ j => rw [top]

theorem top_line (c : Chords) (h : 1 ≤ i) :
    c.Relation i (c.top i) (c.top (i+1)) := by
  induction i, h using Nat.le_induction with
  | base =>
    change c.Relation 1 (c.top 1) (c.top 2)
    rw [top,top]
    constructor <;> simp only [c.init,c.first,map_zero] <;> ring
  | succ i h ih =>
    rw [c.top_step h]
    exact ih.advance h

theorem top_norm (c : Chords) (h : 1 ≤ i) :
    ∃ w : ℚ, w ≠ 0 ∧ (c.top i).norm lin con=C w * X^i*(X-C (c.x i)) := by
  induction i, h using Nat.le_induction with
  | base =>
    refine ⟨1,by decide,?_⟩
    simp [top,Pair.norm,c.init,sq]
  | succ i h ih =>
    obtain ⟨w,u,e⟩ := ih
    refine ⟨c.q i^2*784*w,mul_ne_zero (mul_ne_zero (pow_ne_zero _ (c.qne h)) (by decide)) u,?_⟩
    apply mul_left_cancel₀ (X_sub_C_ne_zero (c.x i))
    rw [(c.top_line h).norm h,e,map_mul,map_mul,map_pow,map_ofNat,pow_succ]
    ring

end Chords
end
end A366724.Horizon
#print axioms A366724.Horizon.Chords.top_line
#print axioms A366724.Horizon.Chords.top_norm
