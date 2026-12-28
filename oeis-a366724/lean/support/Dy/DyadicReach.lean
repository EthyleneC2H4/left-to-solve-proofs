import DyadicRate
import DyadicWide
namespace A366724.Dyadic
open Trio
variable {v K s m x i : ℕ} {p : ℕ → ℕ}

theorem three_date (hv : 3 ≤ v) (top : v ≤ 6) (path : Cross.path v x m p) (last : K=p (v+1))
    (k : 2^48 ≤ K) : K^8 ≤ 2^45*(date x)^3 := by
  have y : (2:ℤ)^48 ≤ K := by exact_mod_cast k
  have e : (0:ℤ) ≤ fee v K := by unfold fee;positivity
  have t : Bend.err v ≤ 625 := by
    have l := Nat.mul_le_mul top (show v+1 ≤ 7 by omega)
    unfold Bend.err
    linarith only [l]
  have ef : fee v K ≤ 10000*(K:ℤ) := by
    have r : (Bend.err v:ℤ) ≤ 625 := by exact_mod_cast t
    unfold fee
    linarith only [mul_le_mul_of_nonneg_right r (Int.natCast_nonneg K)]
  obtain ⟨fit,j⟩ := wide y (Int.natCast_nonneg (date x)) e ef
  let s := (v+1)/4
  have hs : v+1 ≤ 16*s := by unfold s;omega
  have f : 4*s ≤ v+1 := by unfold s;omega
  have samp (i : ℕ) := sample (s:=s) (i:=i) hv path last
    ((by decide : (2048:ℕ) ≤ 2^48).trans k) hs
  have a := samp 1 (by decide) (by omega)
  have b := samp 2 (by decide) (by omega)
  have c := samp 4 (by decide) (by omega)
  norm_num only [Nat.cast_ofNat,Nat.cast_one,one_mul] at a b c
  have q := triple fit (combine a b c)
  exact_mod_cast power_max y fit.lp (growth y fit.lp q ef) j

theorem first_stamp (hv : 2 ≤ v) (path : Cross.path v x m p) : date x < 16*(p 0+2)^4 := by
  have t := (Trio.any_box hv (path 0 (by omega))).2
  rw [zero_mul,add_zero] at t
  unfold date
  unfold Bend.stamp at t
  omega

theorem high (hv : 7 ≤ v) (hm : 1 ≤ m) (path : Cross.path v x m p)
    (last : K=p (v+1)) (far : 16*v < K) : K^3 < 2^15*(p 0+2)^4 := by
  rcases lt_or_ge K (2^29) with small|big
  · have f : K^9 < 2^45*(p 0+2)^12 := by
      rcases lt_or_ge K 100000 with r|r
      · have t := Radical.reach hv hm path last far
        have l := Nat.pow_lt_pow_left t (by decide : 4≠0)
        have y := Nat.mul_lt_mul_of_pos_left l (show 0 < K by omega)
        linarith only [y,Nat.mul_le_mul_right ((32*(p 0+2)^3)^4) (show K ≤ 2^25 by norm_num;omega)]
      have t := Radical.reach2 hv hm path last far r
      have g := Nat.pow_lt_pow_left t (by decide : 4≠0)
      linarith only [Nat.mul_lt_mul_of_pos_left g (show 0 < K by omega),
        Nat.mul_le_mul_right ((16*(p 0+2)^3)^4) small.le]
    by_contra! z
    linarith only [f,Nat.pow_le_pow_left z 3]
  have g := four_date hv path last big (fun u ↦ Ladder.exp25 (by omega) hm path last)
  linarith only [g,first_stamp (by omega : 2 ≤ v) path,Nat.zero_le ((p 0+2)^4)]

theorem basic (hv : 3 ≤ v) (hm : 1 ≤ m) (path : Cross.path v x m p)
    (last : K=p (v+1)) (far : 16*v < K) : K^2 < 2^15*(p 0+2)^3 := by
  rcases le_or_gt 7 v with h|h
  · have j := Radical.reach h hm path last far
    linarith only [j,Nat.zero_le ((p 0+2)^3)]
  by_contra! z
  rcases lt_or_ge K (2^48) with s|s
  · have y := Trio.origin (by omega) hm path last far
      (s.trans_le (by decide +kernel : (2:ℕ)^48 ≤ 2^99999))
    have t := Nat.pow_lt_pow_left y (by decide : 3≠0)
    have u := Nat.mul_le_mul s.le t.le
    linarith only [u,Nat.pow_le_pow_left z 5,show 0 < (p 0+2)^15 by positivity]
  have j := three_date hv (by omega) path last s
  have k := Nat.pow_le_pow_left (first_stamp (by omega : 2 ≤ v) path).le 3
  linarith only [j,k,Nat.pow_le_pow_left z 4,show 0 < (p 0+2)^12 by positivity]

end A366724.Dyadic
#check @A366724.Dyadic.high
#check @A366724.Dyadic.basic
#print axioms A366724.Dyadic.three_date
#print axioms A366724.Dyadic.high
#print axioms A366724.Dyadic.basic
