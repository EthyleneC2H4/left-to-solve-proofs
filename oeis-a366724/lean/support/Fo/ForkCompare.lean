import ForkConstant
namespace A366724.Fork
variable {u v x y g h a b : ℤ}

theorem point (r : Ray u v g) (w : Ray u v h) (l : 20*v < y) (f : plane u v y h=0) :
    4*scale u v*(g*h)^3 <
      g*y*((g*y)^2+(v^2*(g*h))^2-12*(M u v*(g*h))^2) := by
  have p := expanded (h:=g) f
  dsimp only at p
  rw [mul_comm h g] at p
  have vp := w.vp
  have gp := r.gp
  have z : 0 < 29*y-192*v := by omega
  linarith only [p,mul_pos (show 0 < v^2*g^3 by positivity) z]

theorem compare (r : Ray u v g) (w : Ray u v h) (k : g < h)
    (a₀ : 20*v < x) (b₀ : 20*v < y) (j : plane u v x g=0) (f : plane u v y h=0) :
    let a := h*x
    let b := g*y
    let C := coef u v a b (g*h)
    0 < a-b ∧ (a-b)*C < 29*v^2*h^2*a := by
  intro a b C
  have vp := w.vp
  have up := w.up
  have gp := r.gp
  have hp := w.gp
  have ap : 20*v*h < a := by unfold a;linarith only [mul_lt_mul_of_pos_left a₀ hp]
  have bp : 20*v*g < b := by unfold b;linarith only [mul_lt_mul_of_pos_left b₀ gp]
  have az : 0 < a := lt_trans (by positivity) ap
  have bz : 0 < b := lt_trans (by positivity) bp
  have q := expanded (h:=h) j
  have s := expanded (h:=g) f
  dsimp only at q s
  rw [mul_comm h g] at s
  have u₁ : (a-b)*C=(29*v^2*h^2*a-192*v^3*h^3)-(29*v^2*g^2*b-192*v^3*g^3) := by
    unfold C coef a b
    unfold M at q s
    linear_combination q-s
  have d : 0 < C-29*v^2*g^2 := by
    have t := point r w b₀ f
    have d₀ : 0 < b^2+(v^2*(g*h))^2-12*(M u v*(g*h))^2 := by
      apply pos_of_mul_pos_right _ bz.le
      exact lt_trans (by unfold scale;positivity) t
    have aa : 20*v*g < a := (mul_lt_mul_of_pos_left k (by positivity)).trans ap
    have d₁ := pow_lt_pow_left₀ aa (by positivity) (by decide : (2:ℕ) ≠ 0)
    unfold C coef
    unfold M at d₀
    linarith only [d₀,d₁,mul_pos az bz,show 0 < v^2*g^2 by positivity]
  constructor
  · have v₁ : 0 < 29*(h+g)*a-192*v*(h^2+h*g+g^2) := by
      have p₁ := mul_lt_mul_of_pos_left ap (by positivity : 0 < h+g)
      have p₂ := mul_lt_mul_of_pos_left k (by positivity : 0 < v*g)
      linarith only [p₁,p₂,show 0 < v*h^2 by positivity,show 0 < v*g*h by positivity]
    apply pos_of_mul_pos_right _ d.le
    rw [mul_comm _ (a-b),show (a-b)*(C-29*v^2*g^2)=
      v^2*(h-g)*(29*(h+g)*a-192*v*(h^2+h*g+g^2)) by linear_combination u₁]
    exact mul_pos (by have := sub_pos.mpr k;positivity) v₁
  have high := mul_lt_mul_of_pos_left bp (by positivity : 0 < v^2*g^2)
  linarith only [u₁,high,show 0 < v^3*h^3 by positivity,show 0 < v^3*g^3 by positivity]

end A366724.Fork
#print axioms A366724.Fork.compare
