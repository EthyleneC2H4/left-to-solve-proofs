import SpanConclusion
namespace A366724.Span
variable {v x m K S d : ℕ} {u : ℕ → ℕ}

theorem exponent (hp : 2 ≤ d) (hv : 32*d ≤ v) :
    12*(v+1)*d < (v-1)*(v+1-d) := by
  have p := Nat.mul_le_mul (show 30*d ≤ v-1 by omega)
    (show v+1 ≤ 2*(v+1-d) by omega)
  have z : 0 < (v+1)*d := by positivity
  linarith only [p,z]

theorem scale (hd : 2 ≤ d) (hv : 32*d ≤ v) (size : 2^(v-1) ≤ K)
    (h : K^v ≤ (4096*S)^(v+1)) : K^(d-1) < S^d := by
  by_contra! small
  have p : 2^(12*(v+1)*d) < K^(v+1-d) := by
    have a := Nat.pow_lt_pow_right (by decide : 1 < 2) (exponent hd hv)
    rw [pow_mul 2 (v-1)] at a
    exact a.trans_le (Nat.pow_le_pow_left size _)
  have t := Nat.pow_le_pow_left h d
  rw [mul_pow,mul_pow,← pow_mul K,← pow_mul 4096,← pow_mul S,
    Nat.mul_comm (v+1) d,pow_mul S] at t
  have z := Nat.pow_le_pow_left small (v+1)
  have e : 4096^(d*(v+1))=2^(12*(v+1)*d) := by
    rw [show (4096:ℕ)=2^12 by decide,← pow_mul]
    congr 1
    ring
  rw [e] at t
  have kp : 0 < K := lt_of_lt_of_le (by positivity) size
  have f := t.trans (Nat.mul_le_mul_left _ z)
  rw [← pow_mul K (d-1)] at f
  have q : v*d=(v+1-d)+(d-1)*(v+1) := by
    have a := Nat.sub_add_cancel (show d ≤ v+1 by omega)
    have c := Nat.mul_le_mul_right (v+1) (show 1 ≤ d by omega)
    have t := Nat.sub_add_cancel c
    rw [Nat.sub_mul]
    linarith only [a,t]
  rw [q,pow_add] at f
  exact (Nat.mul_lt_mul_of_pos_right p (pow_pos kp _)).not_ge f

theorem both (d : ℕ) (hd : 2 ≤ d) : ∃ V : ℕ, ∀ v x m (u : ℕ → ℕ),
    V ≤ v → 1 ≤ m → Cross.path v x m u →
      u (v+1)^(d-1) < (min (u 0+2) (u (v+1)+2-u 0))^d := by
  obtain ⟨l,h⟩ := Powers.limit d hd
  refine ⟨max l (32*d),fun v x m u hv hm p ↦ ?_⟩
  have k : 2 ≤ v := by omega
  have a := h v x m u (by omega) hm p
  have b := scale hd (by omega : 32*d ≤ v) (Ladder.exponent k hm p rfl) (close k hm p)
  rcases le_total (u 0+2) (u (v+1)+2-u 0) with g|g
  · rwa [min_eq_left g]
  rwa [min_eq_right g]

end A366724.Span
#check @A366724.Span.both
#print axioms A366724.Span.scale
#print axioms A366724.Span.both
