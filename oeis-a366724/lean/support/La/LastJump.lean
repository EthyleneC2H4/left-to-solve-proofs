import R2Now
/-! Suffix rigidity for moderately separated stages. -/
namespace A366724.Rigid
open Quartic
variable {v x k K m b d : ℕ} {u : ℕ → ℕ}

def W (v k : ℕ) : ℤ := 4*(v:ℤ)*(v+1:ℤ)*(3*(k:ℤ)+2-2*v)

theorem W_mono (v : ℕ) (t : b ≤ k) : W v b ≤ W v k :=
  mul_le_mul_of_nonneg_left (by omega) (by positivity)

theorem upper_W (v k : ℕ) : W v k ≤ 12*(k:ℤ)*v*(v+1:ℤ) := by
  by_cases e : v=0
  · simp [W,e]
  unfold W
  have h := mul_nonpos_of_nonneg_of_nonpos (show (0:ℤ) ≤ 4*(v:ℤ)*(v+1:ℤ) by positivity)
    (show 2-2*(v:ℤ) ≤ 0 by omega)
  linarith only [h]

theorem slot_cap (hv : 2 ≤ v) (q : Cross.located v x k) :
    P k ≤ 24*((x:ℤ)+1) ∧ 24*((x:ℤ)+1) ≤ P k+W v k := by
  refine ⟨(Cross.enclosure q).1,?_⟩
  obtain ⟨o,_,e,s⟩ := q
  have h := Cross.cap hv s
  have b := Cross.span_closed k (v+1) (by have := Cross.level s;omega)
  push_cast at e b
  have r : (o:ℤ) ≤ A366724.span k (v+1) := by exact_mod_cast h
  unfold W
  linarith only [e,b,r]

theorem top_width (high : 70 ≤ K) (late : 3*v ≤ K) :
    5*W v K ≤ 7*(K:ℤ)^3 := by
  have z : 3*(v:ℤ) ≤ K := by omega
  have x : 20*((v:ℤ)+1) ≤ 7*K := by omega
  have small := mul_le_mul z x (by positivity) (by positivity)
  have y := mul_le_mul_of_nonneg_left small (Int.natCast_nonneg K)
  linarith only [upper_W v K,y]

theorem terminal_cap (high : 70 ≤ K) (late : 3*v ≤ K) :
    20*(P K + W v K) ≤ 21*(K:ℤ)^4 := by
  have z := top_width high late
  have x : (70:ℤ) ≤ K := by omega
  have y := mul_le_mul_of_nonneg_right x (by positivity : 0 ≤ (K:ℤ)^3)
  have u := mul_le_mul_of_nonneg_right x (Int.natCast_nonneg K)
  unfold P
  linarith only [z,x,y,u,pow_nonneg (Int.natCast_nonneg K) 3]

theorem drop_estimate (high : 70 ≤ K) (late : 3*v ≤ K)
    (n : ℕ) (hn : n=2 ∨ n=3 ∨ n=4 ∨ n=5) :
    21*(if n=5 then (16:ℤ) else 3*n)*(K:ℤ)^3 <
      20*(P K-P (K-n)-W v K) := by
  have z := top_width high late
  have x : (70:ℤ) ≤ K := by omega
  have y := mul_le_mul_of_nonneg_right x (sq_nonneg (K:ℤ))
  have u := mul_le_mul_of_nonneg_right x (Int.natCast_nonneg K)
  unfold P
  rcases hn with rfl|rfl|rfl|rfl <;>
    rw [Nat.cast_sub (by omega)] <;> norm_num <;>
    linarith only [z,x,y,u,Int.natCast_nonneg K]

theorem threshold (high : 70 ≤ K) (late : 3*v ≤ K)
    (hv : 2 ≤ v) (p : Cross.path v x m u) (Last : K=u (v+1))
    (n : ℕ) (hn : n=2 ∨ n=3 ∨ n=4 ∨ n=5)
    (rise : u v+n ≤ K) : (if n=5 then 16 else 3*n)*(v+1) < K := by
  subst K
  let K := u (v+1)
  have g := terminal_cap high late
  have final := slot_cap hv (p (v+1) le_rfl)
  have prev := slot_cap hv (p v (by omega))
  have pred := p_strict.monotone (show u v ≤ K-n by unfold K;omega)
  have w := W_mono v (show u v ≤ K by unfold K;omega)
  have dr := drop_estimate high late n hn
  have first := (Cross.enclosure (p 0 (by omega))).1
  have nonneg := p_strict.monotone (show 1 ≤ u 0 by have := (Local.as_pos (p 0 (by omega))).2.1;omega)
  rw [show P 1=0 by decide] at nonneg
  push_cast at final prev first
  have a : P K-P (K-n)-W v K ≤ 24*(m:ℤ) := by
    unfold K at *
    linarith only [prev.2,pred,w,final.1]
  have term : 24*(m:ℤ)*((v:ℤ)+1) ≤ P K+W v K := by
    unfold K
    linarith only [nonneg,first,final.2]
  let r : ℤ := if n=5 then (16:ℤ) else 3*n
  have less : 21*r*(K:ℤ)^3 < 20*(24*(m:ℤ)) :=
    lt_of_lt_of_le dr (mul_le_mul_of_nonneg_left a (by decide))
  have bound := mul_lt_mul_of_pos_right less (show (0:ℤ) < (v:ℤ)+1 by positivity)
  have kp : (0:ℤ) < K := by unfold K;omega
  have small : r*((v:ℤ)+1)<K := by
    apply lt_of_mul_lt_mul_right _ (show (0:ℤ) ≤ (K:ℤ)^3 by positivity)
    change 20*(P K + W v K) ≤ 21*(K:ℤ)^4 at g
    linarith only [term,bound,g]
  change (if n=5 then 16 else 3*n)*(v+1) < K
  unfold r at small
  split <;> rename_i h <;> simp only [h,↓reduceIte] at small <;> exact_mod_cast small
end A366724.Rigid
#print axioms A366724.Rigid.threshold
