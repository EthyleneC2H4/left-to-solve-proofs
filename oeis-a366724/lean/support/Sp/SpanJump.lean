import SpanLimit
namespace A366724.Span
open Bend
variable {v x m K A S : ℕ} {u : ℕ → ℕ}

theorem mass (width : K+2=A+S) (few : 5 ≤ S)
    (top : K^4 ≤ stamp (x+(v+1)*m)) (lo : stamp x < (A+2)^4) :
    K^3*S < 120*(v+1)*m := by
  have r : A+2 ≤ K := by omega
  have f := Nat.pow_le_pow_left r 3
  have d := Nat.mul_le_mul_right (A+2) f
  have e := Nat.mul_le_mul_right (K^3) few
  have a := congrArg (fun i ↦ K^3*i) width
  unfold stamp at top lo
  linarith only [d,e,a,lo,top]

theorem amount (hv : 2 ≤ v) (hm : 1 ≤ m) (p : Cross.path v x m u)
    (e : K=u (v+1)) : K^3*(K+2-u 0) < 120*(v+1)*m := by
  have h := Step2048.distant hv hm p
  have f {i j : ℕ} := @Cross.all_distinct v x m u hv hm p
    (by have := h.1;omega) i j
  have w := f (by decide : 0 < 1) (by omega)
  have l := f (by decide : 1 < 2) (by omega)
  have a := f (show 2 < v+1 by omega) le_rfl
  have b := (Trio.any_box hv (p 0 (by omega))).2
  rw [zero_mul,add_zero] at b
  have t := (Trio.any_box hv (p _ le_rfl)).1
  rw [← e] at t
  exact mass (by omega) (by omega) t b

theorem stride (hv : 2 ≤ v) (hm : 1 ≤ m) (p : Cross.path v x m u)
    (e : K=u (v+1)) : K^(4*v+3) < (491520*(v+1)*m)^(v+1) := by
  have s := close hv hm p
  rw [← e] at s
  have w := Nat.mul_le_mul_left ((K^3)^(v+1)) s
  rw [← mul_pow,← pow_mul,← pow_add,show 3*(v+1)+v=4*v+3 by omega] at w
  exact w.trans_lt (Nat.pow_lt_pow_left (by
    linarith only [amount hv hm p e]) (by omega))

end A366724.Span
#check @A366724.Span.stride
#print axioms A366724.Span.stride
