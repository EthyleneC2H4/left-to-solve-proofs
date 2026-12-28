import DiaLift
namespace A366724.Diagonal
open Quartic
variable {A D L G l : ℤ}

theorem result (hd : 7 ≤ D) (ha : L < A) (hl : 0 ≤ L) (cap : L ≤ 3*D^2)
    (p : L=D+2*l) (eq : balance A D L=0)
    (gp : 0 < G) (gd : G ∣ D) (gl : G ∣ 54*l^2) : bound D L G := by
  have pd : 0 < D := by omega
  have dg := Int.le_of_dvd pd gd
  rcases le_total D (10^6) with small|big
  · left
    have a := pow_le_pow_left₀ gp.le (dg.trans small) 3
    have b := pow_le_pow_left₀ hl cap 4
    have c := mul_le_mul a b (by positivity) (by positivity)
    linarith only [c,show 0 ≤ D^8 by positivity]
  rcases le_total L (25*D) with near|far
  · left
    have a := pow_le_pow_left₀ gp.le dg 3
    have b := pow_le_pow_left₀ hl near 4
    have c := mul_le_mul a b (by positivity) (by positivity)
    have d := mul_le_mul_of_nonneg_right hd (show 0 ≤ D^7 by positivity)
    linarith only [c,d,show 0 ≤ D^7 by positivity]
  exact strength big ha far p eq gp gd gl

def mixed (d l : ℕ) : Prop :=
  let g := d.gcd (54*l^2)
  g^3*(l+d+l)^4 ≤ 10^20*d^8 ∨ g^3*(l+d+l)^10 ≤ 10^15*d^16

variable {a d v : ℕ}

theorem jump (hd : 7 ≤ d) (eq : inc a (v+d) = inc (a+(v+d)) v) : mixed d v := by
  let g := d.gcd (54*v^2)
  have dg : g ∣ d := Nat.gcd_dvd_left _ _
  have gg : g ∣ 54*v^2 := Nat.gcd_dvd_right _ _
  have gp : 0 < g := Nat.gcd_pos_of_pos_left _ (by omega)
  have cap := sharp_jumps hd eq
  have f := balance_eq a (v+d) v
  rw [eq,sub_self,mul_zero] at f
  push_cast at f
  rw [add_sub_cancel_left] at f
  have z := result (G:=g) (l:=v) (by omega) (by omega) (by omega) (by exact_mod_cast cap)
    (by omega) f (by omega) (by exact_mod_cast dg) (by exact_mod_cast gg)
  unfold mixed
  dsimp only
  unfold bound at z
  exact_mod_cast z

theorem full (hd : 7 ≤ d) (mix : mixed d v) (dv : d ∣ 54*v^2) :
    (v+d+v)^4 ≤ 10^20*d^5 ∨ (v+d+v)^10 ≤ 10^15*d^13 := by
  have pos : 0 < d^3 := by positivity
  unfold mixed at mix
  rw [Nat.gcd_eq_left dv] at mix
  rcases mix with h|h
  · left
    apply Nat.le_of_mul_le_mul_left _ pos
    exact h.trans_eq (by ring)
  right
  apply Nat.le_of_mul_le_mul_left _ pos
  exact h.trans_eq (by ring)

theorem thirteen (hd : 7 ≤ d) (eq : inc a (v+d) = inc (a+(v+d)) v) (dv : d ∣ 54*v^2) :
    (v+d+v)^10 ≤ 10^50*d^13 := by
  rcases full hd (jump hd eq) dv with l|r
  · have q := Nat.pow_le_pow_left l 5
    by_contra! bad
    have y := Nat.pow_lt_pow_left bad (by decide : 2 ≠ 0)
    have t := Nat.pow_le_pow_right (show 1 ≤ d by omega) (show 25 ≤ 26 by decide)
    rw [← pow_mul,mul_pow,← pow_mul,← pow_mul] at q
    rw [mul_pow,← pow_mul,← pow_mul,← pow_mul] at y
    exact y.not_ge (q.trans (Nat.mul_le_mul_left _ t))
  exact r.trans (Nat.mul_le_mul_right _ (by decide +kernel))

end A366724.Diagonal
#check @A366724.Diagonal.thirteen
#print axioms A366724.Diagonal.jump
#print axioms A366724.Diagonal.thirteen
