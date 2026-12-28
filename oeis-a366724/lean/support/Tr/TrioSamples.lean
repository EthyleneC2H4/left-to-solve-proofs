import BendFar
import TrioFact
namespace A366724.Trio
open Quartic
variable {t x m v i n s k K X : ℕ} {u : ℕ → ℕ}

def mid (k : ℕ) := 2*k+1
def date (t : ℕ) := 384*(t+1)

theorem any_box (hv : 2 ≤ v) (p : Cross.located v x k) :
    k^4 ≤ Bend.stamp x ∧ Bend.stamp x < (k+2)^4 := by
  have a := (Local.as_pos p).2.1
  have g : (k:ℤ)^4 ≤ P k ∧ P (k+1) ≤ ((k:ℤ)+2)^4 := by
    rcases eq_or_lt_of_le (hv.trans a) with e|e
    · subst k;decide
    exact Bend.outer e
  have e := Cross.enclosure p
  unfold Bend.stamp
  exact_mod_cast (show (k:ℤ)^4 ≤ 24*((x:ℤ)+1) ∧ 24*((x:ℤ)+1)<((k:ℤ)+2)^4 by omega)

theorem frame (hv : 2 ≤ v) (hm : 1 ≤ m) (p : Cross.path v x m u)
    (e : K=u (v+1)) (f : 16*v < K)
    (w : 3*s ≤ v+1) (q : v+1 ≤ 5*s) :
    2048 ≤ K ∧ 20*v*(v+1) ≤ K ∧ 133*K ≤ 100*mid (u s) := by
  have z : 2048 ≤ K := by subst K;exact Fence.ge2048 hv hm p f
  refine ⟨z,?_,?_⟩
  · rcases le_or_gt 10 v with a|a
    · have l := Bend.full_cubic (by omega) hm p e z f
      obtain ⟨i,rfl⟩ := Nat.exists_eq_add_of_le a
      linarith only [l,Nat.zero_le (i^3),Nat.zero_le (i^2),Nat.zero_le i]
    have d := Nat.mul_le_mul (Nat.mul_le_mul_left 20 (show v ≤ 9 by omega))
      (show v+1 ≤ 10 by omega)
    omega
  have a := (any_box hv (p _ le_rfl)).1
  rw [← e] at a
  have b := (any_box hv (p s (by omega))).2
  have c := Bend.subscale (show 1*(v+1) ≤ 5*s by omega) (by decide) x m
  unfold mid
  by_contra! h
  have y := Nat.pow_le_pow_left (show 3*(u s+2) ≤ 2*K by omega) 4
  linarith only [a,b,c,y,Nat.zero_le (K^4)]

theorem scaled (k : ℕ) :
    (mid k:ℤ)^4 +768*mid k=16*P k+58*(mid k:ℤ)^2+1863 := by
  unfold P mid
  push_cast
  ring

theorem crop (hv : 2 ≤ v) (l : 2048 ≤ K)
    (r : 20*v*(v+1) ≤ K) (lo : 133*K ≤ 100*X)
    (p : Cross.located v t k) (hi : k ≤ K) :
    date t+58*mid k^2 ≤ mid k^4+6*X^2 ∧
    mid k^4 ≤ date t+58*mid k^2 := by
  have a := (Local.as_pos p).2.1
  have c := Rigid.slot_cap hv p
  have z := scaled k
  have ht : 2 ≤ k := hv.trans a
  have p0 : (5:ℤ) ≤ mid k := by unfold mid;omega
  have g : (mid k:ℤ) ≤ 2*K+1 := by unfold mid;omega
  have b := Rigid.upper_W v k
  have c1 := mul_le_mul_of_nonneg_right (show (k:ℤ) ≤ K by omega)
    (show (0:ℤ) ≤ (v:ℤ)*(v+1) by positivity)
  have c2 : 20*(v:ℤ)*(v+1) ≤ K := by exact_mod_cast r
  have d := mul_le_mul_of_nonneg_left c2 (Int.natCast_nonneg K)
  have u := pow_le_pow_left₀ (show 0 ≤ 133*(K:ℤ) by positivity)
    (show 133*(K:ℤ) ≤ 100*X by omega) 2
  have o : (2048:ℤ) ≤ K := by omega
  have y := mul_le_mul_of_nonneg_right o (Int.natCast_nonneg K)
  unfold date
  apply And.intro
  · apply Int.ofNat_le.mp
    push_cast
    linarith only [g,z,b,c.2,c1,d,u,o,y]
  apply Int.ofNat_le.mp
  push_cast
  linarith only [z,c.1,p0]

end A366724.Trio
#print axioms A366724.Trio.frame
#print axioms A366724.Trio.crop
