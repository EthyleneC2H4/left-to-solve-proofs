import SunWeight
namespace A366724.Sun
noncomputable section

variable {x : Signal} {s m n : ℕ} {t : ℝ}
theorem pulse_add (u v : ℕ) (t : ℝ) : pulse (u+v) t=pulse u t+t^u*pulse v t := by
  induction v with
  | zero => simp [pulse]
  | succ v ih =>
    rw [← Nat.add_assoc,pulse,pulse,ih,pow_add]
    ring

theorem pair_bound (s m : ℕ) (a : 0 ≤ t) (b : t ≤ 1) :
    t^(2*s+1)*pulse (2*m) t ≤ 2*(t^s*pulse m t) := by
  have p := sumpos a m
  have z : t^(s+1) ≤ 1 := pow_le_one₀ a b
  have y : t^m ≤ 1 := pow_le_one₀ a b
  have w : t^(s+1)*(1+t^m) ≤ 1*2 :=
    mul_le_mul z (by linarith) (by positivity) (by norm_num)
  rw [two_mul,two_mul,pulse_add,show s+s+1=s+(s+1) by omega,pow_add]
  linarith only [mul_le_mul_of_nonneg_left w (show 0 ≤ t^s*pulse m t by positivity)]

theorem upper (a : positive (wave x)) (s m n : ℕ) :
    3125^n*pick (signal x s m) n ≤ x (s+m)-x s := by
  have t := (((sample x s m).weighted n).start.const_mul (3125^n))
  apply t.bound (beat x s m) a
  intro z u v
  have p := sumpos u m
  have k := pow_le_pow_left₀ (mul_nonneg (by norm_num) (Ppos _))
    (cap (pow_nonneg u m) (pow_le_one₀ u v)) n
  rw [mul_pow,one_pow] at k
  linarith only [mul_le_mul_of_nonneg_left k (show 0 ≤ z^s*pulse m z by positivity)]

theorem lower (a : positive (wave x)) (s m n : ℕ) :
    3^n*plain (signal x (2*s+1) (2*m)) n ≤
      16^n*(pick (signal x (2*s+1) (2*m)) n+2*pick (signal x s m) n) := by
  have f := sample x s m
  have g := sample x (2*s+1) (2*m)
  have t := ((g.normal n).start.const_mul (3^n))
  have k := ((g.weighted n).start.plus ((f.weighted n).start.const_mul 2)).const_mul (16^n)
  apply t.bound k a
  intro z u v
  have p := sumpos u (2*m)
  have l := mul_le_mul_of_nonneg_left (twins (pow_nonneg u m) n)
    (show 0 ≤ z^(2*s+1)*pulse (2*m) z by positivity)
  have r := mul_le_mul_of_nonneg_right (pair_bound s m u v)
    (show 0 ≤ (16:ℝ)^n*P (z^m)^n from mul_nonneg (by positivity) (pow_nonneg (Ppos _) _))
  rw [← pow_mul z m 2,mul_comm m 2] at l
  linarith only [l,r]

end
end A366724.Sun
#print axioms A366724.Sun.upper
#print axioms A366724.Sun.lower
