import ScoreTest
namespace A366724.PellPoint
open A366724.Fiber
variable {b c : ℕ}

def axis (b c : ℕ) : ℕ := 192*b-96*c-145
def power (x : ℤ) : ℤ := x^2+x-7
def center (x : ℕ) : ℤ := 2*(x:ℤ)+1
def first (b : ℕ) := 48*center b
def second (c : ℕ) := 48*center c

theorem bound (h : Cone b c) :
    77*b < axis b c ∧ axis b c < 78*b ∧
    (axis b c:ℤ)=192*b-96*c-145 := by
  have u := h.cl
  have v := h.cr
  have w := h.bh
  dsimp only [lft,rgt,denom] at u v
  unfold M at w
  norm_num at u v w
  unfold axis
  omega

theorem even_jump (h : Candidate b c) : axis b c % 96=47 := by
  have w := (bound h.cone).2.2
  omega

theorem ellipse (h : Candidate b c) :
    power c^2 - 2 * power b^2 = axis b c := by
  have t := h.zero
  unfold Equation rhs at t
  rw [(bound h.cone).2.2]
  unfold power
  linear_combination t

theorem move (h : Candidate b c) : second c = 2*first b - 193 - axis b c := by
  unfold first second center
  rw [(bound h.cone).2.2]
  ring

theorem scaled (h : Candidate b c) :
    (second c^2-66816)^2-2*(first b^2-66816)^2=84934656*(axis b c:ℤ) := by
  have e := ellipse h
  unfold power at e
  unfold first second center
  linear_combination 84934656*e

theorem line_eq (b c : ℕ) (a : Cone b c) :
    ((2*first b-193)^2-66816)^2-2*(first b^2-66816)^2 =
    84934656*(axis b c:ℤ) +
    (axis b c:ℤ)*(4*(second c)^3+6*second c^2*axis b c+
      4*second c*(axis b c:ℤ)^2+(axis b c:ℤ)^3-133632*(2*second c+axis b c))+
    84934656*Fiber.residual b c := by
  rw [(bound a).2.2]
  unfold first second center Fiber.residual rhs
  ring

end A366724.PellPoint
#print axioms A366724.PellPoint.bound
#print axioms A366724.PellPoint.ellipse
#print axioms A366724.PellPoint.scaled
#print axioms A366724.PellPoint.line_eq
