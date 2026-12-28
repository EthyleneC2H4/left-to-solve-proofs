import NormPath
namespace A366724.Radical
open Trio
theorem refine_h {k d h : ℝ} (l : 100000 ≤ k) (d0 : 0 ≤ d) (cap : 16*d^3 ≤ k^8)
    (he : h=(d+58*k^2)/(3*k^3)) : 180*k*h^3 ≤ 1 := by
  have kp : 0 < k := by linarith only [l]
  have y := mul_nonneg (sq_nonneg (d-4*(58*k^2)))
    (show 0 ≤ 9*d+24*(58*k^2) by positivity)
  have z := mul_le_mul_of_nonneg_left (pow_le_pow_left₀ (by norm_num : (0:ℝ) ≤ 100000) l 2)
    (show 0 ≤ k^6 by positivity)
  rw [he,div_pow,← mul_div_assoc,div_le_iff₀ (by positivity)]
  have c : 180*(d+58*k^2)^3 ≤ 27*k^8 := by
    linarith only [cap,y,z,show 0 ≤ k^6 by positivity]
  linarith only [mul_le_mul_of_nonneg_left c kp.le]

theorem refine_d {k d : ℝ} (l : 2048 ≤ k) (cap : 16*d^3 ≤ k^8) : d ≤ k^3 := by
  have kp : 0 < k := by linarith only [l]
  by_contra! h
  have w := pow_lt_pow_left₀ h (by positivity) (by decide : 3 ≠ 0)
  linarith only [w,cap,mul_le_mul_of_nonneg_left l (show 0 ≤ k^8 by positivity),
      show 0 ≤ k^8 by positivity]

variable {X Y Z W K : ℕ} {r q h a b c d t : ℝ}
theorem fine {i v x m s k : ℕ} (l : 2048 ≤ K)
    (hv : 7 ≤ v) (r : 20*v*(v+1) ≤ K)
    (p : Cross.located v (x+i*s*m) k) (lo : K ≤ Trio.mid k) (hi : k ≤ K)
    (t0 : 0 ≤ t) (te : t^4=(i:ℝ)*(384*s*m:ℝ))
    (d : 16*(Trio.date x:ℝ)^3 ≤ (K:ℝ)^8)
    (he : h=(Trio.date x+58*(K:ℝ)^2)/(3*(K:ℝ)^3)) :
    t ≤ Trio.mid k ∧ (Trio.mid k:ℝ) ≤ t+h := by
  have b := Rigid.slot_cap (by omega : 2 ≤ v) p
  have g := Trio.scaled k
  have z := Rigid.upper_W v k
  have m0 := mul_le_mul_of_nonneg_right (show (k:ℤ) ≤ K by omega)
    (show (0:ℤ) ≤ (v:ℤ)*(v+1) by positivity)
  have r0 : 20*(v:ℤ)*(v+1) ≤ K := by exact_mod_cast r
  have w := mul_le_mul_of_nonneg_left r0 (Int.natCast_nonneg K)
  have kh : (Trio.mid k:ℤ) ≤ 2*(K:ℤ)+1 := by unfold Trio.mid;omega
  have lx : (K:ℤ)^2 ≤ (Trio.mid k:ℤ)^2 :=
    pow_le_pow_left₀ (Int.natCast_nonneg K) (by omega) 2
  have a := mul_le_mul_of_nonneg_left (show (2048:ℤ) ≤ K by omega) (Int.natCast_nonneg K)
  have xh : (5:ℤ) ≤ Trio.mid k := by omega
  push_cast at b
  have ra : (i:ℤ)*(384*s*m:ℤ) ≤ (Trio.mid k:ℤ)^4 := by
    linarith only [b.2,g,z,m0,w,kh,lx,a,Int.natCast_nonneg x,show (2048:ℤ) ≤ K by omega]
  have rb : (Trio.mid k:ℤ)^4 ≤ i*(384*s*m:ℤ)+Trio.date x+58*(Trio.mid k:ℤ)^2 := by
    unfold Trio.date
    push_cast
    linarith only [g,b.1,xh]
  have l0 : (2048:ℝ) ≤ K := by exact_mod_cast l
  refine range l0 (by positivity) (refine_d l0 d) he (by exact_mod_cast lo) t0 ?_ ?_
  · rw [te]; exact_mod_cast ra
  rw [te];exact_mod_cast rb


variable {x v m s : ℕ} {u : ℕ → ℕ}
theorem radius2 (hv : 7 ≤ v) (hm : 1 ≤ m) (p : Cross.path v x m u)
    (e : K=u (v+1)) (far : 16*v < K) (high : 100000 ≤ K) : K^8 < 16*(date x)^3 := by
  by_contra! bad
  let s := (v+1)/8
  let r := root 2
  let q := r^2
  let t := root (384*s*m)
  let h := (date x+58*(K:ℝ)^2)/(3*(K:ℝ)^3)
  have f : Powers r q := ⟨root_pos 2,rfl,by
    unfold q r
    rw [← pow_mul,show 2*2=4 by rfl,root_eq]
    norm_num⟩
  have rp := f.pos
  have qp : 0 ≤ q := sq_nonneg _
  have tp : 0 ≤ t := root_pos _
  have r4 : r^4=2 := by unfold r;rw [root_eq];norm_num
  have q4 : q^4=4 := by rw [show q^4=(q^2)^2 by ring,f.next];norm_num
  have t4 : t^4=384*s*(m:ℝ) := by unfold t;rw [root_eq];push_cast;rfl
  have l : 2048 ≤ K := by subst K;exact Fence.ge2048 (by omega) hm p far
  have s0 : 8*s ≤ v+1 := by unfold s;omega
  have ns : v+1 ≤ 15*s := by unfold s;omega
  have hi := start hv p e l s0 ns
  have cap : 20*v*(v+1) ≤ K :=
    (frame (by omega) hm p e far (s:=(v+1)/3) (by omega) (by omega)).2.1
  have z : 16*(date x:ℝ)^3 ≤ (K:ℝ)^8 := by exact_mod_cast bad
  have cover (i : ℕ) (a : 1 ≤ i) (b : i ≤ 8) :
      K ≤ mid (u (i*s)) ∧ u (i*s) ≤ K ∧ mid (u (i*s)) ≤ 2*K+1 := by
    have small : s ≤ i*s := by simpa using Nat.mul_le_mul_right s a
    have tall : i*s ≤ v+1 := (Nat.mul_le_mul_right s b).trans s0
    have low := Cross.path_mono p small tall
    have high := Cross.path_mono p tall le_rfl
    unfold mid at *
    omega
  have near (i : ℕ) (a : 1 ≤ i) (b : i ≤ 8) (U : ℝ) (up : 0 ≤ U)
      (pow : U^4=i*(384*s*m:ℝ)) : U ≤ mid (u (i*s)) ∧ (mid (u (i*s)):ℝ) ≤ U+h :=
    fine l hv cap (p (i*s) ((Nat.mul_le_mul_right s b).trans s0)) (cover i a b).1
      (cover i a b).2.1 up pow z rfl
  refine prevent f l (refine_h (by exact_mod_cast high) (by positivity) z rfl) (h:=h)
    (by unfold h;positivity)
    (near 1 (by decide) (by decide) t tp ?_)
    (near 2 (by decide) (by decide) (r*t) (by positivity) ?_)
    (near 4 (by decide) (by decide) (q*t) (by positivity) ?_)
    (near 8 (by decide) (by decide) (r*q*t) (by positivity) ?_)
    (cover 1 (by decide) (by decide)).2.2 (cover 2 (by decide) (by decide)).2.2
    (cover 4 (by decide) (by decide)).2.2 (cover 8 (by decide) (by decide)).2.2 ⟨_,rfl⟩
  · simpa using t4
  · rw [mul_pow,r4,t4];norm_num
  · rw [mul_pow,q4,t4];norm_num
  rw [mul_pow,mul_pow,q4,r4,t4];norm_num

theorem reach2 (hv : 7 ≤ v) (hm : 1 ≤ m) (p : Cross.path v x m u)
    (e : K=u (v+1)) (far : 16*v < K) (high : 100000 ≤ K) : K^2 < 16*(u 0+2)^3 := by
  have h := radius2 hv hm p e far high
  have fit := (any_box (by omega : 2 ≤ v) (p 0 (by omega))).2
  rw [zero_mul,add_zero] at fit
  have b : date x ≤ 16*(u 0+2)^4 := by unfold date;unfold Bend.stamp at fit;omega
  by_contra! bad
  linarith only [h,Nat.pow_le_pow_left b 3,Nat.pow_le_pow_left bad 4]

end A366724.Radical
#print axioms A366724.Radical.reach2
