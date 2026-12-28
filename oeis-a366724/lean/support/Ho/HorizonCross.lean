import HorizonRec

/-! Leading symbols of the two elimination equations. -/
namespace A366724.Horizon
open Polynomial
noncomputable section

def Pair.cross {R : Type} [CommRing R] (p q : Pair R) := p.a*q.b-q.a*p.b

namespace Chords
variable (c : Chords) {i : ℕ}

theorem top_cross (h : 1 ≤ i) :
    ∃ w : ℚ, w ≠ 0 ∧ (c.top i).cross (c.top (i+1))=C w * X^i := by
  induction i, h using Nat.le_induction with
  | base =>
    refine ⟨c.q 1,c.qne le_rfl,?_⟩
    change (c.top 1).cross (c.top 2)=_
    rw [top,top]
    unfold Pair.cross
    ring
  | succ i h ih =>
    obtain ⟨w,n,u⟩ := ih
    refine ⟨c.mult i*w,mul_ne_zero (mult_ne h) n,?_⟩
    rw [c.top_step h,map_mul,pow_succ,← mul_assoc, mul_assoc (C (c.mult i)),← u]
    unfold Pair.cross advance Pair.sub Pair.scale
    ring

theorem a_zero (h : 1 ≤ i) : (c.top i).a.coeff 0 = 0 := by
  induction i,h using Nat.le_induction with
  | base => simp [top]
  | succ i h ih =>
    by_cases r : 2 ≤ i
    · obtain ⟨j,e⟩ := Nat.exists_eq_add_of_le (show 1 ≤ i from h)
      have w : 1 ≤ j := by omega
      rw [show i+1=j+2 by omega,c.top_step w]
      simp only [advance,Pair.sub,Pair.scale,coeff_C_mul,coeff_sub,coeff_X_mul_zero]
      rw [show j+1=i by omega,ih,sub_zero,mul_zero]
    rw [show i+1=2 by omega,top]
    simp

def startB (j : ℕ) := (c.top j).b.coeff 0

theorem recur (h : 1 ≤ i) : c.startB (i+2)=c.mult i*c.startB (i+1) := by
  simp [startB,c.top_step h,advance,Pair.scale,Pair.sub]

theorem norm_ratio (h : 1 ≤ i) :
    ∃ w : ℚ, w ≠ 0 ∧ (c.top (i+1)).norm lin con = C w*X^(i+1)*(X-C (c.x (i+1))) ∧
      -(w*c.x (i+1))=1568*c.startB (i+1) := by
  induction i,h using Nat.le_induction with
  | base =>
    refine ⟨784*(c.q 1)^2,mul_ne_zero (by decide) (pow_ne_zero 2 (c.qne le_rfl)),?_,?_⟩
    · rw [show 1+1=2 by rfl,top]
      simp only [Pair.norm,con,c.start,map_mul,map_pow,map_ofNat]
      have t : C (-19041/784:ℚ)*784=(-19041:U) := by
        rw [← map_ofNat (C : ℚ →+* U) 784,← map_mul]
        norm_num [map_ofNat]
      linear_combination (C (c.q 1))^2*X^2*t
    simp [startB,top,c.initial,c.start]
    norm_num
  | succ i h ih =>
    obtain ⟨w,n,u,v⟩ := ih
    refine ⟨c.q (i+1)^2*784*w,mul_ne_zero (mul_ne_zero (pow_ne_zero _ (c.qne (by omega))) (by decide)) n,?_,?_⟩
    · apply mul_left_cancel₀ (X_sub_C_ne_zero (c.x (i+1)))
      rw [(c.top_line (show 1 ≤ i+1 by omega)).norm (by omega),u,map_mul,map_mul,map_pow,map_ofNat,
        pow_succ _ (i+1)]
      ring
    rw [c.recur h,mult]
    have g : c.q i*(w*c.x (i+1))= -2*w := by
      linear_combination w*c.qx h
    linear_combination -784*c.q (i+1)*w*c.qx (show 1 ≤ i+1 by omega) +
      784*c.q (i+1)*g + 784*c.q (i+1)*c.q i*v

theorem start_ne (h : 2 ≤ i) : c.startB i ≠ 0 := by
  have e : i=i-1+1 := by omega
  obtain ⟨w,n,_,t⟩ := c.norm_ratio (i:=i-1) (by omega)
  rw [← e] at t
  intro z
  exact neg_ne_zero.mpr (mul_ne_zero n (c.nonzero _ h)) (by rw [t,z,mul_zero])

end Chords
end
end A366724.Horizon
#print axioms A366724.Horizon.Chords.top_cross
#print axioms A366724.Horizon.Chords.norm_ratio
