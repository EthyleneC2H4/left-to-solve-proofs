import SpanEdge
namespace A366724.Span
open Bend
variable {v x m K S i j A : ℕ} {u : ℕ → ℕ}

theorem fourth_width (h : 2048 ≤ K) (e : K+2=A+S) :
    (K+2)^4 ≤ A^4 + 8*S*K^3 := by
  have t : (K+2)^4=A^4+S*((K+2)^3+(K+2)^2*A+(K+2)*A^2+A^3) := by
    rw [e]
    ring
  have u : A ≤ K+2 := by omega
  have r : (K+2)^3+(K+2)^2*A+(K+2)*A^2+A^3 ≤ 4*(K+2)^3 := by
    linarith only [Nat.mul_le_mul_left ((K+2)^2) u,
      Nat.mul_le_mul_left (K+2) (Nat.pow_le_pow_left u 2),Nat.pow_le_pow_left u 3]
  have w := Nat.pow_le_pow_left (show 5*(K+2) ≤ 6*K by omega) 3
  linarith only [t,Nat.mul_le_mul_left S r,Nat.mul_le_mul_left S w,Nat.zero_le (S*K^3)]

namespace Short
variable (a : Short v x m K S u)
include a

theorem length : 24*(v+1)*m ≤ 8*S*K^3 := by
  have r := (Trio.any_box a.hv (a.path _ le_rfl)).2
  have q := (Trio.any_box a.hv (a.path 0 (by omega))).1
  rw [zero_mul,add_zero] at q
  rw [← a.last] at r
  unfold stamp at r q
  linarith only [q,r,fourth_width a.big a.size]

theorem thin : 11*m ≤ x+(v+1)*m := by
  have r := (Trio.any_box a.hv (a.path _ le_rfl)).1
  rw [← a.last] at r
  unfold stamp at r
  have k := Nat.mul_le_mul_right (K^3) a.near.le
  have p := Nat.le_mul_of_pos_left m (by omega : 0 < v+1)
  by_contra! h
  linarith only [r,k,p,h,a.length,Nat.zero_le (S*K^3),Nat.zero_le m]

theorem compressed :
    (v+1:ℝ)*step (x+(v+1)*m) m ≤ 8*S/(K:ℝ) := by
  have r := (Trio.any_box a.hv (a.path _ le_rfl)).1
  rw [← a.last] at r
  have kp : 0 < K := by have := a.big;omega
  rw [step,← mul_div_assoc,div_le_div_iff₀ (by unfold stamp;positivity) (by positivity)]
  exact_mod_cast (show (v+1)*(24*m)*K ≤ 8*S*stamp (x+(v+1)*m) by
    linarith only [Nat.mul_le_mul_right K a.length,Nat.mul_le_mul_left (8*S) r])

theorem bend : 9 ≤ 5*(K+1:ℝ)*(step (x+(v+1)*m) m)^3 := by
  let b := v-2
  have hv := a.hv
  have bv : b+3=v+1 := by unfold b;omega
  have g := (a.zone (i:=b+1) (by omega)).2.2.2
  have f : u b + 3*u (b+2)+1 ≤ u (v+1)+3*u (b+1) := by
    rw [← bv]
    exact Bend.fourth hv (a.path b (by omega)) (a.path (b+1) (by omega))
      (a.path (b+2) (by omega)) (a.path (b+3) (by omega)) (by ring) (by ring)
      (a.strict (by omega) (by omega)) (a.strict (by omega) (by omega))
      (a.strict (by omega) (by omega)) g.1 g.2.1
  have h (i : ℕ) (p : i ≤ v+1) := root_range hv (a.zone p).1 (a.zone p).2.2.2.2.2
    (a.path i p)
  rw [a.last]
  have y : x+(v+1)*m=x+(b+3)*m := by rw [bv]
  exact Ladder.velocity (n:=11) (d:=x+(v+1)*m) le_rfl a.thin
    (by rw [y];ring) (by rw [y];ring) (by rw [y];ring)
    (h b (by omega)) (h (b+1) (by omega)) (h (b+2) (by omega)) (h (v+1) le_rfl) f

end Short
end A366724.Span
#print axioms A366724.Span.Short.compressed
#print axioms A366724.Span.Short.bend
