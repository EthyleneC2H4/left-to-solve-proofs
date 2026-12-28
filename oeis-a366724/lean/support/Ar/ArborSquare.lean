import ArborGrow

namespace A366724.Arbor
open Polynomial
noncomputable section

structure Chain (W : WeierstrassCurve ℚ) (p : ℕ → K) : Prop where
  null : p 0=0
  unit : p 1=RatFunc.X
  plus : ∀ n : ℕ, Next (base W) (p (n+1)) (p 1) (p (n+2)) (p n)

variable {W : WeierstrassCurve ℚ} [W.IsElliptic] {p : ℕ → K}

theorem Chain.degree (s : Chain W p) (n : ℕ) : size (p n)=n^2 := by
  have g : size (p 1)=1 := by rw [s.unit];simp [size]
  induction n using Nat.twoStepInduction with
  | zero => rw [s.null];simp [size]
  | one => simpa using g
  | more n h k =>
    have r := frame_step (s.plus n)
    rw [g,h,k] at r
    apply Nat.add_right_cancel (m:=n^2)
    rw [r]
    ring

open IntermediateField

abbrev canonical (R : Type) [Field R] : Algebra R (RatFunc R) := inferInstance

theorem rank_num (x : K) : Module.finrank ℚ⟮x⟯ K=size x := by
  have calc₀ {R : Type} [Field R] (t : RatFunc R) (a : Algebra R (RatFunc R))
      (h : a=canonical R) :
      let _ : Algebra R (RatFunc R) := a
      Module.finrank R⟮t⟯ (RatFunc R)=max t.num.natDegree t.denom.natDegree := by
    subst a
    exact RatFunc.finrank_eq_max_natDegree t
  exact calc₀ x (inferInstanceAs (Algebra ℚ K)) (Subsingleton.elim _ _)

theorem Chain.rank (s : Chain W p) (n : ℕ) :
    Module.finrank ℚ⟮p n⟯ K=n^2 := by
  rw [rank_num (p n)]
  exact s.degree n

end
end A366724.Arbor
#print axioms A366724.Arbor.Chain.degree
#print axioms A366724.Arbor.Chain.rank

