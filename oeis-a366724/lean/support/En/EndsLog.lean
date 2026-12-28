import EndsPath
import EndsFind

namespace A366724.LastFour
open Local Depot

variable {v a b k x m : ℕ} {u : ℕ → ℕ}

theorem logArea (h : 17 ≤ v) : 128*v*(v+1) ≤ 2^(v-1) := by
  induction v,h using Nat.le_induction with
  | base => decide
  | succ v h ih =>
    rw [show v+1-1=v-1+1 by omega,pow_succ]
    nlinarith only [ih,h,sq_nonneg (v-2)]

theorem area (hk : 50000 < k) (w : 2^(v-1) ≤ k) : 128*v*(v+1) ≤ k := by
  rcases lt_or_ge v 17 with h|h
  · exact (Nat.mul_le_mul (show 128*v ≤ 128*16 by omega)
      (show v+1 ≤ 17 by omega)).trans (by omega)
  exact (logArea h).trans w

theorem high (lb : 2 ≤ b) (hk : 50000 < k)
    (h : 2*floor24 k ≤ 3*floor24 b+k^2) : 9*k ≤ 10*b := by
  by_contra! notclose
  have x : 1000*(b+1) ≤ 901*k := by omega
  have a := Nat.pow_le_pow_left x 4
  have c : k^2*50000^2 ≤ k^4 := by
    rw [show k^4=k^2*k^2 by ring]
    exact Nat.mul_le_mul_left _ (Nat.pow_le_pow_left hk.le 2)
  have l := (power lb).2
  have t := (power (by omega : 2 ≤ k)).1
  linarith only [h,a,c,l,t,Nat.zero_le (k^2)]

def budget (k v : ℕ) := 12*k*v*(v+1)

theorem weight (size : 128*v*(v+1) ≤ k) :
    32*budget k v ≤ 3*k^2 := by
  unfold budget
  linarith only [Nat.mul_le_mul_left k size]

theorem allows (hk : 50000 < k) (w : 2^(v-1) ≤ k) (z : 9*k ≤ 10*b) :
    3*v^2 ≤ b ∧ 32*budget k v < (2*b+1)^2 := by
  have a := area hk w
  have q := weight a
  have u := Nat.pow_le_pow_left z 2
  constructor
  · nlinarith only [a,z,Nat.zero_le v,Nat.zero_le (v^2)]
  linarith only [q,u,Nat.zero_le (b^2),Nat.zero_le b]

end A366724.LastFour
#print axioms A366724.LastFour.area
#print axioms A366724.LastFour.high
#print axioms A366724.LastFour.allows
