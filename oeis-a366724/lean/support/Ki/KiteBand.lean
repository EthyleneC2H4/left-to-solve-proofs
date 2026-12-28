import KiteSupply
import Mathlib.Algebra.Order.Archimedean.Basic

namespace A366724.Kite
open Finset
noncomputable section

variable {Z T M A B : ℕ}

structure Bands (Z T M : ℕ) : Prop where
  even : 2 ∣ Z
  big : 1048576 ≤ Z
  lower : Z^64 ≤ M
  scale : M ≤ Z^68
  half : 2*T=Z^16

theorem pick_band (m : 2^1280 ≤ M) : ∃ Z T : ℕ, Bands Z T M := by
  have b : 1 ≤ M := le_trans (one_le_pow₀ (by decide)) m
  obtain ⟨k,l,u⟩ := exists_nat_pow_near b (by decide : (1:ℕ) < 2^64)
  have x : 20 ≤ k := by
    by_contra! h
    have y := Nat.pow_le_pow_right (by decide : 0 < 2^64) (show k+1 ≤ 20 by omega)
    have e : (2:ℕ)^1280=(2^64)^20 := by decide +kernel
    exact (u.trans_le y).not_ge (e.symm.trans_le m)
  have y : 2 ∣ 2^k := dvd_pow_self 2 (by omega)
  obtain ⟨t,e⟩ := (y.trans (dvd_pow_self _ (by decide : 16 ≠ 0)))
  refine ⟨2^k,t,y,?_,?_,?_,e.symm⟩
  · exact le_trans (by decide : 1048576 ≤ (2:ℕ)^20) (Nat.pow_le_pow_right (by decide) x)
  · rw [← pow_mul,mul_comm k]
    rwa [← pow_mul] at l
  apply u.le.trans
  rw [← pow_mul,← pow_mul]
  exact Nat.pow_le_pow_right (by decide) (by omega)

theorem Bands.one (h : Bands Z T M) : 1 < Z := by have := h.big;omega

theorem Bands.window (h : Bands Z T M) : 4 < T ∧ T^4 < M ∧ 64*Z^14 < T^2 := by
  have s := h.one
  have z := h.big
  have p : Z ≤ Z^16 := Nat.le_self_pow (by decide) Z
  have k := h.half
  have l : 4 < T := by omega
  refine ⟨l,?_,?_⟩
  · apply lt_of_lt_of_le _ h.lower
    rw [show 64=16*4 from rfl,pow_mul,← k]
    exact Nat.pow_lt_pow_left (by omega) (by decide)
  have f : 256 < Z^18 := lt_of_lt_of_le (by omega : 256 < Z) (Nat.le_self_pow (by decide) Z)
  have t : 0 < Z^14 := pow_pos (by omega) _
  have v := Nat.mul_lt_mul_of_pos_left f t
  rw [← pow_add,show 14+18=16*2 from rfl,pow_mul,← k] at v
  nlinarith only [v]

end
end A366724.Kite
#print axioms A366724.Kite.pick_band
#print axioms A366724.Kite.Bands.window

