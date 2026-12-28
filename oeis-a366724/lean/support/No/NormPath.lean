import NormApprox

namespace A366724.Radical
open Trio
variable {x v K m s : ℕ} {u : ℕ → ℕ}

theorem start (hv : 7 ≤ v) (p : Cross.path v x m u)
    (e : K=u (v+1)) (l : 2048 ≤ K)
    (sm : 8*s ≤ v+1) (many : v+1 ≤ 15*s) :
    K ≤ mid (u s) := by
  have a := Bend.compare (by omega : 3 ≤ v) p e (j:=s) (by omega)
    (by decide : 1 ≤ 1) (by decide : 1 ≤ 15) (by omega)
  by_contra! bad
  unfold mid at bad
  have b := Nat.pow_le_pow_left (show 200*(u s+2) ≤ 101*K by omega) 4
  linarith only [a,b,Nat.zero_le (K^4)]

theorem radius (hv : 7 ≤ v) (hm : 1 ≤ m) (p : Cross.path v x m u)
    (e : K=u (v+1)) (far : 16*v < K) : K^8 < 256*(date x)^3 := by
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
  have z : 256*(date x:ℝ)^3 ≤ (K:ℝ)^8 := by exact_mod_cast bad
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
    middle l hv cap (p (i*s) ((Nat.mul_le_mul_right s b).trans s0)) (cover i a b).1
      (cover i a b).2.1 up pow z rfl
  refine prevent f l (small_h (by exact_mod_cast l) (by positivity) z rfl) (h:=h)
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

theorem reach (hv : 7 ≤ v) (hm : 1 ≤ m) (p : Cross.path v x m u)
    (e : K=u (v+1)) (far : 16*v < K) : K^2 < 32*(u 0+2)^3 := by
  have h := radius hv hm p e far
  have fit := (any_box (by omega : 2 ≤ v) (p 0 (by omega))).2
  rw [zero_mul,add_zero] at fit
  have b : date x ≤ 16*(u 0+2)^4 := by unfold date;unfold Bend.stamp at fit;omega
  by_contra! bad
  linarith only [h,Nat.pow_le_pow_left b 3,Nat.pow_le_pow_left bad 4]

end A366724.Radical
#check @A366724.Radical.reach
#print axioms A366724.Radical.radius
#print axioms A366724.Radical.reach
