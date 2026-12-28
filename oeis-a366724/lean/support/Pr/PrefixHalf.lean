import FastTail
namespace A366724.Restore
open Local Arc
variable {v K A x m r B L : ℕ}

structure Before (K v A x m : ℕ) : Prop where
  high : 10^18 ≤ K
  hv : 2 ≤ v
  step : 1 ≤ m
  va : v ≤ A
  ak : A < K
  early : K ≤ 16*v
  base : start A ≤ x
  first : x < start (A+1)
  last : start K ≤ x+(v+1)*m
  top : x+(v+1)*m < start (K+1)
  prior : ∀ i, x+i*m < start K → pos v (x+i*m)

variable (c : Before K v A x m)
include c

theorem end_budget : 24*((v:ℤ)+1)*m < Quartic.P (K+1)-Quartic.P v := by
  have q := (start_mono c.va).trans c.base
  have t := c.top
  rw [start_agree (by have := c.high;omega : 2 ≤ K+1), start_agree c.hv]
  exact_mod_cast (show 24*((v:ℤ)+1)*m <
    24*((start (K+1):ℤ)+1)-24*((start v:ℤ)+1) by
      have h : start v+(v+1)*m < start (K+1) := by omega
      have z := Int.ofNat_lt.mpr h
      push_cast at z
      linarith only [z])

theorem cheap : m ≤ K^3 := by
  have h := end_budget c
  have a : 0 ≤ Quartic.P v := by
    have r := Quartic.p_strict.monotone (show 1 ≤ v from le_trans (by decide) c.hv)
    simpa [Quartic.P] using r
  have l := c.high
  have e := c.early
  have z : (K:ℤ) ≤ 16*v := by omega
  have t : (100:ℤ) ≤ K := by omega
  have m1 := mul_le_mul_of_nonneg_right t (Int.natCast_nonneg K)
  have m2 := mul_le_mul_of_nonneg_right t (sq_nonneg (K:ℤ))
  have m3 := mul_le_mul_of_nonneg_right t (by positivity : 0 ≤ (K:ℤ)^3)
  have m4 := mul_le_mul_of_nonneg_right z (Int.natCast_nonneg m)
  unfold Quartic.P at h a
  push_cast at h
  suffices (m:ℤ) ≤ (K:ℤ)^3 by exact_mod_cast this
  apply le_of_mul_le_mul_left _ (show 0 < (K:ℤ) by omega)
  linarith only [m1,m2,m3,m4,h,a,t,Int.natCast_nonneg m]

theorem avoid (wide : v+2 ≤ B) (startB : A+1 ≤ B) (fit : B+L ≤ K)
    (size : r ≤ 2*(B-v-2)) : Evades (fun i ↦ start (B+i)-x) L m (v*r^2) := by
  have le := start_mono fit
  exact old_avoids c.hv c.step (fun i h ↦ c.prior _ (h.trans_le le)) wide size
    (c.first.trans_le (start_mono startB)) (le.trans c.last)

theorem gap (wide : 4 ≤ K-v) : v*(K-v)^2 ≤ 8*m := by
  have hi := c.ak
  obtain ⟨s,t,g⟩ := avoid (c:=c) (B:=K) (L:=0) (r:=K-v)
    (by omega) (by omega) (by omega) (by omega)
  obtain ⟨l,h,_⟩ := g 0 le_rfl
  omega

theorem half : K ≤ 2*v := by
  by_contra! bad
  have high := c.high
  have e := c.early
  have a := c.ak
  have k0 : 0 < K := by omega
  have cube := cheap c
  have holes : K^3 ≤ 64*(v*(K-v)^2) := by
    have h := Nat.mul_le_mul e (Nat.pow_le_pow_left (show K ≤ 2*(K-v) by omega) 2)
    linarith only [h]
  have g := gap c (by omega)
  have reach : K ≤ 32768*(K-A) := by
    have h := progression_size c.hv c.va a c.base c.top
    have step := Nat.mul_le_mul_left m e
    have w := Nat.mul_le_mul_left K (show K^3 ≤ 512*m by omega)
    apply Nat.le_of_mul_le_mul_right _ (pow_pos k0 3)
    linarith only [w,step,h]
  let L := K/10000000
  let B := K-L
  have l : 10000000*L ≤ K := by unfold L;omega
  have t : K ≤ 20000000*L := by unfold L;omega
  have u : B+L=K := by unfold B;omega
  have hk : K ≤ 2*B := by omega
  have sz : 64*m < B^2*L^2 := by
    have h := Nat.mul_le_mul (Nat.pow_le_pow_left hk 2) (Nat.pow_le_pow_left t 2)
    have f := Nat.mul_le_mul_right (K^3) high
    linarith only [h,f,cube,pow_pos k0 3]
  have sl : 32*(L*K^2*4096) < v*(K-v)^2 := by
    have h := Nat.mul_le_mul_right (K^2) l
    linarith only [h,holes,pow_pos k0 3]
  have prior := (c.first.trans_le (start_mono (by omega : A+1 ≤ B)))
  have atb : ∀ i ≤ L, x ≤ start (B+i) :=
    fun i _ ↦ prior.le.trans (start_mono (Nat.le_add_right B i))
  have f := avoid (c:=c) (B:=B) (L:=L) (r:=K-v) (by omega) (by omega) u.le (by omega)
  have slow := slow_move atb (slow_start c.hv (by omega) u.le sl)
  have curve := bent_move atb (bent_start (by omega : 2 ≤ B) le_rfl sz)
  have p : 0 < K^3 := pow_pos k0 3
  exact no_arc (by omega) (by omega) (by omega) slow curve f
end A366724.Restore
#print axioms A366724.Restore.half
