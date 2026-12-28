import SpanReject
import EndsFull
namespace A366724.Beam
open Depot Local
variable {v i j b k x y z t a r d m n : ℕ} {u : ℕ → ℕ}

theorem near_last (lb : 2049 ≤ b) (bk : b ≤ k)
    (h : 2*floor24 k ≤ 3*floor24 b+15120*k) : 9*k ≤ 10*b := by
  by_contra! notclose
  have x : 1000*(b+1) ≤ 901*k := by omega
  have a := Nat.pow_le_pow_left x 4
  have c : k*2049^3 ≤ k^4 := by
    rw [show k^4=k*k^3 by ring]
    exact Nat.mul_le_mul_left k (Nat.pow_le_pow_left (lb.trans bk) 3)
  have l := (LastFour.power (by omega : 2 ≤ b)).2
  have t := (LastFour.power (by omega : 2 ≤ k)).1
  linarith only [h,a,c,l,t,Nat.zero_le k]

theorem box (hv : 2 ≤ v) (sv : v ≤ 20) (ij : i ≤ k) (e : Cross.located v x i) :
    floor24 i ≤ 24*(x+1) ∧ 24*(x+1) ≤ floor24 i+5040*k := by
  obtain ⟨a,b⟩ := Opening.zone hv e ij
  have t := Nat.mul_le_mul (Nat.mul_le_mul_left (12*k) sv) (show v+1 ≤ 21 by omega)
  exact ⟨a,by linarith only [b,t]⟩

theorem brackets (hv : 2 ≤ v) (sv : v ≤ 20)
    (hx : Cross.located v x t) (hy : Cross.located v (x+m) a)
    (hz : Cross.located v (x+2*m) b) (hw : Cross.located v (x+3*m) k)
    (tt : 2049 ≤ t) (ta : t < a) (ab : a < b) (bk : b < k)
    (lt : 50000 < k) (hi : k ≤ 1000000) (dr : k-b < b-a) : Frame (k-b) (b-a-(k-b)) b t := by
  have f := box hv sv (show t ≤ k by omega) hx
  have g := box hv sv (show a ≤ k by omega) hy
  have h := box hv sv bk.le hz
  have j := box hv sv le_rfl hw
  have u : 9*k ≤ 10*b := near_last (by omega) bk.le (by omega)
  refine ⟨by omega,by omega,tt,by omega,by omega,by omega,by omega,?_,?_,?_,?_⟩
  all_goals
    try rw [show b-(k-b+(b-a-(k-b)))=a by omega]
    rw [show b+(k-b)=k by omega]
    omega

theorem smallLabel (hv : 2 ≤ v) (hm : 1 ≤ m) (p : Cross.path v x m u)
    (test : u (v+1) ≤ 1000000) : v ≤ 20 ∧ 2049 ≤ u 0 := by
  have bound := (Ladder.exponent hv hm p rfl).trans test
  have size : v ≤ 20 := by
    by_contra! high
    have t := (Nat.pow_le_pow_right (by decide : 0 < 2) (show 20 ≤ v-1 by omega)).trans bound
    exact (by decide : ¬ (2:ℕ)^20 ≤ 1000000) t
  refine ⟨size,?_⟩
  rcases Opening.first hv hm p with h|h
  · exact h
  have y := Cross.path_mono p (show 1 ≤ v+1 by omega) le_rfl
  have big (s : ℕ) (g : 20 ≤ s) (e : 2^s ≤ u 1) : False := by
    have z := Nat.pow_le_pow_right (by decide : 0 < 2) g
    exact (by decide : ¬ (2:ℕ)^20 ≤ 1000000) (z.trans (e.trans (y.trans test)))
  exact (big 99999 (by decide) h.2.2).elim

theorem makeFrame (hm : 1 ≤ m) (p : Cross.path (n+2) x m u)
    (above : 50000 < u (n+3)) (test : u (n+3) ≤ 1000000) :
    Frame (u (n+3)-u (n+2)) (u (n+2)-u (n+1)-(u (n+3)-u (n+2))) (u (n+2)) (u n) := by
  have hv : 2 ≤ n+2 := by omega
  obtain ⟨hs,f⟩ := smallLabel hv hm p test
  have ft := f.trans (Cross.path_mono p (Nat.zero_le n) (by omega))
  have lim : 3*(n+2) ≤ u (n+2+1) := by
    have e := (Step2048.distant hv hm p).1
    omega
  have h1 := Cross.all_distinct hv hm p lim (show n < n+1 by omega) (by omega)
  have h2 := Cross.all_distinct hv hm p lim (show n+1 < n+2 by omega) (by omega)
  have h3 := Cross.all_distinct hv hm p lim (show n+2 < n+3 by omega) le_rfl
  have hq : 3*(n+2)^2 ≤ u (n+2) := by
    have k := Nat.pow_le_pow_left hs 2
    norm_num at k
    omega
  have dec := Cross.path_jump hv hm p (i:=n+1) le_rfl hq (by omega)
  refine brackets (m:=m) hv hs (p n (by omega)) ?_ ?_ ?_ ft h1 h2 h3 above test dec
  · convert p (n+1) (by omega) using 1
    ring
  · convert p (n+2) (by omega) using 1
    ring
  · convert p (n+3) le_rfl using 1
    ring

theorem last_bound {w N : ℕ} (test : Ready 1 w) (top : N ≤ 1000000) (lim : 4*N ≤ 70*w)
    (hv : 2 ≤ v) (hm : 1 ≤ m) (p : Cross.path v x m u) : N < u (v+1) := by
  have y := LastFour.last_bound LastFour.fullCheck hv hm p
  by_contra! small
  obtain ⟨n,rfl⟩ := Nat.exists_eq_add_of_le' hv
  have e := makeFrame hm p y (small.trans top)
  have q := e.gap_bound
  have a := e.lo
  apply e.impossible
  apply test _ e.dp
  change u (n+3) ≤ N at small
  omega

end A366724.Beam
#print axioms A366724.Beam.last_bound

