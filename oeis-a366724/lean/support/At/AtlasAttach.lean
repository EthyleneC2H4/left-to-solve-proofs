import AtlasPower
import FreshProduct
import ContactCount
import SecantLimit
namespace A366724.Atlas
open Contact Secant
variable {a m d p q r t i j k l w : ℕ}

theorem bridge (e : Hit a m d) :
    Shape a (common m d) (U m d) (V m d) (Z a m d) (total a m d) := by
  obtain ⟨mu,md,_⟩ := decomp m d
  have g1 : common m d*U m d+common m d*V m d=m+d := by rw [mu,md]
  have g2 : m+d+common m d*U m d=m+d+m := by rw [mu]
  have f : (V m d:ℤ)*kval a m d=
      common m d*(2*(U m d:ℤ)^2-(V m d:ℤ)^2)*jval a m d := by
    have p := Solution.reduced e
    have x : (common m d:ℤ)*U m d=m := by exact_mod_cast mu
    have y : (common m d:ℤ)*V m d=d := by exact_mod_cast md
    linear_combination p-2*U m d*jval a m d*x+V m d*jval a m d*y
  have b : jval a m d=((m+d:ℕ):ℤ)^2+((m+d:ℕ):ℤ)*(m+d+m:ℕ)+((m+d+m:ℕ):ℤ)^2+
      (4*(a:ℤ)+2)*((m+d:ℕ)+(m+d+m:ℕ):ℤ)+(6*(a:ℤ)^2+6*a-13) := by
    unfold jval J Moving.A Moving.B
    push_cast
    rfl
  have v : kval a m d=value a-((m+d:ℕ):ℤ)*(m+d+m:ℕ)*(4*(a:ℤ)+2+(m+d:ℕ)+(m+d+m:ℕ)) := by
    unfold kval K value Moving.A Moving.C
    push_cast
    rfl
  obtain ⟨s₁,s₂⟩ := cover a m d
  obtain ⟨c,y⟩ := cross g1 g2 f v s₂
  refine ⟨e.ha,e.cp,e.up,Solution.vp e,e.primitive,?_,?_,?_,c,brace g1 g2 e.primitive f b v s₁,
    y,collision a m d,?_⟩
  · apply Nat.lt_of_mul_lt_mul_left (a:=common m d)
    rw [mul_left_comm _ 10,mul_left_comm _ 43,md,mu]
    exact e.right
  · have t := Solution.large e
    have r := Nat.le_mul_of_pos_right (3*(a+(m+d))) e.cp
    rw [mul_add,md,mul_left_comm _ 2,mu]
    omega
  · rw [mul_add,md,mu,add_comm d m]
    exact e.ordinary_lower
  rw [blocks,← mul_assoc]
  simpa only [pack,factor,one_mul] using Fresh.product e

theorem three (e : Hit a m d) (hp : p.Prime) (hq : q.Prime) (hr : r.Prime) (wp : 0 < w)
    (z : total a m d ∣ p^i*q^j*r^k*w) : m+d+m ≤ 10^12*a^9*w^2 := by
  have f := (bridge e).triple hp hq hr wp z
  rw [mul_add,(decomp m d).2.1,mul_left_comm _ 2,(decomp m d).1] at f
  omega

theorem four_power (e : Hit a m d) (hp : p.Prime) (hq : q.Prime) (hr : r.Prime) (ht : t.Prime)
    (wp : 0 < w) (z : total a m d ∣ p^i*q^j*r^k*t^l*w) :
    m+d+m ≤ 10^82*a^38*w^7 := by
  have f := (bridge e).quartet hp hq hr ht wp z
  rw [mul_add,(decomp m d).2.1,mul_left_comm _ 2,(decomp m d).1] at f
  omega

end A366724.Atlas
#print axioms A366724.Atlas.bridge
#print axioms A366724.Atlas.three
#print axioms A366724.Atlas.four_power
