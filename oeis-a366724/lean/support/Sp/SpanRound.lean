import SpanColumns
namespace A366724.Beam
open Series

variable {d e k : ℕ} {p : Poly}
theorem S_pos : 0 < (S:ℝ) := by exact_mod_cast (show 0 < S by decide +kernel)
theorem T_pos : 0 < (T:ℝ) := by exact_mod_cast (show 0 < T by decide +kernel)

theorem floor_le (dp : 0 < d) (v : ℤ) (k : ℕ) :
    0 ≤ (v:ℝ)*d*S/(unit*d^k:ℝ)-coefficient d k v ∧
    (v:ℝ)*d*S/(unit*d^k:ℝ)-coefficient d k v ≤ 1 := by
  have u := unit_pos
  have a := unit_real
  have b : 0 < unit*(d:ℤ)^k := by positivity
  have c : 0 < (unit:ℝ)*d^k := by positivity
  constructor
  · apply sub_nonneg.mpr
    rw [le_div_iff₀ c]
    unfold coefficient
    exact_mod_cast Int.ediv_mul_le (v*d*S) b.ne'
  rw [sub_le_iff_le_add,add_comm,div_le_iff₀ c]
  unfold coefficient
  exact_mod_cast (Int.lt_ediv_add_one_mul_self (v*d*S) b).le

def weight : ℕ := 65536^7

theorem rounding (dp : 0 < d) (b : e ≤ 65536) (l : k+p.length ≤ 8) :
    let x := (e:ℝ)/d
    let u := val x p*(d:ℝ)*S/unit*x^k-value d e k p
    0 ≤ u ∧ u ≤ p.length*(weight:ℝ) := by
  dsimp only
  induction p generalizing k with
  | nil => simp [val,value]
  | cons v p ih =>
    rw [List.length_cons] at l
    have y := ih (k:=k+1) (by omega)
    let x := (e:ℝ)/d
    let R := (v:ℝ)*d*S/(unit*d^k:ℝ)-coefficient d k v
    have z := floor_le dp v k
    have u : (e:ℝ)^k ≤ weight := by
      exact_mod_cast ((Nat.pow_le_pow_left b k).trans
        (Nat.pow_le_pow_right (by decide) (show k ≤ 7 by omega)))
    have f : 0 ≤ R*(e:ℝ)^k := mul_nonneg z.1 (by positivity)
    have g : R*(e:ℝ)^k ≤ weight := by
      apply le_trans (mul_le_mul_of_nonneg_right z.2 (by positivity : 0 ≤ (e:ℝ)^k))
      rwa [one_mul]
    have c : (v+x*val x p)*(d:ℝ)*S/unit*x^k-(↑(coefficient d k v)*(e:ℝ)^k+value d e (k+1) p)=
        R*e^k+(val x p*d*S/unit*x^(k+1)-value d e (k+1) p) := by
      have a := unit_real
      have l0 : (e:ℝ)^k=x^k*(d:ℝ)^k := by
        rw [← mul_pow,show x*(d:ℝ)=e by unfold x;field_simp]
      rw [l0,pow_succ]
      unfold R
      field_simp
      ring
    rw [val,value,Int.cast_add,Int.cast_mul,Int.cast_pow,Int.cast_natCast,c,List.length_cons,Nat.cast_add,
      Nat.cast_one]
    exact ⟨add_nonneg f y.1,by rw [add_mul,one_mul,add_comm];exact add_le_add y.2 g⟩

end A366724.Beam
#print axioms A366724.Beam.rounding
