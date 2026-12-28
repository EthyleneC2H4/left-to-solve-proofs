import ForkPlane
namespace A366724.Fork

def scale {R : Type} [CommRing R] (u v : R) := u^2*(u+v)^2*(2*u+v)^2

def coef {R : Type} [CommRing R] (u v a b t : R) :=
  a^2+a*b+b^2+(v^2*t)^2-12*(u*(u+v)*t)^2

section
variable {R : Type} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
  {a b c x u v t : R}

theorem three (y : 0 ≤ a) (k : 0 ≤ b) (h : 0 ≤ c) :
    27*a*b*c ≤ (a+b+c)^3 := by
  have r := mul_nonneg (sq_nonneg (a+b-2*c)) (by positivity : 0 ≤ 4*(a+b)+c)
  linarith only [r,mul_nonneg (sq_nonneg (a-b)) h]

theorem spacing (u v : R) : 14*u^3*v^3 ≤ scale u v := by
  have e : 4*scale u v - 56*u^3*v^3 = u^2*(2*v^2-8*u*v-3*u^2)^2 + 7*u^6 := by
    unfold scale
    ring
  linarith only [e,mul_nonneg (sq_nonneg u) (sq_nonneg (2*v^2-8*u*v-3*u^2)),
    show 0 ≤ u^6 by positivity]

theorem margin (m : 0 < u) (n : 0 < v) (p : 0 < a) (q : 0 < b) (w : 0 < t)
    (h : 4*scale u v*t^3 ≤ b*(b^2+(v^2*t)^2-12*(u*(u+v)*t)^2)) :
    2900*u*v*t*a < 253*coef u v a b t := by
  let c := b^2+(v^2*t)^2-12*(u*(u+v)*t)^2
  have e : 0 < c := pos_of_mul_pos_right
    (lt_of_lt_of_le (by unfold scale;positivity) h) q.le
  have g := three (sq_nonneg a) (mul_nonneg p.le q.le) e.le
  have l := mul_le_mul_of_nonneg_right (spacing u v) (pow_nonneg w.le 3)
  have m₁ : 56*u^3*v^3*t^3 ≤ b*c := by unfold c;linarith only [l,h]
  have r : (2900*u*v*t*a)^3 < (253*coef u v a b t)^3 := by
    have x := mul_le_mul_of_nonneg_left m₁ (pow_nonneg p.le 3)
    have z : 0 < u^3*v^3*t^3*a^3 := by positivity
    rw [show coef u v a b t=a^2+a*b+c by unfold c coef;ring]
    linarith only [x,g,z]
  by_contra! f
  have cp : 0 ≤ 253*coef u v a b t := by
    rw [show coef u v a b t=a^2+a*b+c by unfold c coef;ring]
    positivity
  exact r.not_ge (pow_le_pow_left₀ cp f 3)
end

theorem expanded {u v g h x : ℤ} (e : plane u v x g=0) :
    let a := h*x
    a*(a^2+(v^2*(g*h))^2-12*(M u v*(g*h))^2)=
    4*scale u v*(g*h)^3 + 29*v^2*h^2*a-192*v^3*h^3 := by
  unfold plane head M at e
  dsimp only
  unfold scale M
  linear_combination h^3*e

end A366724.Fork
#print axioms A366724.Fork.margin
#print axioms A366724.Fork.expanded
