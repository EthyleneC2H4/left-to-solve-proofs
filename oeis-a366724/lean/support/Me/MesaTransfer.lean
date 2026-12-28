import MesaTall
import LensTransfer

namespace A366724.Vale.Mesa

theorem close_limit (c : Reviewed) {x m : ℤ} (h : Beam.plane x m=0) (s : 100 ≤ m)
    (w : 7*m ≤ x) : 10^(10^760:ℕ) < m := by
  have r : radius ≤ m := by
    rw [radius,S,Nat.cast_pow,Nat.cast_ofNat]
    have d : (2:ℤ)^16384 ≤ 10^5000 := by decide +kernel
    have j : (5000:ℕ) ≤ 10^308 := by decide +kernel
    exact d.trans ((pow_le_pow_right₀ (by decide : (1:ℤ) ≤ 10) j).trans
      (Lens.close_limit c h s w).le)
  exact tall c h s w r

theorem ap (a m : ℤ) :
    let f := fun k : ℤ ↦ (k-1)*(k^3+3*k^2-10*k+72)
    18*(f a+f (a+4*m+m)-2*f (a+4*m))= -m*Beam.plane (6*a+3+7*m) m := by
  dsimp only
  unfold Beam.plane
  ring

theorem ordinary (c : Reviewed) (a m : ℤ) (ha : 1 ≤ a) (hm : 100 ≤ m)
    (p : let f := fun k : ℤ ↦ (k-1)*(k^3+3*k^2-10*k+72)
         f a+f (a+4*m+m)=2*f (a+4*m)) : 10^(10^760:ℕ) < m := by
  have k := ap a m
  dsimp only at k p
  rw [p,sub_self,mul_zero] at k
  exact close_limit c ((mul_eq_zero.mp k.symm).resolve_left (by omega : -m ≠ 0)) hm (by omega)

end A366724.Vale.Mesa
#print axioms A366724.Vale.Mesa.ordinary

