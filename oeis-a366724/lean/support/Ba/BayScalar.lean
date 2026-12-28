import BayBase

/-! Scalar images of the cubic ring at simple roots. -/
namespace A366724.Bay
open Elm

def ev (r t : ℤ) (a : Elm ℤ) := a.x+r*a.y+t*a.z

structure Chart (d r t : ℤ) : Prop where
  tau : d ∣ r^2-412782-215*r-48*t
  mix : d ∣ r*t-19286314-3343*r+214*t
  aux : d ∣ t^2+143622885-386894*r+3344*t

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

theorem Base.simple (P : Base) {p : ℕ} [Fact p.Prime] (r t : ℤ)
    (s : ((r^2-412782-215*r-48*t:ℤ):ZMod p)=0)
    (u : ((3*r^2-2*r-619256:ℤ):ZMod p) ≠ 0) :
    ((ev r t P.A:ℤ):ZMod p) ≠ 0 ∨ ((ev r t (adj P.A):ℤ):ZMod p) ≠ 0 := by
  rw [Base.A,ev_alpha,adj_alpha]
  by_cases a : (P.u:ZMod p)=(r:ZMod p)*P.v
  · right
    have v : (P.v:ZMod p) ≠ 0 := by intro e;rw [e,mul_zero] at a;exact P.nonvanish e a
    simp only [ev]
    push_cast at *
    intro b
    apply mul_ne_zero u (pow_ne_zero 2 v)
    rw [a] at b
    linear_combination b+(P.v:ZMod p)^2*s
  left
  push_cast
  exact sub_ne_zero.mpr a

end A366724.Bay
#print axioms A366724.Bay.Base.simple
