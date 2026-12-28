import ResidueEval

/-! A nonzero bivariate equation of smaller E-degree. -/
namespace A366724.Horizon
open Polynomial
noncomputable section

variable {p q : Pair V} {c : Chords} {m : ℕ} {t : ℚ}

theorem off_shell (v : Simple c m p) (t : ℚ) :
    Shell m (takeOff p t) (c.top (m+2)) :=
  v.skin.shift ((layer_scalar 2 _).le.trans_lt (by omega))

theorem lower_relation (u : Simple c m p) (v : Simple c (m+1) q) (zt : t ≠ 0) :
    ∃ Z : V, Z ≠ 0 ∧ Z.natDegree < m+2 ∧
      ∀ d e z : ℚ, PointOn d e z → value p d e z=t → value q d e z=0 → atDE d e Z=0 := by
  let n := m+2
  let A := takeOff p t
  let J := A.cross q
  let N := A.norm L K
  have r := off_shell u t
  obtain ⟨b,bn,j⟩ := c.top_cross (i:=n) (by unfold n;omega)
  obtain ⟨w,wn,y⟩ := c.top_norm (i:=n) (by unfold n;omega)
  have x : Layer (liftAt 2 J) (2*n) (C b*X^n) := by
    rw [← j]
    exact (r.cross v.skin).reindex (by unfold n;omega)
  have o : Layer (liftAt 2 N) (2*(n+1)) (C w*X^n*(X-C (c.x n))) := by
    rw [← y]
    exact r.norm
  have h := c.nonzero n (by unfold n;omega)
  let B := scalar (w/b)*J
  obtain ⟨R,e,f,k⟩ := divide_norm (by unfold n;omega : 1 ≤ n) wn h (scale_symbol x bn w) o
  refine ⟨N-(X-C R)*B,?_,k,?_⟩
  · intro z
    exact no_factor u.van zt (sub_eq_zero.mp z) f e h
  intro d l z on x1 x2
  have a : value A d l z=0 := value_off x1
  have jz : atDE d l J=0 := cross_zero a x2
  have nz : atDE d l N=0 := by rw [show N=A.norm L K from rfl,norm_value _ on,a,zero_mul]
  rw [map_sub,nz,map_mul,show B=scalar (w/b)*J from rfl,map_mul,jz,mul_zero,mul_zero,sub_zero]

end
end A366724.Horizon
#check @A366724.Horizon.lower_relation
#print axioms A366724.Horizon.lower_relation

