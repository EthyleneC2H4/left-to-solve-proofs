import FourthFit
namespace A366724.Fourth
open A366724.Bend
variable {x m K S v : ℕ} {P : ℕ → ℕ}

theorem strong (h : Span.Short 2 x m K S P) (s : 65536*S < K) :
    K^3 < (8*S)^4 ∧ witness P < 0 := by
  obtain ⟨a,b⟩ := loss h s
  have t := sharper h
  have r := (first_range h).2.2
  have kp : (0:ℝ) < K := (rp h).trans_le r
  have q := pow_le_pow_left₀ (root_nn x) r 2
  have y := pow_le_pow_left₀ (by have := step_pos x m h.hm;positivity) t 8
  rw [div_pow,le_div_iff₀ (by positivity)] at y
  have g := mul_le_mul_of_nonneg_right q (pow_nonneg (zero_step x m) 8)
  have i : (K:ℝ)^6 < (8*(S:ℝ))^8 := by
    apply lt_of_mul_lt_mul_left _ (sq_nonneg (K:ℝ))
    have j : 1 ≤ 2*(K:ℝ)^2*(step x m)^8 := by linarith only [a,g]
    have e := mul_le_mul_of_nonneg_right j (pow_nonneg kp.le 8)
    have u := mul_le_mul_of_nonneg_left y (sq_nonneg (K:ℝ))
    linarith only [e,u,pow_pos kp 8]
  refine ⟨?_,b⟩
  by_contra! z
  exact i.not_ge (by
    have p := Nat.pow_le_pow_left z 2
    rw [← pow_mul,← pow_mul] at p
    exact_mod_cast (show (8*S)^8 ≤ K^6 from p))

theorem two (hm : 1 ≤ m) (p : Cross.path 2 x m P) (last : K=P 3) (width : K+2=P 0+S) :
    K^3 ≤ (4096*S)^4 ∧ (65536*S < K → K^3 < (8*S)^4 ∧ witness P < 0) := by
  obtain ⟨f,k⟩ := Step2048.distant (by decide : 2 ≤ 2) hm p
  change 16*2 < P 3 at f
  change 2048 ≤ P 3 at k
  have a : 65536*S < K → K^3 < (8*S)^4 ∧ witness P < 0 :=
    fun u ↦ strong ⟨le_rfl,hm,p,last,by omega,by omega,width,by omega⟩ u
  refine ⟨?_,a⟩
  have j := Cross.path_mono p (Nat.zero_le 3) le_rfl
  have sp : 0 < S := by omega
  rcases le_or_gt K (65536*S) with u|u
  · have z := Nat.pow_le_pow_left u 3
    have y := Nat.pow_le_pow_right sp (show 3 ≤ 4 by decide)
    linarith only [z,y]
  exact (a u).1.le.trans (Nat.pow_le_pow_left (by omega) 4)

theorem all (hv : 2 ≤ v) (hm : 1 ≤ m) (p : Cross.path v x m P) :
    P (v+1)^3 ≤ (4096*(P (v+1)+2-P 0))^4 := by
  have k := (Step2048.distant hv hm p).2
  have j := Cross.path_mono p (Nat.zero_le (v+1)) le_rfl
  rcases eq_or_lt_of_le hv with h|h
  · subst v
    change P 0 ≤ P 3 at j
    exact (two hm p rfl (by omega : P 3+2=P 0+(P 3+2-P 0))).1
  let C := 4096*(P (v+1)+2-P 0)
  have pos : 0 < C := by unfold C;omega
  by_contra! bad
  have z := Nat.pow_lt_pow_left bad (show v≠0 by omega)
  have l : P (v+1)^v ≤ C^(v+1) := Span.close hv hm p
  have w := Nat.pow_le_pow_left l 3
  rw [← pow_mul,← pow_mul, Nat.mul_comm v 3] at w
  rw [← pow_mul,← pow_mul] at z
  have t := Nat.pow_le_pow_right pos (show (v+1)*3 ≤ 4*v by omega)
  exact z.not_ge (w.trans t)

end A366724.Fourth
#check @A366724.Fourth.all
#print axioms A366724.Fourth.strong
#print axioms A366724.Fourth.two
#print axioms A366724.Fourth.all
