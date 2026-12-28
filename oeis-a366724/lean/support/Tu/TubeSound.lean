import TubeLimit
namespace A366724.Tube
open Fork

theorem coeffs {X g u a d r α : ℝ} (dp : 0 < d) (gp : 0 < g) (up : 0 < u)
    (bd : 64*g^2 ≤ d) (rd : 253*64+100*u < 6400*u*r)
    (e : 0 < X/g-α) (f : X/g-α < 253/(100*u*g^2))
    (z : a < d*α) (t : d*α < a+1) :
    0 < d*X-a*g ∧ g*(d*X-a*g) < r*d := by
  have z₀ := mul_lt_mul_of_pos_right z gp
  have t₀ := mul_lt_mul_of_pos_right t (sq_pos_of_pos gp)
  have z₁ := mul_lt_mul_of_pos_left ((lt_div_iff₀ gp).mp (sub_pos.mp e)) dp
  have w : (X/g-α)*(100*u*g^2) < 253 := (lt_div_iff₀ (by positivity)).mp f
  rw [show (X/g-α)*(100*u*g^2)=100*u*g*(X-α*g) by field_simp] at w
  refine ⟨by linarith only [z₀,z₁],?_⟩
  apply lt_of_mul_lt_mul_left _ (by positivity : 0 ≤ 6400*u)
  linarith only [mul_lt_mul_of_pos_left w dp,mul_lt_mul_of_pos_left t₀ up,
    mul_le_mul_of_nonneg_left bd up.le,mul_lt_mul_of_pos_right rd dp]

variable {u v x g a d N : ℤ} {r : ℕ}

theorem box (p : 0 < x) (h : Ray u v g) (f : AP x u v g) (z : g < N)
    (c : test u v N a d r) : close a d (2*x+1) g r := by
  have up : (0:ℝ) < u := by exact_mod_cast h.up
  have gp : (0:ℝ) < g := by exact_mod_cast h.gp
  have vp : (0:ℝ) < v := by exact_mod_cast h.vp
  obtain ⟨t,q⟩ := exists_limit up vp
  have e := approximate p h f q
  obtain ⟨b,w⟩ := interval h.up h.vp q c
  dsimp only at e
  unfold fraction at e
  push_cast at e
  have l : 64*g^2 ≤ d := (mul_le_mul_of_nonneg_left
    (pow_le_pow_left₀ h.gp.le z.le 2) (by decide : (0:ℤ) ≤ 64)).trans c.2.1
  have u₀ := coeffs (X:=2*(x:ℝ)+1) (a:=a) (d:=d) (r:=r) (α:=direction u v t)
    (by exact_mod_cast c.1) gp up (by exact_mod_cast l) (by exact_mod_cast c.2.2.1)
    e.1 e.2 b w
  unfold close
  exact_mod_cast u₀

theorem raises (t : verified u v N) (p : 0 < x) (h : Ray u v g) (a : 10000 ≤ g)
    (f : AP x u v g) : N ≤ g := by
  obtain ⟨A,D,n,c,r⟩ := t
  have l := on f h.gp
  rw [realize] at l
  have v₀ := h.vp
  have eq := (mul_eq_zero.mp l).resolve_left (by positivity)
  by_contra! e
  exact e.not_ge (r _ _ eq (box p h f e c) c.1 h.gp a)

end A366724.Tube
#print axioms A366724.Tube.raises
