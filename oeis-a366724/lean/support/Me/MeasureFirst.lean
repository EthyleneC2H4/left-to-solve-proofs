import MeasureDouble
import ArkBits

namespace A366724.Bay.Minimum
open Elm
def rem (n p : ℕ) := (Ark.squares p).testBit (n%p)
def probe (a v : ℕ) :=
  let n := a^3+5*a^2*v-(619248*a*v^2+1015316928*v^3)
  if a ≤ 1206*v ∨ n=0 then true
  else if rem n 8 && rem n 7 && rem n 11 && rem n 13 && rem n 17 then
    decide (n.sqrt*n.sqrt ≠ n ∨ a=11904*v)
  else true

theorem square {x : ℕ} (p : ℕ) (h : 0 < p) : rem (x*x) p=true :=
  Ark.square_bit h _

theorem low (P : Base) (t : probe P.num.natAbs P.v.natAbs=true) : P.X=11904 := by
  have y := P.npos
  have j := P.vp
  have u := P.height
  have a1 : ¬P.num.natAbs ≤ 1206*P.v.natAbs := by omega
  have k : P.num.natAbs^3+5*P.num.natAbs^2*P.v.natAbs =
      619248*P.num.natAbs*P.v.natAbs^2+1015316928*P.v.natAbs^3+P.w.natAbs*P.w.natAbs := by
    apply Int.ofNat_inj.mp
    push_cast
    simp only [abs_of_pos y,abs_of_pos j,abs_of_pos P.wp]
    have e := P.eqn
    unfold F at e
    unfold Base.num
    linear_combination e
  have w : P.w.natAbs*P.w.natAbs ≠ 0 := (Nat.mul_pos (Int.natAbs_pos.mpr P.wp.ne')
    (Int.natAbs_pos.mpr P.wp.ne')).ne'
  simp only [probe,k,Nat.add_sub_cancel_left,a1,w,or_self,if_false,
    square 8 (by decide),square 7 (by decide),square 11 (by decide),
    square 13 (by decide),square 17 (by decide),Bool.and_self,if_true,decide_eq_true_eq,
    Nat.sqrt_eq,ne_eq,not_true_eq_false,false_or] at t
  have b : P.num=11904*P.v := by omega
  unfold Base.X
  rw [b,Int.cast_mul,Int.cast_ofNat,mul_div_cancel_right₀ _ (by exact_mod_cast P.vp.ne')]

end A366724.Bay.Minimum
#print axioms A366724.Bay.Minimum.low

