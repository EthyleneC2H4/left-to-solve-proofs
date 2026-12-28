import MoveHeight
import MoveTangent
namespace A366724.Moving

variable {a h u d w f g z m p i : ℕ}

theorem share (hp : p.Prime) (fp : 0 < f) (low : f.gcd g ≤ z) :
    f.gcd (p^i) ≤ z ∨ g.gcd (p^i) ≤ z := by
  obtain ⟨j,_,u⟩ := (Nat.dvd_prime_pow hp).mp (Nat.gcd_dvd_right f (p^i))
  obtain ⟨k,_,v⟩ := (Nat.dvd_prime_pow hp).mp (Nat.gcd_dvd_right g (p^i))
  have w := Nat.gcd_pos_of_pos_left g fp
  rcases le_total j k with l|l
  · left
    have s : f.gcd (p^i) ∣ g.gcd (p^i) := by rw [u,v];exact Nat.pow_dvd_pow p l
    exact (Nat.le_of_dvd w (Nat.dvd_gcd (Nat.gcd_dvd_left _ _)
      (s.trans (Nat.gcd_dvd_left _ _)))).trans low
  right
  have s : g.gcd (p^i) ∣ f.gcd (p^i) := by rw [u,v];exact Nat.pow_dvd_pow p l
  exact (Nat.le_of_dvd w (Nat.dvd_gcd (s.trans (Nat.gcd_dvd_left _ _))
    (Nat.gcd_dvd_left _ _))).trans low


theorem split_power (hp : p.Prime) (mp : 1 ≤ m) (fp : 0 < f) (gp : 0 < g)
    (low : f.gcd g ≤ z) (fact : f*g ∣ p^i*m) : f ≤ z*m ∨ g ≤ z*m := by
  have one {b : ℕ} (bp : 0 < b) (q : b ∣ f*g) (small : b.gcd (p^i) ≤ z) : b ≤ z*m := by
    have h : b ∣ b.gcd (p^i)*m := dvd_gcd_mul_of_dvd_mul (q.trans fact)
    exact (Nat.le_of_dvd (mul_pos (Nat.gcd_pos_of_pos_left _ bp) mp) h).trans
      (Nat.mul_le_mul_right _ small)
  exact (share (i:=i) hp fp low).imp
    (one fp (dvd_mul_right _ _)) (one gp (dvd_mul_left _ _))

structure Case (a h u d : ℕ) : Prop where
  a0 : 1 ≤ a
  h0 : 1 ≤ h
  u0 : 1 ≤ u
  d0 : 1 ≤ d
  dh : d ≤ h
  sum : u+d=2*h
  onCurve : Point a h u

namespace Case
variable (e : Case a h u d)
include e

theorem line_split {r s : ℤ} (wp : 1 ≤ w) (line : (w:ℤ)=r*h+s*u)
    (coef : 1 ≤ (r+2*s).natAbs) (hp : p.Prime) (mp : 1 ≤ m) (fact : w ∣ p^i*m) :
    let t := (r+2*s).natAbs * (C a).natAbs
    h.gcd u ≤ t*m ∨ w ≤ h.gcd u*(t*m) := by
  intro t
  let g := h.gcd u
  have gp := Nat.gcd_pos_of_pos_left u e.h0
  have gw : g ∣ w := by
    have i1 : (g:ℤ) ∣ h := by exact_mod_cast Nat.gcd_dvd_left h u
    have i2 : (g:ℤ) ∣ u := by exact_mod_cast Nat.gcd_dvd_right h u
    have z : (g:ℤ) ∣ w := by
      rw [line]
      exact dvd_add (dvd_mul_of_dvd_right i1 r) (dvd_mul_of_dvd_right i2 s)
    exact_mod_cast z
  have we : g*(w/g)=w := Nat.mul_div_cancel' gw
  have pos : 0 < w/g := Nat.div_pos (Nat.le_of_dvd wp gw) gp
  have q : g.gcd (w/g) ∣ t := by
    simpa only [Int.natAbs_mul] using line_div e.onCurve e.sum gp rfl gw line
  have z := Nat.le_of_dvd (mul_pos coef (Int.natAbs_pos.mpr (slope_size e.a0).1.ne')) q
  rcases split_power hp mp gp pos z (by rw [we];exact fact) with k|k
  · exact Or.inl k
  · exact Or.inr (we.ge.trans (Nat.mul_le_mul_left g k))

theorem two_sides :
    h ≤ (10*a)^17 * (h.gcd u)^7 ∧ (h.gcd u)^2 ≤ 82*a^3*h :=
  ⟨lower e.a0 e.h0 e.u0 (by have := e.sum;omega) e.onCurve,
    upper e.a0 e.d0 e.dh e.onCurve e.sum⟩

theorem line_bound {r s : ℤ} (wp : 1 ≤ w) (size : h ≤ 6*w)
    (line : (w:ℤ)=r*h+s*u) (coef : 1 ≤ (r+2*s).natAbs) (small : (r+2*s).natAbs ≤ 2)
    (hp : p.Prime) (mp : 1 ≤ m) (fact : w ∣ p^i*m) :
    h ≤ 10^33*a^38*m^7 := by
  have ha := e.a0
  have hh := e.h0
  obtain ⟨lo,hi⟩ := e.two_sides
  have le : (r+2*s).natAbs * (C a).natAbs*m ≤ 164*a^3*m := by
    apply Nat.mul_le_mul_right m
    exact (Nat.mul_le_mul small (slope_size ha).2).trans_eq (by ring)
  rcases e.line_split wp line coef hp mp fact with low|high
  · have t := lo.trans (Nat.mul_le_mul_left _ (Nat.pow_le_pow_left (low.trans le) 7))
    exact t.trans (by
      rw [show (10*a)^17*(164*a^3*m)^7 = (10^17*164^7)*a^38*m^7 by ring]
      exact Nat.mul_le_mul_right _ (Nat.mul_le_mul_right _ (by decide +kernel)))
  have y := size.trans (Nat.mul_le_mul_left _ (high.trans (Nat.mul_le_mul_left _ le)))
  have c := Nat.pow_le_pow_left y 2
  rw [mul_pow,mul_pow] at c
  have k := c.trans (Nat.mul_le_mul_left _ (Nat.mul_le_mul_right _ hi))
  have t : h ≤ 6^2*82*164^2*a^9*m^2 := by
    apply Nat.le_of_mul_le_mul_right _ hh
    rw [← sq]
    exact k.trans_eq (by ring)
  exact t.trans (Nat.mul_le_mul
    (Nat.mul_le_mul (by decide +kernel) (Nat.pow_le_pow_right ha (by decide)))
    (Nat.pow_le_pow_right mp (by decide)))

end Case
end A366724.Moving
#print axioms A366724.Moving.Case.line_bound
