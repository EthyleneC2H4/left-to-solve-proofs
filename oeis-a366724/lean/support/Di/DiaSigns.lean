import DiaCore
namespace A366724.Diagonal

variable {D E C m G : ℤ}

theorem H_pos (hd : 0 < D) (he : 0 < E) (hp : 0 < m) (h : m ≤ 750*E^2) :
    0 < H D E m := by
  have t := mul_le_mul_of_nonneg_right h hp.le
  have v := mul_le_mul_of_nonneg_right h (sq_nonneg D)
  unfold H
  linarith only [t,v,show 0 < E*D^3 by positivity,show 0 ≤ m*E^2 by positivity,
    show 0 ≤ E^2*D^2 by positivity]

theorem H_size (hd : 0 < D) (he : 0 < E) (hm : 0 < m)
    (h : D ≤ E) (le : 100*E ≤ D^2)
    (z : D^2*m ≤ 72000*D^2*E + 2800*E^3) :
    D^2*H D E m ≤ 10^27*D^4*E^2 + 10^20*E^5 := by
  have c := mul_le_mul_of_nonneg_right z (sq_nonneg E)
  have v := mul_le_mul_of_nonneg_right le (show 0 ≤ D^2*E^2 by positivity)
  have t := mul_le_mul_of_nonneg_right h (show 0 ≤ D^4*E by positivity)
  unfold H
  linarith only [c,v,t,show 0 ≤ D^4*m by positivity,show 0 ≤ D^2*m^2 by positivity,
    show 0 ≤ D^4*E^2 by positivity,show 0 ≤ E^5 by positivity]

namespace Scale
variable (q : Scale D E C)
include q

theorem Z_pos : 0 < Z D E (M D E C) := by
  have d := q.d
  have e := q.e
  have t := H_pos (by omega : 0 < D) (by omega : 0 < E) q.M_pos q.M_simple
  rw [← main_id q.eq] at t
  exact pos_of_mul_pos_right t (by unfold K;positivity)

theorem Z_size (h : D ≤ E) :
    2*10^9*D^4*Z D E (M D E C) ≤ 10^27*D^4*E^2 + 10^20*E^5 := by
  have d := q.d
  have e := q.e
  have t := H_size (by omega : 0 < D) (by omega : 0 < E) q.M_pos h q.small q.M_size
  rw [← main_id q.eq] at t
  have k : 2*10^9*D^2 ≤ K D E := by unfold K;linarith only [e,sq_nonneg D]
  have w := mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_right k q.Z_pos.le) (sq_nonneg D)
  linarith only [w,t]

theorem small_branch (h : E ≤ D) (g : 0 < G) (dvd : G^2 ∣ M D E C) :
    G^3 ≤ 10^18*E^2 := by
  have d := q.d
  have e := q.e
  have a := Int.le_of_dvd q.M_pos dvd
  have t : E^2 ≤ D^2 := pow_le_pow_left₀ (by omega) h 2
  have b := mul_le_mul_of_nonneg_right t (show 0 ≤ E by omega)
  have v : G^2 ≤ 75000*E := by
    apply le_of_mul_le_mul_left _ (by positivity : 0 < D^2)
    linarith only [b,q.M_size,mul_le_mul_of_nonneg_left a (sq_nonneg D),
      show 0 ≤ D^2*E by positivity]
  have r : G ≤ G^2 := by nlinarith only [g]
  have j := mul_le_mul v (r.trans v) g.le (by positivity)
  linarith only [j,sq_nonneg E]

theorem alternative (g : 0 < G) (a : G ∣ D) (b : G ∣ E) (c : G ∣ C) :
    G^3 ≤ 10^18*E^2 ∨ D^4*G^3 ≤ 10^11*E^5 := by
  have d := q.d
  have m := quad_div a b c
  rcases le_total E D with h|h
  · exact Or.inl (q.small_branch h g m)
  have z := Int.le_of_dvd q.Z_pos (cubic_div a b m)
  have v := (mul_le_mul_of_nonneg_left z (by positivity : 0 ≤ 2*10^9*D^4)).trans (q.Z_size h)
  by_contra! bad
  have t := mul_lt_mul_of_pos_left bad.1 (by positivity : 0 < D^4)
  linarith only [bad.2,t,v]

end Scale
end A366724.Diagonal
#print axioms A366724.Diagonal.Scale.Z_pos
#print axioms A366724.Diagonal.Scale.alternative
