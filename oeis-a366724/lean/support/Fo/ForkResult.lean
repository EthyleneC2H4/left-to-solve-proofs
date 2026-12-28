import ForkCompare
namespace A366724.Fork

def AP (a u v g : ℤ) := Stone.P a+Stone.P (a+g*(u+v)+g*u)=2*Stone.P (a+g*(u+v))

variable {a b u v g h : ℤ}

theorem on (f : AP a u v g) (p : 0 < g) : plane u v (Z a u v g) g=0 := by
  have q := translate a u v g
  unfold AP at f
  rw [f,sub_self,mul_zero] at q
  exact (mul_eq_zero.mp q.symm).resolve_left (neg_ne_zero.mpr p.ne')

theorem gap (up : 0 < u) (vp : 0 < v) (side : 10*v < 43*u)
    (gp : 0 < g) (k : g < h) (size : 100 ≤ u*g)
    (ap : 0 < a) (bp : 0 < b) (f : AP a u v g) (j : AP b u v h) :
    let L := (2*a+1)*h-(2*b+1)*g
    0 < L ∧ 100*u*g*L < 253*h := by
  let x := Z a u v g
  let y := Z b u v h
  let X := h*x
  let Y := g*y
  let L := (2*a+1)*h-(2*b+1)*g
  let C := coef u v X Y (g*h)
  have hp := gp.trans k
  have r : Ray u v g := ⟨up,vp,gp,side,size⟩
  have w : Ray u v h := ⟨up,vp,hp,side,size.trans (mul_le_mul_of_nonneg_left k.le up.le)⟩
  have sx : 20*v < x := start ap r (on f gp)
  have sy : 20*v < y := start bp w (on j hp)
  have px : 0 < X := mul_pos hp (by omega)
  have py : 0 < Y := mul_pos gp (by omega)
  have c : 0 < X-Y ∧ (X-Y)*C < 29*v^2*h^2*X := compare r w k sx sy (on f gp) (on j hp)
  have d : X-Y=v*L := by unfold X Y x y L Z;ring
  rw [d] at c
  have ls := pos_of_mul_pos_right c.1 vp.le
  have m : 2900*u*v*(g*h)*X < 253*C := by
    apply margin up vp px py (mul_pos gp hp)
    exact (point r w sy (on j hp)).le
  change 0 < L ∧ _
  refine ⟨ls,?_⟩
  change 100*u*g*L < 253*h
  apply lt_of_mul_lt_mul_right _ (show 0 ≤ 29*v^2*h*X by positivity)
  linarith only [mul_lt_mul_of_pos_left m c.1,c.2]

theorem spread (up : 0 < u) (vp : 0 < v) (side : 10*v < 43*u)
    (gp : 0 < g) (k : g < h) (size : 100 ≤ u*g)
    (ap : 0 < a) (bp : 0 < b) (f : AP a u v g) (j : AP b u v h) :
    100*u*g*(Int.gcd g h:ℤ) < 253*h := by
  have q := gap up vp side gp k size ap bp f j
  dsimp only at q
  have w := Int.le_of_dvd q.1 (dvd_sub
    (dvd_mul_of_dvd_right (Int.gcd_dvd_right g h) (2*a+1))
    (dvd_mul_of_dvd_right (Int.gcd_dvd_left g h) (2*b+1)))
  exact lt_of_le_of_lt (mul_le_mul_of_nonneg_left w (by positivity)) q.2

end A366724.Fork
#print axioms A366724.Fork.gap
#print axioms A366724.Fork.spread
