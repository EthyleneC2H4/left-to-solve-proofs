import KiteSum

namespace A366724.Kite
open Finset
noncomputable section
open Polynomial Orchid Rind Wisp
variable {D E K S H : ℕ} {L : ℝ} {x y : ℂ → ℂ}

def slots (d e : ℕ) := (d+1)*(e+1)
def room (d e k s h : ℕ) := (2*(slots d e*s*h)+1)^k < (h+1)^slots d e

theorem aux (u : Jet ground den K L 1 x) (v : Jet ground den K L 1 y)
    (bd : ∀ n < K, quota (((K:ℝ)+1)^(D+E+1)) L n ≤ S) (free : room D E K S H) :
    ∃ p : Poly, p ≠ 0 ∧ Myrtle.integral p ∧ Myrtle.box p H ∧ dx p ≤ D ∧ dy p ≤ E ∧
      (K:ℕ∞) ≤ analyticOrderAt (line p x y) 0 := by
  choose f a b using row (d:=D) (e:=E) u v bd
  have o : Fintype.card (Grid D E)=slots D E := by simp [Grid,slots]
  obtain ⟨c,n,h,k⟩ := Kite.choose (H:=H) b (by rwa [o])
  obtain ⟨t,r⟩ := entries c h
  obtain ⟨d,e⟩ := limits c
  refine ⟨sumPoly c,present c n,t,r,d,e,?_⟩
  apply (natCast_le_analyticOrderAt_iff_iteratedDeriv_eq_zero
    (regular _ u.reg v.reg)).mpr
  intro j l
  have w : term den (line (sumPoly c) x y) j=0 := by
    rw [Kite.read c u.reg v.reg]
    let i : Fin K := ⟨j,l⟩
    have s := k i
    have t : ∑ r, (f i r:ℂ)*c r=0 := by exact_mod_cast s
    rw [← t]
    apply sum_congr rfl
    intro r _
    rw [show term den (Kite.mono x y r) j=(f i r:ℂ) from a i r]
  have g : (den:ℂ) ≠ 0 := by exact_mod_cast (show den ≠ 0 by have := den_bounds.1;omega)
  exact (mul_eq_zero.mp w).resolve_left (pow_ne_zero j g)

theorem select (u : Jet ground den K L 1 x) (v : Jet ground den K L 1 y)
    (x₀ : x 0=0) (y₀ : y 0=0) (hp : 1 ≤ H)
    (bd : ∀ n < K, quota (((K:ℝ)+1)^(D+E+1)) L n ≤ S) (free : room D E K S H) :
    ∃ p : Poly, p ≠ 0 ∧ Rooted p ∧ Myrtle.integral p ∧ dx p ≤ D ∧ dy p ≤ E ∧
      Myrtle.box p (2^(D+E)*((E+1:ℝ)*((D+1:ℝ)*H))) ∧
      (K:ℕ∞) ≤ analyticOrderAt (line p x y) 0 := by
  obtain ⟨p,n,i,b,o,q,s⟩ := aux u v bd free
  obtain ⟨f,l,r,t,w,k,h,a⟩ := Myrtle.chosen_factor p n i (by exact_mod_cast hp) b
  refine ⟨f,l,r,t,w.trans o,k.trans q,?_,by rw [a _ _ u.reg v.reg x₀ y₀];exact s⟩
  intro j m
  apply (h j m).trans
  unfold Myrtle.size
  gcongr
  norm_num

end
end A366724.Kite
#print axioms A366724.Kite.aux
#print axioms A366724.Kite.select
