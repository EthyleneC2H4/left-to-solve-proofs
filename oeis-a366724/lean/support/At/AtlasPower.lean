import AtlasShape
namespace A366724.Atlas.Shape
variable {a g u v z W p q r t i j k l w : ℕ} (h : Shape a g u v z W)
include h

theorem convert_step (x : u ≤ 427*a^3*(48*w)) : g*(v+2*u) ≤ 10^12*a^9*w^2 := by
  have s := h.size
  have a1 := Nat.mul_le_mul s.le (show 10*(v+2*u) ≤ 63*u by omega)
  have a2 := Nat.mul_le_mul_left (66*a^3) a1
  have a3 := Nat.mul_le_mul_right (v+2*u) h.control
  have a4 := Nat.mul_le_mul_left (a^3) (Nat.pow_le_pow_left x 2)
  linarith only [a2,a3,a4,Nat.zero_le (a^9*w^2)]

theorem triad (hp : p.Prime) (hq : q.Prime) (hr : r.Prime) (wp : 0 < w)
    (d : blocks u v z ∣ p^i*q^j*r^k*(48*w)) : g*(v+2*u) ≤ 10^12*a^9*w^2 := by
  obtain ⟨f,s,t⟩ := h.pairwise
  obtain ⟨_,_,a₁,a₂⟩ := bounds h.ap h.far h.near
  rcases four hp hq hr (Nat.mul_pos (by decide) wp)
      h.up (Nat.le_add_left u v) (by omega : v+u ≤ v+2*u) h.zp f s t d with e|e|e
  · exact h.convert_step (e.trans (Nat.mul_le_mul_right _ a₂))
  · exact h.convert_step (e.trans (Nat.mul_le_mul_right _ (a₁.trans (by omega))))
  have n := Nat.mul_le_mul_right (48*w) (Nat.mul_le_mul a₂ a₁)
  have z1 : a^6 ≤ a^9 := Nat.pow_le_pow_right h.ap (by decide)
  have z2 := Nat.mul_le_mul z1 (Nat.le_self_pow (by decide : 2 ≠ 0) w)
  linarith only [h.low,e,n,z2,Nat.zero_le (a^9*w^2)]

theorem triple (hp : p.Prime) (hq : q.Prime) (hr : r.Prime) (wp : 0 < w)
    (d : W ∣ p^i*q^j*r^k*w) : g*(v+2*u) ≤ 10^12*a^9*w^2 := by
  apply h.triad (i:=i) (j:=j) (k:=k) hp hq hr wp
  exact (dvd_mul_left _ g).trans (h.joint.trans
    ((mul_dvd_mul (dvd_refl _) d).trans (dvd_of_eq (by ring))))

theorem quartet (hp : p.Prime) (hq : q.Prime) (hr : r.Prime) (ht : t.Prime) (wp : 0 < w)
    (d : W ∣ p^i*q^j*r^k*t^l*w) : g*(v+2*u) ≤ 10^82*a^38*w^7 := by
  let y := blocks u v z
  let B := g.gcd y
  have n : g*y ∣ p^i*q^j*r^k*t^l*(48*w) :=
    h.joint.trans ((mul_dvd_mul (dvd_refl _) d).trans (dvd_of_eq (by ring)))
  have q1 : B ≤ 29626476*a^3 := h.shared
  rcases le_or_gt g (B*(48*w)) with s|s
  · have z₁ := Nat.mul_le_mul_right (48*w) q1
    have z₂ := Nat.mul_le_mul_left ((10*a)^17) (Nat.pow_le_pow_left (s.trans z₁) 7)
    have z₃ : g*(v+2*u) ≤ 2*(g*(v+u)) := by linarith only [Nat.zero_le (g*v)]
    linarith only [h.high,z₂,z₃,Nat.zero_le (a^38*w^7)]
  obtain ⟨P,Q,R,I,J,K,a₁,a₂,a₃,e⟩ := shrink hp hq hr ht ((dvd_mul_right g y).trans n)
    ((dvd_mul_left y g).trans n) (by positivity) h.gp s
  have e₁ : blocks u v z ∣ P^I*Q^J*R^K*(48*(B*w)) :=
    e.trans (dvd_of_eq (by unfold B;ring))
  have bp : 0 < B := Nat.gcd_pos_of_pos_left y h.gp
  have e₂ := h.triad a₁ a₂ a₃ (Nat.mul_pos bp wp) e₁
  have e₃ := Nat.mul_le_mul_left (10^12*a^9) (Nat.pow_le_pow_left (Nat.mul_le_mul_right w q1) 2)
  have e₄ := Nat.mul_le_mul (Nat.pow_le_pow_right h.ap (by decide : 15 ≤ 38))
    (Nat.pow_le_pow_right wp (by decide : 2 ≤ 7))
  linarith only [e₂,e₃,e₄,Nat.zero_le (a^38*w^7)]

end A366724.Atlas.Shape
#print axioms A366724.Atlas.Shape.triple
#print axioms A366724.Atlas.Shape.quartet
