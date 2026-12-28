import DyadicTrace
import NormSharp
namespace A366724.Dyadic
open Trio
variable {v K s m x i : ℕ} {p : ℕ → ℕ}

theorem large_fee (h : 30 ≤ v) : 16000*Bend.err v ≤ 2^v := by
  induction v,h using Nat.le_induction with
  | base => decide
  | succ v a ih =>
    rw [pow_succ]
    unfold Bend.err at ih ⊢
    linarith only [ih,a,Nat.mul_le_mul_right v a]

theorem fee_ok (k : 2^29 ≤ K) (y : 30 ≤ v → 2^v ≤ K) : 1000*fee v K ≤ (K:ℤ)^2 := by
  have h : 16000*Bend.err v ≤ K := by
    rcases le_or_gt 30 v with u|u
    · exact (large_fee u).trans (y u)
    have l := Nat.mul_le_mul (show v ≤ 30 by omega) (show v+1 ≤ 31 by omega)
    unfold Bend.err
    linarith only [l,k]
  have z : 16000*(Bend.err v:ℤ) ≤ K := by exact_mod_cast h
  unfold fee
  linarith only [mul_le_mul_of_nonneg_right z (Int.natCast_nonneg K)]

theorem four_scale (k : 2^29 ≤ K) (big : 30 ≤ v → 2^v ≤ K)
    (low : 2000*date x ≤ K^3) :
    Scale K (date x) (fee v K) ((K:ℤ)/1000) := by
  have q := fee_ok k big
  have l : (2:ℤ)^29 ≤ K := by exact_mod_cast k
  have e : (0:ℤ) ≤ fee v K := by unfold fee;positivity
  have t : (K:ℤ) ≤ 2000*((K:ℤ)/1000) := by norm_num at l;omega
  have a : 2000*(date x:ℤ) ≤ (K:ℤ)^3 := by exact_mod_cast low
  refine ⟨by norm_num at l;omega,Int.natCast_nonneg _,e,by omega,by norm_num at l;omega,?_⟩
  linarith only [a,mul_le_mul_of_nonneg_right t (sq_nonneg (K:ℤ))]

theorem four_date (hv : 7 ≤ v) (path : Cross.path v x m p) (last : K=p (v+1))
    (k : 2^29 ≤ K) (exp : 30 ≤ v → 2^v ≤ K) :
    K^3 < 2000*date x := by
  by_contra! bad
  have fit := four_scale k exp bad
  let s := (v+1)/8
  have hs : v+1 ≤ 16*s := by unfold s;omega
  have f : 8*s ≤ v+1 := by unfold s;omega
  have samp (i : ℕ) := sample (i:=i) (s:=s) (by omega : 3 ≤ v) path last
    ((by decide : (2048:ℕ) ≤ 2^29).trans k) hs
  have a := samp (i:=1) (by decide) (by omega)
  have b := samp (i:=2) (by decide) (by omega)
  have c := samp (i:=4) (by decide) (by omega)
  have d := samp (i:=8) (by decide) (by omega)
  norm_num only [Nat.cast_ofNat,Nat.cast_one,one_mul] at a b c d
  exact four fit (combine a b c) d (by omega) (fee_ok k exp)

end A366724.Dyadic
#print axioms A366724.Dyadic.four_date
