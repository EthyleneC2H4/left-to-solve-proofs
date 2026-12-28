import MarlowLink
import LyricRangeCore

namespace A366724.Lyric

variable {v x m K n k H : ℕ} {u : ℕ → ℕ}

theorem path_size (h : 3 ≤ v) (q : 1 ≤ m) (p : Cross.path v x m u) (e : K=u (v+1)) :
    Scale (v+1:ℕ) K m (x+1:ℕ) := by
  have i : 2 ≤ K := by rw [e];exact (by omega : 2 ≤ v).trans (Local.as_pos (p (v+1) le_rfl)).2.1
  obtain ⟨a,b⟩ := Bend.box h (p (v+1) le_rfl)
  rw [← e] at a b
  unfold Bend.stamp at a b
  have g : (x+1:ℕ) ≤ K^4 := by
    have t := Nat.pow_le_pow_left (show K+2  ≤  2*K by omega) 4
    rw [mul_pow] at t
    omega
  refine ⟨by exact_mod_cast (show 1 ≤ v+1 by omega),by exact_mod_cast (show 1 ≤ K by omega),
    by exact_mod_cast (show 0 < m by omega),by positivity,by exact_mod_cast g,?_,?_⟩
  · have := (show K^4  ≤  24*((x+1)+(v+1)*m) by omega)
    exact_mod_cast this
  exact_mod_cast Sample.stride (by omega : 2 ≤ v) q p e

theorem on_curve (h : 3 ≤ v) (p : Cross.path v x m u) (e : K=u (v+1)) (i : ℕ)
    (a : i ≤ v+1) :
    raw (v+1:ℕ) K m (x+1:ℕ) i (Bend.core (u i)) ((2*(u i:ℤ)+1:ℤ):ℝ) := by
  obtain ⟨q,r,s⟩ := Marlow.natural h p e i a
  refine ⟨by positivity,by exact_mod_cast q,?_,?_,?_⟩
  · unfold Bend.core
    push_cast;ring
  · rw [show (↑(x+1:ℕ):ℝ)+i*m=(x:ℝ)+i*m+1 by push_cast;ring]
    exact_mod_cast r
  rw [show (↑(x+1:ℕ):ℝ)+i*m=(x:ℝ)+i*m+1 by push_cast;ring]
  exact_mod_cast s

def claim (k H v m K : ℕ) := K^(4*k-1) < (10^6*H*(v+1)^3*m)^k

theorem path_bound (h : 3 ≤ v) (q : 1 ≤ m) (p : Cross.path v x m u) (a : n ≤ v+1)
    (f : ∃ s, Fits k n H s) : claim k H v m (u (v+1)) := by
  have y := force (G:=fun i ↦ Bend.core (u i)) (X:=fun i ↦ 2*(u i:ℤ)+1)
    (path_size h q p rfl) (by exact_mod_cast a) f (fun i b ↦ on_curve h p rfl i (b.trans a))
  unfold pay at y
  unfold claim
  exact_mod_cast y

end A366724.Lyric
#print axioms A366724.Lyric.path_size
#print axioms A366724.Lyric.on_curve
#print axioms A366724.Lyric.path_bound
