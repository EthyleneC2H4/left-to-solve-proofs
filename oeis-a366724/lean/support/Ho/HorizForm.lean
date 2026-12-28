import OMAReductions.R_oeis_a366724_R2

/-! Exact bounds for quadratic expressions on a sector in the (k,d) plane. -/
namespace A366724.Horizontal

structure Sector where
  l : ℤ
  h : ℤ
  lo : ℕ
  hi : ℕ

structure Within (q : Sector) (k d : ℤ) : Prop where
  l0 : 640 ≤ q.l
  lh : q.l < q.h
  h0 : q.h ≤ 805
  large : 599 ≤ k
  low : q.l*k ≤ 1000*d
  high : 1000*d ≤ q.h*k

structure Form where
  a : ℤ
  b : ℤ
  c : ℤ
  f : ℤ
  g : ℤ
  j : ℤ

namespace Form

def val (p : Form) (k d : ℤ) := p.a*k^2+p.b*k*d+p.c*d^2+p.f*k+p.g*d+p.j
def plus (p q : Form) : Form :=
  ⟨p.a+q.a,p.b+q.b,p.c+q.c,p.f+q.f,p.g+q.g,p.j+q.j⟩
def times (p : Form) (z : ℤ) : Form :=
  ⟨z*p.a,z*p.b,z*p.c,z*p.f,z*p.g,z*p.j⟩
def null : Form := ⟨0,0,0,0,0,0⟩

variable {k d : ℤ}
theorem val_plus (p q : Form) : (p.plus q).val k d = p.val k d+q.val k d := by
  simp only [plus,val];ring
theorem val_times (p : Form) (z : ℤ) : (p.times z).val k d = z*p.val k d := by
  simp only [times,val];ring
theorem val_null : null.val k d=0 := by simp [null,val]

def A (p : Form) (x y : ℤ) := 2000000*p.a+1000*(x+y)*p.b+2*x*y*p.c
def B (p : Form) (x y : ℤ) := 2000000*p.f+1000*(x+y)*p.g
def C (p : Form) := 2000000*p.j
def quad (p : Form) (x y k : ℤ) := p.A x y*k^2+p.B x y*k+p.C
def peak (p : Form) (x y : ℤ) :=
  let q := 717602*p.A x y
  let r := 599*p.B x y
  max q (max (q+r) (q+2*r+2*p.C))
def zone (x y : ℤ) := 34444896*x*y

variable {p : Form} {s n x y : ℤ}

theorem floor_ineq (kp : 599 ≤ k) (s0 : 0 < s) (h : s*p.peak x y < n*zone x y) :
    s*p.quad x y k < n*48*x*y*k^2 := by
  let a := 717602*p.A x y
  let b := 599*p.B x y
  have lo : a ≤ p.peak x y := le_max_left _ _
  have mid : a+b ≤ p.peak x y := (le_max_left _ _).trans (le_max_right _ _)
  have hi : a+2*b+2*p.C ≤ p.peak x y := (le_max_right _ _).trans (le_max_right _ _)
  have u := (mul_le_mul_of_nonneg_left lo s0.le).trans h.le
  have v := (mul_le_mul_of_nonneg_left mid s0.le).trans h.le
  have w := (mul_le_mul_of_nonneg_left hi s0.le).trans_lt h
  have t := mul_le_mul_of_nonneg_left u (sq_nonneg (k-599))
  have r := mul_le_mul_of_nonneg_left v (show 0 ≤ k-599 by omega)
  dsimp only [a,b,zone] at t r w
  unfold quad
  linarith only [t,r,w]

theorem blend {q : Sector} (inBox : Within q k d) (s0 : 0 < s)
    (l : s*p.peak q.l q.l < n*zone q.l q.l)
    (m : s*p.peak q.l q.h < n*zone q.l q.h)
    (u : s*p.peak q.h q.h < n*zone q.h q.h) : s*p.val k d < 24*n*d^2 := by
  let x := q.h*k-1000*d
  let y := 1000*d-q.l*k
  have a := (floor_ineq inBox.large s0 l)
  have b := (floor_ineq inBox.large s0 m)
  have c := (floor_ineq inBox.large s0 u)
  have x0 : 0 ≤ x := sub_nonneg.mpr inBox.high
  have y0 : 0 ≤ y := sub_nonneg.mpr inBox.low
  have k0 : 0 < k := by have := inBox.large;omega
  have z0 := sub_pos.mpr inBox.lh
  let h t r := 48*n*t*r*k^2-s*p.quad t r k
  have v : 0 < x^2*h q.l q.l+2*x*y*h q.l q.h+y^2*h q.h q.h := by
    have xl : 0 < h q.l q.l := by unfold h; linarith only [a]
    have xm : 0 < h q.l q.h := by unfold h; linarith only [b]
    have xu : 0 < h q.h q.h := by unfold h; linarith only [c]
    rcases x0.eq_or_lt with e|e
    · have t := mul_lt_mul_of_pos_right inBox.lh k0
      have p0 : 0 < y := by unfold x at e;unfold y;omega
      positivity
    positivity
  have id : x^2*h q.l q.l+2*x*y*h q.l q.h+y^2*h q.h q.h =
      2000000*(q.h-q.l)^2*k^2*(24*n*d^2-s*p.val k d) := by
    unfold h x y quad A B C val
    ring
  rw [id] at v
  exact sub_pos.mp (pos_of_mul_pos_right v (by positivity))

end Form
end A366724.Horizontal
#print axioms A366724.Horizontal.Form.blend
