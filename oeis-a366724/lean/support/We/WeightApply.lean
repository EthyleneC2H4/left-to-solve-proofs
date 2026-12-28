import WeightPath
namespace A366724.Powers
open Trio (date)
open A366724.Dyadic (fee square)
variable {m n s i K v x D : ℕ} {u : ℕ → ℕ} {z : Fin n → ℤ} {y w : ℝ}

theorem lane_in (i : Fin n) (ok : 2*n^2*s ≤ v+1) : (2*slot i^2)*s ≤ v+1 :=
  le_trans (Nat.mul_le_mul_right s (Nat.mul_le_mul_left 2 (Nat.pow_le_pow_left (slot_le i) 2))) ok

theorem activate (q : Matches D z) (dp : 0 < D) (hn : 2 ≤ n) (hv : 3 ≤ v)
    (p : Cross.path v x m u) (last : K=u (v+1)) (ok : 2*n^2*s ≤ v+1)
    (hy : 1 ≤ y) (hw : 0 ≤ w) (uw : w ≤ 1)
    (ey : y^2=measure m s) (er : y^2*w=date x) :
    1 ≤ (toll D z:ℝ)*(y*w^n) ∨ 1 ≤ (toll D z:ℝ)*w ∨
      y ≤ (toll D z:ℝ)*((fee v K:ℝ)+1) := by
  have stop : 4*s ≤ v+1 := by
    have l := Nat.mul_le_mul_right s (Nat.pow_le_pow_left hn 2)
    linarith only [ok,l,Nat.zero_le s]
  have a := track_point hv p last (show 1*s ≤ v+1 by omega) ey er
  have b := track_point hv p last stop ey er
  norm_num only [Nat.cast_one,Nat.cast_ofNat,one_mul] at a b
  let G : ℤ := (Trio.mid (u s):ℤ)*Trio.mid (u (4*s))
  let j : Fin n → ℤ := fun i ↦ square (u ((2*slot i^2)*s))
  have l : (0:ℝ) ≤ G := by unfold G; positivity
  have e : (G:ℝ)^2=((square (u s):ℝ)+29)*((square (u (4*s)):ℝ)+29) := by
    unfold G
    rw [Dyadic.square_eq,Dyadic.square_eq]
    push_cast
    ring
  have ex : (0:ℝ) ≤ fee v K := by unfold fee;positivity
  refine trilemma q dp (by omega) hw uw hy ex a b l e j ?_
  intro i
  have r := track_point hv p last (lane_in i ok) ey er
  push_cast at r
  exact r

theorem toll_pos (dp : 0 < D) (z : Fin n → ℤ) : 1 ≤ toll D z := by
  have a := dp.trans_le (budget_main D z)
  unfold toll
  exact Nat.succ_le_of_lt (by positivity)

theorem power_gate (q : Matches D z) (dp : 0 < D) (hn : 2 ≤ n) (hv : 3 ≤ v)
    (p : Cross.path v x m u) (last : K=u (v+1)) (ok : 2*n^2*s ≤ v+1)
    (wide : v+1 ≤ 4*n^2*s) (k : 2048 ≤ K) (exp : 25 ≤ v → 2^v ≤ K) :
    (K^(2*n-1))^2 ≤ (n^2*toll D z*date x)^n ∨ K ≤ 2^26*(n*toll D z)^2 := by
  have kp : 0 < K := by omega
  have up := toll_pos dp z
  have fit := width hv p last wide hn
  rcases le_or_gt (measure m s) (date x) with small|big
  · left
    rw [max_eq_left small] at fit
    have t := Nat.mul_le_mul_right (date x) (Nat.le_mul_of_pos_right (n^2) up)
    apply le_trans _ (Nat.pow_le_pow_left (fit.trans t) n)
    rw [← pow_mul,← pow_mul]
    exact Nat.pow_le_pow_right kp (by omega)
  rw [max_eq_right big.le] at fit
  let y := Real.sqrt (measure m s)
  let w := (date x:ℝ)/(measure m s:ℝ)
  have mp : 1 ≤ (measure m s:ℝ) := by exact_mod_cast (show 1 ≤ measure m s by omega)
  have op : (0:ℝ) < measure m s := by linarith
  have ey : y^2=measure m s := Real.sq_sqrt op.le
  have hy : 1 ≤ y := by nlinarith only [mp,ey,show 0 ≤ y from Real.sqrt_nonneg _]
  have hw : 0 ≤ w := by unfold w;positivity
  have uw : w ≤ 1 := (div_le_one op).mpr (by exact_mod_cast big.le)
  have er : y^2*w=date x := by unfold w;rw [ey,mul_div_cancel₀ _ op.ne']
  have t : (K:ℝ)^2 ≤ n*y := by
    have f : (K:ℝ)^4 ≤ (n:ℝ)^2*measure m s := by exact_mod_cast fit
    have g : (0:ℝ) ≤ n*y := mul_nonneg (by positivity) (zero_le_one.trans hy)
    rw [← ey] at f
    by_contra! bad
    linarith only [f,pow_lt_pow_left₀ bad g (by decide : 2≠0)]
  have a := activate q dp hn hv p last ok hy hw uw ey er
  have u0 : (1:ℝ) ≤ toll D z := by exact_mod_cast up
  rw [← or_assoc] at a
  rcases a with r|r
  · left
    exact_mod_cast high_bound (by omega : 1 ≤ n) hy hw er u0 t r
  right
  exact_mod_cast small_bound (by omega : 1 ≤ n)
    (show 0 < (K:ℝ) by exact_mod_cast kp) u0 (expense hv kp) t (usable k exp) r

end A366724.Powers
#print axioms A366724.Powers.activate
#print axioms A366724.Powers.power_gate
