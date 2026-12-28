import OrchidOrder

namespace A366724.Orchid
open Polynomial Polynomial.Bivariate
noncomputable section

open Filter
open scoped Topology

def cost (p : Poly) : ℕ := 9*dx p*dy p+4*dx p+4*dy p

theorem super {p q : Poly} (a : p ≠ 0) (b : q ≠ 0) : cost p+cost q ≤ cost (p*q) := by
  unfold cost
  rw [dx_mul a b,show dy (p*q)=dy p+dy q from natDegree_mul a b]
  nlinarith [Nat.zero_le (dx p*dy q),Nat.zero_le (dx q*dy p)]

structure Start (f g l r : Poly) (x y u v : ℂ → ℂ) 
    : Prop extends Orbit f g l r x y u v where
  sizes : Sizes f g
  x0 : x 0=0
  y0 : y 0=0
  orderX : analyticOrderAt x 0=2
  orderY : analyticOrderAt y 0=2

variable {x y u v : ℂ → ℂ} {p f g l r : Poly}

theorem base_order (s : Start f g l r x y u v) (p : Poly) (n : p ≠ 0)
    (h : dy p=0) :
    analyticOrderAt (line p x y) 0 ≤ ((2*dx p:ℕ):ℕ∞) := by
  obtain ⟨q,e⟩ : ∃ q, p=C q := ⟨_,eq_C_of_natDegree_eq_zero h⟩
  subst p
  have k : q ≠ 0 := by rintro rfl;simp at n
  rw [line_C,dx,swap_C,natDegree_map_eq_of_injective C_injective]
  exact mono_order k s.mx s.x0 s.orderX

theorem reverse_order (s : Start f g l r x y u v) (p : Poly) (n : p ≠ 0)
    (h : dx p=0) :
    analyticOrderAt (line p x y) 0 ≤ ((2*dy p:ℕ):ℕ∞) := by
  obtain ⟨q,e⟩ : ∃ q, swap p=C q := ⟨_,eq_C_of_natDegree_eq_zero h⟩
  have k : q ≠ 0 := by rintro rfl;simp [n] at e
  have eq : line p x y=line (swap p) y x := by ext1 z;rw [line,line,aevalAeval_swap]
  have d : p=q.map C := by rw [← swap_swap_apply p,e,swap_C]
  rw [eq,e,line_C,d,dy,natDegree_map_eq_of_injective C_injective]
  exact mono_order k s.my s.y0 s.orderY

theorem root_cost (s : Start f g l r x y u v) (hp : Prime p)
    (h : analyticOrderAt (line p x y) 0 ≠ ⊤) :
    analyticOrderAt (line p x y) 0 ≤ (cost p:ℕ∞) := by
  by_cases hz : line p x y 0=0
  case neg => rw [analyticOrderAt_eq_zero.mpr (Or.inr hz)];exact zero_le
  rcases Nat.eq_zero_or_pos (dy p) with b|b
  · exact (base_order s p hp.ne_zero b).trans (ENat.natCast_le_natCast.mpr (by unfold cost;omega))
  rcases Nat.eq_zero_or_pos (dx p) with a|a
  · exact (reverse_order s p hp.ne_zero a).trans (ENat.natCast_le_natCast.mpr (by unfold cost;omega))
  have no : ¬p ∣ cross p f g := by
    intro e
    exact h (analyticOrderAt_eq_top.mpr (vanish s.toOrbit ⟨s.law,hp,a,b,e⟩ hz))
  obtain ⟨t,n,d,_,_,e⟩ := cross_elim s.sizes a b hp.irreducible no
  have q := (sum_order s.toOrbit e hz).trans (mono_order n s.mx s.x0 s.orderX)
  have w := (regular p s.mx s.my).analyticOrderAt_deriv_add_one
  simp only [hz,sub_zero] at w
  rw [← w]
  apply (add_le_add_left q 1).trans
  rw [← Nat.cast_succ,ENat.natCast_le_natCast]
  unfold cost
  nlinarith [Nat.mul_pos a b]

end
end A366724.Orchid
#print axioms A366724.Orchid.super
#print axioms A366724.Orchid.base_order
#print axioms A366724.Orchid.reverse_order
#print axioms A366724.Orchid.root_cost
