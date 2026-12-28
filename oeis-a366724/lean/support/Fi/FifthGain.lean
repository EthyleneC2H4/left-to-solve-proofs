import FifthFit
namespace A366724.Fifth
open A366724.Bend A366724.Fourth
variable {x m K S v : ℕ} {P : ℕ → ℕ}

theorem final_bound (h : Span.Short 2 x m K S P) (s : 2^36*S < K) :
    K^4 < (6*S)^5 ∧ 0 < quadratic P := by
  obtain ⟨b,a⟩ := critical h s
  have t := sharper h
  have r := (first_range h).2.2
  have kp : (0:ℝ) < K := (rp h).trans_le r
  have q := pow_le_pow_left₀ (root_nn x) r 2
  have y := pow_le_pow_left₀ (by have := step_pos x m h.hm;positivity) t 10
  rw [div_pow,le_div_iff₀ (by positivity)] at y
  have g := mul_le_mul_of_nonneg_right q (pow_nonneg (zero_step x m) 10)
  have i : (K:ℝ)^8 < (6*(S:ℝ))^10 := by
    apply lt_of_mul_lt_mul_left _ (sq_nonneg (K:ℝ))
    have j : 1 ≤ 2*(K:ℝ)^2*(step x m)^10 := by linarith only [a,g]
    have e := mul_le_mul_of_nonneg_right j (pow_nonneg kp.le 10)
    have u := mul_le_mul_of_nonneg_left y (sq_nonneg (K:ℝ))
    linarith only [e,u,pow_pos kp 10]
  refine ⟨?_,b⟩
  by_contra! z
  have p := Nat.pow_le_pow_left z 2
  rw [← pow_mul,← pow_mul] at p
  exact i.not_ge (by exact_mod_cast (show (6*S)^10 ≤ K^8 from p))

theorem two (hm : 1 ≤ m) (p : Cross.path 2 x m P) (last : K=P 3) (width : K+2=P 0+S) :
    K^4 ≤ (4096*S)^5 ∧
    (65536*S < K → K^4 < (1024*S)^5 ∧ Fourth.witness P < 0) ∧
    (2^36*S < K → K^4 < (6*S)^5 ∧ 0 < quadratic P) := by
  obtain ⟨f,k⟩ := Step2048.distant (by decide : 2 ≤ 2) hm p
  change 16*2 < P 3 at f
  change 2048 ≤ P 3 at k
  have sh (a : 4096*S < K) : Span.Short 2 x m K S P :=
    ⟨le_rfl,hm,p,last,by omega,by omega,width,a⟩
  have h1 (b : 2^36*S < K) : K^4 < (6*S)^5 ∧ 0 < quadratic P :=
    final_bound (sh (by norm_num at b;omega)) b
  have high (a : 65536*S < K) : K^4 < (1024*S)^5 ∧ Fourth.witness P < 0 := by
    obtain ⟨g,h⟩ := Fourth.strong (sh (by omega)) a
    refine ⟨?_,h⟩
    rcases lt_or_ge (2^36*S) K with r|r
    · exact (h1 r).1.trans_le (Nat.pow_le_pow_left (by omega) _)
    have t := Nat.mul_lt_mul_of_pos_right g (show 0 < K by omega)
    linarith only [t,Nat.mul_le_mul_left ((8*S)^4) r,Nat.zero_le (S^5)]
  refine ⟨?_,high,h1⟩
  rcases lt_or_ge (65536*S) K with g|g
  · exact (high g).1.le.trans (Nat.pow_le_pow_left (by omega) _)
  rcases le_or_gt K (4096*S) with u|u
  · exact (Nat.pow_le_pow_right (by omega : 0 < K) (by decide : 4 ≤ 5)).trans
      (Nat.pow_le_pow_left u 5)
  have a := (sh u).lower
  change K^2 ≤ 4*(256*S)^3 at a
  linarith only [Nat.mul_le_mul a (Nat.pow_le_pow_left g 2),Nat.zero_le (S^5)]

end A366724.Fifth
#check @A366724.Fifth.two
#print axioms A366724.Fifth.final_bound
#print axioms A366724.Fifth.two
