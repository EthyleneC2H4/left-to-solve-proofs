import ValeBase

/-! Scalar images of the cubic ring at simple roots. -/
namespace A366724.Vale
open Elm

def ev (r t : ℤ) (a : Elm ℤ) := a.x+r*a.y+t*a.z

structure Chart (d r t : ℤ) : Prop where
  tau : d ∣ r^2-2302224-435*r-768*t
  mix : d ∣ r*t-684414672-1255*r+432*t
  aux : d ∣ t^2+768877903-890459*r+1255*t

variable {d r t : ℤ}

theorem Chart.mul (h : Chart d r t) (a b : Elm ℤ) :
    d ∣ ev r t a*ev r t b - ev r t (a*b) := by
  obtain ⟨u,f⟩ := h.tau
  obtain ⟨v,g⟩ := h.mix
  obtain ⟨w,k⟩ := h.aux
  refine ⟨u*a.y*b.y+v*(a.z*b.y+a.y*b.z)+w*a.z*b.z,?_⟩
  simp only [ev,mul_def,prod]
  linear_combination a.y*b.y*f+(a.z*b.y+a.y*b.z)*g+a.z*b.z*k

theorem Chart.square (h : Chart d r t) {a b : Elm ℤ} (z : ∃ c, a*b=c^2) :
    ∃ v : ℤ, d ∣ ev r t a*ev r t b-v^2 := by
  obtain ⟨c,y⟩ := z
  refine ⟨ev r t c,?_⟩
  rw [pow_two] at y
  have q := h.mul a b
  rw [y] at q
  rw [pow_two,← sub_sub_sub_cancel_right (ev r t a*ev r t b) (ev r t c*ev r t c) (ev r t (c*c))]
  exact dvd_sub q (h.mul c c)

theorem ev_alpha (r t u v : ℤ) : ev r t (alpha u v)=u-r*v := by
  unfold ev alpha
  ring

theorem Base.vunit (P : Base) {p : ℕ} [Fact p.Prime] (y : p ∣ P.g) :
    (P.v:ZMod p) ≠ 0 := by
  have a := (ZMod.intCast_zmod_eq_zero_iff_dvd _ p).mpr
    ((Int.ofNat_dvd.mpr y).trans P.right)
  push_cast at a
  intro k
  rw [k,mul_zero,add_zero] at a
  exact P.nonvanish k a

end A366724.Vale
#print axioms A366724.Vale.Chart.square
