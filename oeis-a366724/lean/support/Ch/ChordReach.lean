import ChordGrid
import CycPath
namespace A366724.Rotation
open Local Arc
variable {v x m A B K : ℕ} {u : ℕ → ℕ}

theorem budget (large : 600 ≤ K) (vk : 3*K ≤ 4*v) (va : v ≤ A) (ak : A < K)
    (lo : start A ≤ x) (hi : x+(v+1)*m < start (K+1)) :
    100*m ≤ 23*(K-A+1)*K^2 := by
  have h (d j : ℕ) (j0 : 2 ≤ j) (cap : j+d ≤ K+1) :
      start (j+d) ≤ start j+d*rate K := by
    induction d with
    | zero => simp
    | succ d ih =>
      specialize ih (by omega)
      have t := slope (v:=2) (K:=K) (a:=j+d) (b:=K) (by decide) (by omega)
        (by omega) le_rfl
      rw [← Nat.add_assoc,inc_start (by omega : 2 ≤ j+d),Nat.succ_mul]
      omega
  have e := h (K-A+1) A (by omega) (by omega)
  rw [show A+(K-A+1)=K+1 by omega] at e
  have rem : v*m ≤ (K-A+1)*rate K := by rw [Nat.succ_mul] at hi;omega
  have rc : 100*rate K ≤ 17*K^3 := by
    have a := rate_closed (by omega : 2 ≤ K)
    have b := mul_le_mul_of_nonneg_right (show (600:ℤ) ≤ K by omega) (sq_nonneg (K:ℤ))
    unfold Quartic.Q at a
    exact_mod_cast (show 100*(rate K:ℤ) ≤ 17*(K:ℤ)^3 by
      linarith only [a,b,show (600:ℤ) ≤ K by omega,sq_nonneg (K:ℤ)])
  apply Nat.le_of_mul_le_mul_right _ (by omega : 0 < K)
  linarith only [rem,Nat.mul_le_mul_left (K-A+1) rc,Nat.mul_le_mul_right m vk,Nat.zero_le ((K-A+1)*K^3)]



theorem place (lo : 600 ≤ K) (_va : v ≤ A) (large : A+18 ≤ K)
    (step : 100*m ≤ 23*(K-A+1)*K^2) (cost : 390*m < 8*K^3) (pos : 1 ≤ m) :
    ∃ k n : ℕ, 560 ≤ k ∧ A+4 ≤ k ∧ k+4 < K ∧
      8 ≤ n ∧ rate k ≤ n*m ∧ n*m ≤ rate (k+1) := by
  let B := max (A+4) (K-K/16)
  have a : A+4 ≤ B := le_max_left _ _
  have b : K-K/16 ≤ B := le_max_right _ _
  have c : B ≤ K-4 := by unfold B;omega
  have z := (slope (v:=B) (a:=B) (b:=K-4) (K:=K)
    (by omega) le_rfl c (by omega)).1
  have bound : 2*m ≤ (K-4-B)*B^2 := by
    have y := Nat.mul_le_mul_left (K-4-B)
      (Nat.pow_le_pow_left (show 15*K ≤ 16*B by omega) 2)
    rcases le_total (A+4) (K-K/16) with l|l
    · have h : B=K-K/16 := max_eq_right l
      have t := Nat.mul_le_mul_right (K^2) (show 4096*K ≤ 87750*(K-4-B) by omega)
      linarith only [t,cost,y]
    have h : B=A+4 := max_eq_left l
    have t := Nat.mul_le_mul_right (K^2) (show 11776*(K-A+1) ≤ 22500*(K-4-B) by omega)
    linarith only [t,step,y]
  let n := rate (K-4)/m
  have sn : 8 ≤ n := (Nat.le_div_iff_mul_le pos).mpr (eight lo cost).le
  have rn : n*m ≤ rate (K-4) := Nat.div_mul_le_self _ _
  have dn : rate (K-4) < n*m+m := Nat.lt_div_mul_add pos
  obtain ⟨k,bk,kk,l,h⟩ := Lanes.bracket c (by omega : rate B < n*m) rn
  exact ⟨k,n,by omega,by omega,by omega,sn,l,h⟩

theorem required (hv : 2 ≤ v) (hm : 1 ≤ m) (p : Cross.path v x m u)
    (e : K=u (v+1)) (near : K ≤ 16*v) (lo : 600 ≤ K) (hi : K < 25000)
    (many : u 0+18 ≤ K) :
    ∃ a b : ℤ, 560 ≤ a ∧ Chord.headingOK a b ∧ Chord.Window a b := by
  have cost := path_cap hv hm p e near lo hi
  obtain ⟨_,va,l,t⟩ := as_pos (p 0 (by omega))
  rw [zero_mul,add_zero] at l t
  obtain ⟨_,vk,st,en⟩ := as_pos (p _ le_rfl)
  rw [← e] at vk st en
  have z := (Rigid.dichotomy hv hm p).resolve_right (by omega)
  rw [← e] at z
  have v0 : K ≤ 2*v := by
    by_contra! bad
    have w := Nat.pow_le_pow_left bad.le 2
    have f := Nat.pow_le_pow_left (show 9*K ≤ 10*(K-7) by omega) 2
    linarith only [w,f,z,Nat.zero_le (v^2)]
  have close := mass lo cost v0 vk (Rigid.ends hv hm p e).1
  have q := budget lo close va (by omega) l en
  obtain ⟨k,n,lg,a,c,d,f,g⟩ := place lo va many q cost hm
  refine Chord.transverse (v:=v) lg (by omega) d f g (t.trans_le (start_mono (by omega))) c hm ?_
  intro j before
  have h : j ≤ v+1 := Nat.le_of_mul_le_mul_right (by omega : j*m ≤ (v+1)*m) hm
  exact (as_pos (p j h)).1

end A366724.Rotation
#print axioms A366724.Rotation.place
#print axioms A366724.Rotation.required
