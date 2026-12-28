import WeightScale
import DyadicReach
namespace A366724.Powers
open Trio (date)
open A366724.Dyadic (fee)
variable {m n s i K v x : ℕ} {u : ℕ → ℕ} {y w : ℝ}

def measure (m s : ℕ) := 384*s*m

theorem square_pos (h : 3 ≤ i) : 0 ≤ Dyadic.square i := by
  unfold Dyadic.square Bend.core
  have k : (3:ℤ) ≤ i := by exact_mod_cast h
  nlinarith only [k]

theorem track_point (hv : 3 ≤ v) (p : Cross.path v x m u) (last : K=u (v+1))
    (bound : i*s ≤ v+1) (ey : y^2=measure m s) (er : y^2*w=date x) :
    Track y w (fee v K) i (Dyadic.square (u (i*s))) := by
  have f := p (i*s) bound
  have a := square_pos (hv.trans (Local.as_pos f).2.1)
  have g := (Cross.path_mono p bound le_rfl).trans_eq last.symm
  obtain ⟨l,t⟩ := Dyadic.block hv f g
  have eq : y^2*((i:ℝ)+w)-(Dyadic.square (u (i*s)):ℝ)^2 =
      (Dyadic.excess (x+i*s*m) (u (i*s)):ℝ) := by
    rw [mul_add,er,ey]
    unfold date measure Dyadic.excess
    unfold date
    push_cast
    ring
  unfold Track
  rw [eq]
  exact_mod_cast (show 0 ≤ Dyadic.square (u (i*s)) ∧
    0 ≤ Dyadic.excess (x+i*s*m) (u (i*s)) ∧ Dyadic.excess (x+i*s*m) (u (i*s)) ≤ fee v K
    from ⟨a,l,t⟩)

theorem expense (hv : 3 ≤ v) (kp : 1 ≤ K) :
    (fee v K:ℝ)+1 ≤ 400*(v+1:ℝ)^2*K := by
  have q : (3:ℝ) ≤ v := by exact_mod_cast hv
  have k : (1:ℝ) ≤ K := by exact_mod_cast kp
  have t : 16*(96+12*(v:ℝ)*(v+1))+1 ≤ 400*(v+1:ℝ)^2 := by
    nlinarith only [q]
  unfold fee Bend.err
  push_cast
  linarith only [k,mul_le_mul_of_nonneg_right t (Nat.cast_nonneg (α:=ℝ) K)]

theorem charge (h : 25 ≤ v) : (v+1)^4 ≤ 2^v := by
  induction v,h using Nat.le_induction with
  | base => decide
  | succ v l ih =>
    have g := Nat.pow_le_pow_left (show 10*(v+1+1) ≤ 11*(v+1) by omega) 4
    rw [pow_succ (2:ℕ) v]
    linarith only [g,ih,Nat.zero_le ((v+1)^4)]

theorem usable (kp : 2048 ≤ K) (exp : 25 ≤ v → 2^v ≤ K) : (v+1:ℝ)^4 ≤ 256*K := by
  suffices (v+1)^4 ≤ 256*K by exact_mod_cast this
  rcases lt_or_ge v 25 with u|u
  · have h := Nat.pow_le_pow_left (show v+1 ≤ 25 by omega) 4
    norm_num at h
    omega
  exact ((charge u).trans (exp u)).trans (Nat.le_mul_of_pos_left _ (by decide))

theorem width (hv : 3 ≤ v) (p : Cross.path v x m u) (last : K=u (v+1))
    (span : v+1 ≤ 4*n^2*s) (hn : 2 ≤ n) :
    K^4 ≤ n^2*max (date x) (measure m s) := by
  have top := (Bend.box hv (p _ le_rfl)).1
  rw [← last] at top
  have l := Nat.mul_le_mul_right m span
  have t : 16*K^4 ≤ date x + 4*n^2*(measure m s) := by
    unfold date measure
    unfold Bend.stamp at top
    linarith only [top,l]
  have w := Nat.mul_le_mul_right (max (date x) (measure m s)) (Nat.pow_le_pow_left hn 2)
  linarith only [w,t,le_max_left (date x) (measure m s),
    Nat.mul_le_mul_left (4*n^2) (le_max_right (date x) (measure m s)),
    Nat.zero_le (max (date x) (measure m s))]

end A366724.Powers
#print axioms A366724.Powers.track_point
#print axioms A366724.Powers.width
