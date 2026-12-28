import SeriesValues
import Contact17Area
namespace A366724.Series
open Jet

noncomputable def F (i : Fin 4) (z : ℝ) := val (z/8) (root i)
noncomputable def L (i : Fin 4) (z : ℝ) := val (z/8) (inverse i)
noncomputable def H (i : Fin 4) (z : ℝ) := val (z/8) (half i)

structure Shape (i : Fin 4) (z : ℝ) : Prop where
  main : 1/2 ≤ F i z ∧ F i z ≤ 2
  linear : |L i z| ≤ 2
  half : |H i z| ≤ 2
  fourth : |F i z^4-(1+abscissa i*z)| ≤ 10^105*z^19
  dual : |F i z*L i z-1| ≤ 10^45*z^9
  square : |F i z^2*H i z-1| ≤ 10^55*z^3

variable {n c : ℕ} {p : Poly} {z y : ℝ}

theorem project (h : Fine y z) (r : bound n c p=true) :
    |val (z/8) p| ≤ c*z^n := by
  have z0 := h.zp
  apply le_trans (useBound (x:=z/8) (by positivity) (by linarith only [h.small]) r)
  exact mul_le_mul_of_nonneg_left
    (pow_le_pow_left₀ (by positivity) (by linarith only [z0]) n) (by positivity)

theorem shape (h : Fine y z) (i : Fin 4) : Shape i z := by
  have f := check i
  simp only [test,Bool.and_eq_true] at f
  obtain ⟨⟨⟨⟨⟨a,b⟩,c⟩,d⟩,e⟩,g⟩ := f
  have t := project h a
  have w := project h b
  have k := project h c
  have u := project h d
  have v := project h e
  have l := project h g
  simp only [adjust,leading,sum,prod,val] at t w k u v l
  push_cast at t w k u v l
  simp only [abs_le,mul_zero,add_zero,pow_one] at t w k u v l
  constructor
  · unfold F
    constructor <;> linarith only [t,h.cap,h.zp]
  · unfold L
    rw [abs_le]
    constructor <;> linarith only [w,h.cap,h.zp]
  · unfold H
    rw [abs_le]
    constructor <;> linarith only [k,h.cap,h.zp]
  · unfold F
    rw [abs_le]
    constructor <;> linarith only [u]
  · unfold F L
    rw [abs_le]
    constructor <;> linarith only [v]
  · unfold F H
    rw [abs_le]
    constructor <;> linarith only [l]

end A366724.Series
#print axioms A366724.Series.shape
