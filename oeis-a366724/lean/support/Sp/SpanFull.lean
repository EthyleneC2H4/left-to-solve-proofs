import SpanRate
namespace A366724.Span.Short
open A366724.Bend A366724.Ladder
variable {v x m K S : ℕ} {u : ℕ → ℕ}
variable (s : Short v x m K S u)
include s

theorem model :
    Smooth (points v u) (smooth v x m) (inner v x m)
      ((K:ℝ)^2) (24*(v+1:ℝ)^2) (step (x+(v+1)*m) m) (v+1) := by
  have hv := s.hv
  have hm := s.hm
  have p := s.path
  have e := s.last
  have k := s.big
  have f := s.far
  let t := x+(v+1)*m
  have h : 0 < (stamp t:ℝ) := by unfold stamp;positivity
  have w (i : ℕ) (_hi : i ≤ v+1) := s.zone (show v+1-i ≤ v+1 by omega)
  have kp : 0 < K := by omega
  refine ⟨by positivity,by positivity,?_,?_,?_,?_,?_,?_,?_,?_,?_,?_⟩
  · change 0 < 24*(m:ℝ)/stamp t
    positivity
  · have u1 := climb (show 1*m ≤ x+(v+1)*m by rw [Nat.succ_mul v];omega)
    simpa only [Nat.cast_one,one_mul] using u1
  · intro i hi
    have z := (w i hi).1
    unfold points
    exact_mod_cast (show 1 ≤ u (v+1-i) by omega)
  · intro i
    use (u (v+1-i) : ℤ)
    simp [points]
  · intro i hi
    have z := Cross.all_distinct (by omega : 2 ≤ v) hm p (by omega)
      (show v+1-(i+1) < v+1-i by omega) (by omega)
    unfold points
    rw [le_sub_iff_add_le]
    exact_mod_cast (show 1+u (v+1-(i+1)) ≤ u (v+1-i) by omega)
  · exact fun _ _ ↦ shifted_pos _
  · intro i hi
    exact sharp hv (w i hi).1 (p _ (by omega)) (w i hi).2.1
  · exact fun _ _ ↦ shifted_pow _
  · intro i hi
    have z := (w i hi).1
    have sq := Nat.pow_le_pow_left z 4
    have lo := (Trio.any_box hv (p (v+1-i) (by omega))).1
    have big : 100^2 ≤ stamp (x+(v+1-i)*m) := by norm_num at sq ⊢;omega
    unfold Ladder.inner midroot
    exact (Real.le_sqrt (by norm_num) (by positivity)).mpr (by exact_mod_cast big)
  intro i hi
  unfold Ladder.inner
  rw [mid_pow,mid_pow,Nat.sub_zero,sq,mid_pow]
  change _=24*(m:ℝ)/stamp t*stamp t
  rw [div_mul_cancel₀ _ h.ne']
  rw [show v+1-i=v+1-(i+1)+1 by omega,Nat.succ_mul]
  unfold stamp
  push_cast
  ring


theorem exp : (2:ℝ)^v ≤ 2*K := by
  have t := Ladder.exponent s.hv s.hm s.path s.last
  have ev := s.hv
  have g := Nat.mul_le_mul_left 2 t
  rw [← pow_succ',show v-1+1=v by omega] at g
  exact_mod_cast g

theorem payable :
    12*(24*(v+1:ℝ)^2)*2^v < (K:ℝ)^2*step (x+(v+1)*m) m := by
  let r := step (x+(v+1)*m) m
  have rp : 0 < r := s.model.rp
  have u1 := s.bend
  have lim := s.compressed
  have z : (2048:ℝ) ≤ K := by exact_mod_cast s.big
  have kp : (0:ℝ) < K := by linarith
  have n : 4096*(S:ℝ) < K := by exact_mod_cast s.near
  have t : 512*((v:ℝ)+1)*r < 1 := by
    have h : 512*(8*S/(K:ℝ)) < 1 := by
      rw [← mul_div_assoc,div_lt_one kp]
      linarith only [n]
    change (v+1:ℝ)*r ≤ _ at lim
    linarith only [h,lim]
  have d : 1 < (K:ℝ)*r^3 := by
    change 9 ≤ 5*((K:ℝ)+1)*r^3 at u1
    linarith only [u1,mul_le_mul_of_nonneg_right z (pow_nonneg rp.le 3),pow_nonneg rp.le 3]
  have q : 512^2*(v+1:ℝ)^2 < K*r := by
    apply lt_of_mul_lt_mul_right _ (sq_nonneg r)
    linarith only [d,pow_lt_pow_left₀ t (by positivity) (by decide : 2≠0)]
  change 12*(24*(v+1:ℝ)^2)*2^v < (K:ℝ)^2*r
  linarith only [mul_lt_mul_of_pos_left q kp,
    mul_le_mul_of_nonneg_left s.exp (sq_nonneg ((v:ℝ)+1)),
    mul_nonneg kp.le (sq_nonneg ((v:ℝ)+1))]

theorem positive : 1 ≤ Differences.drop (points v u) v 0 :=
  s.model.positive (by omega) s.payable

end A366724.Span.Short
#print axioms A366724.Span.Short.positive
