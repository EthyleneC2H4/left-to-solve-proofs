import SprigPeel
import Mathlib.Data.Int.LeastGreatest
import Mathlib.RingTheory.Coprime.Basic

namespace A366724.Sprig
variable {ι : Type} {u v w : ι → ℤ} {M A B a b : ℤ} {T : ℕ}

theorem reduced [Fintype ι] (init : Plane w M T u v) :
    ∃ u v A B, Plane w M T u v ∧ Peak u A ∧ Peak v B ∧ A ≤ B ∧
      ∃ i j, A*B ≤ 2*|blade u v i j| := by
  let P := fun L : ℤ ↦ ∃ u v A B, Plane w M T u v ∧ Peak u A ∧ Peak v B ∧ L=A+B
  have low : ∃ b : ℤ, ∀ z, P z → b ≤ z := by
    refine ⟨0,?_⟩
    rintro _ ⟨a,b,A,B,p,q,r,rfl⟩
    exact add_nonneg (p.positive q).le (p.flip.positive r).le
  obtain ⟨x,_,_⟩ := init.live
  obtain ⟨A₀,k⟩ := largest x u
  obtain ⟨B₀,h⟩ := largest x v
  obtain ⟨L,⟨u₁,v₁,A₁,B₁,p₁,q₁,r₁,e₁⟩,mn⟩ :=
    Int.exists_least_of_bdd low ⟨A₀+B₀,u,v,A₀,B₀,init,k,h,rfl⟩
  have ordered : ∃ u v A B, Plane w M T u v ∧ Peak u A ∧ Peak v B ∧ A ≤ B ∧ L=A+B := by
    rcases le_total A₁ B₁ with f|f
    · exact ⟨u₁,v₁,A₁,B₁,p₁,q₁,r₁,f,e₁⟩
    exact ⟨v₁,u₁,B₁,A₁,p₁.flip,r₁,q₁,f,by omega⟩
  obtain ⟨u,v,A,B,p,q,r,f,e⟩ := ordered
  refine ⟨u,v,A,B,p,q,r,f,?_⟩
  by_contra! z
  obtain ⟨v',B',p',r',c⟩ := peel p q r f z
  have y := mn (A+B') ⟨u,v',A,B',p',q,r',rfl⟩
  omega

theorem limit_coeff (hw : Peak w M) (h : ∀ i, w i=a*u i+b*v i)
    (r : Peak v B) (p : 0 < B) {i j : ι}
    (e : A*B ≤ 2*|blade u v i j|) : |a| * A ≤ 4*M := by
  have m : 0 ≤ M := (abs_nonneg _).trans (hw.bound i)
  have d : a*blade u v i j=w i*v j-w j*v i := by unfold blade;rw [h,h];ring
  have f := mul_le_mul_of_nonneg_left e (abs_nonneg a)
  rw [mul_left_comm |a| 2,← abs_mul,d] at f
  have g := abs_sub (w i*v j) (w j*v i)
  rw [abs_mul,abs_mul] at g
  have s (l k : ι) := mul_le_mul (hw.bound l) (r.bound k) (abs_nonneg _) m
  apply le_of_mul_le_mul_right _ p
  linarith only [f,g,s i j,s j i]

theorem prim (unit : ∃ i, |w i|=1) (h : ∀ i, w i=a*u i+b*v i) : IsCoprime a b := by
  obtain ⟨i,k⟩ := unit
  by_cases e : 0 ≤ w i
  · rw [abs_of_nonneg e,h] at k
    exact ⟨u i,v i,by rw [mul_comm _ a,mul_comm _ b];exact k⟩
  rw [abs_of_neg (not_le.mp e),h] at k
  exact ⟨-u i,-v i,by linear_combination k⟩

end A366724.Sprig
#print axioms A366724.Sprig.reduced
#print axioms A366724.Sprig.limit_coeff
#print axioms A366724.Sprig.prim
