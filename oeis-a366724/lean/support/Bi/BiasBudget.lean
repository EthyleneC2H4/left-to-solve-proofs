import ChordWall
namespace A366724.Narrowing
open Local Arc
variable {v K m A x : ℕ} {u : ℕ → ℕ}
theorem total (large : 600 ≤ K) (vk : 3*K ≤ 4*v) (va : v ≤ A) (ak : A < K)
    (lo : start A ≤ x) (hi : x+(v+1)*m < start (K+1)) :
    1000*(v*m) ≤ 168*(K-A+1)*K^3 := by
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
  have rc : 1000*rate K ≤ 168*K^3 := by
    have a := rate_closed (by omega : 2 ≤ K)
    have b := mul_le_mul_of_nonneg_right (show (600:ℤ) ≤ K by omega) (sq_nonneg (K:ℤ))
    unfold Quartic.Q at a
    exact_mod_cast (show 1000*(rate K:ℤ) ≤ 168*(K:ℤ)^3 by
      linarith only [a,b,show (600:ℤ) ≤ K by omega,sq_nonneg (K:ℤ)])
  linarith only [rem,Nat.mul_le_mul_left (K-A+1) rc]

structure Brief (K A m : ℕ) : Prop where
  high : 600 ≤ K
  short : K ≤ A+17
  wide : A+2 ≤ K
  step : 1 ≤ m
  cap : 5*m ≤ (K-A+1)*K^2
  ten : K ≤ A+10 → 1000*m ≤ 187*(K-A+1)*K^2

theorem brief (hv : 2 ≤ v) (hm : 1 ≤ m) (p : Cross.path v x m u)
    (e : K=u (v+1)) (near : K ≤ 16*v) (lo : 600 ≤ K) (hi : K < 25000) :
    Brief K (u 0) m := by
  obtain ⟨_,va,l,_⟩ := as_pos (p 0 (by omega))
  rw [zero_mul,add_zero] at l
  obtain ⟨_,vk,_,en⟩ := as_pos (p _ le_rfl)
  rw [← e] at vk en
  have len := Chord.short_span hv hm p e near lo hi
  have u0 : u 0+2 ≤ K := by have := RowTest.multi hv hm p;omega
  have cap := Rotation.path_cap hv hm p e near lo hi
  have z := (Rigid.dichotomy hv hm p).resolve_right (by omega)
  rw [← e] at z
  have v0 : K ≤ 2*v := by
    by_contra! bad
    have w := Nat.pow_le_pow_left bad.le 2
    have f := Nat.pow_le_pow_left (show 9*K ≤ 10*(K-7) by omega) 2
    linarith only [w,f,z,Nat.zero_le (v^2)]
  have edge := (Rigid.ends hv hm p e).1
  have close := Rotation.mass lo cap v0 vk edge
  have q := total lo close va (by omega) l en
  let r := K-v
  have r0 : 2 ≤ r := by unfold r;omega
  have t : 5*r*(r-1)*K ≤ 12*m := by
    unfold Rigid.distance at edge
    have v1 := mul_le_mul_of_nonneg_left (show 5*(K:ℤ) ≤ 2*((K:ℤ)+1+2*v) by omega)
      (show 0 ≤ ((K:ℤ)-v)*(K-v-1:ℤ) by exact mul_nonneg (by omega) (by omega))
    apply Int.ofNat_le.mp
    unfold r
    push_cast [Nat.cast_sub vk,Nat.cast_sub (show 1 ≤ K-v by omega)] 
    linarith only [v1,edge]
  have kp : 0 < K := by omega
  have rr : 5*r*(r-1) ≤ 50*K := by
    apply Nat.le_of_mul_le_mul_right _ kp
    have h := Rotation.budget lo close va (by omega) l en
    have s := Nat.mul_le_mul_right (K^2) (show K-u 0+1 ≤ 18 by omega)
    linarith only [h,s,t,Nat.zero_le (K^2)]
  have c : 43*K ≤ 50*v := by
    by_contra! bad
    have a : 13*K ≤ 100*(r-1) := by unfold r;omega
    have b := Nat.mul_le_mul a (show 13*K ≤ 100*r by omega)
    linarith only [b,rr,Nat.mul_le_mul_right K lo,kp]
  have cost : 5*m ≤ (K-u 0+1)*K^2 := by
    apply Nat.le_of_mul_le_mul_right _ kp
    linarith only [q,Nat.mul_le_mul_right m c,Nat.zero_le ((K-u 0+1)*K^3)]
  refine ⟨lo,len,u0,hm,cost,?_⟩
  intro short
  have c1 : 9*K ≤ 10*v := by
    by_contra! h
    have y := Nat.mul_le_mul_right (K^2) (show K-u 0+1 ≤ 11 by omega)
    have d : 98*K ≤ 1000*(r-1) := by unfold r;omega
    have e0 := Nat.mul_le_mul d (show 100*K ≤ 1000*r by unfold r;omega)
    have a := Nat.mul_le_mul_right K e0
    have b := Nat.mul_le_mul_right (K^2) lo
    linarith only [t,cost,y,a,b,show 0 < K^2 by positivity]
  apply Nat.le_of_mul_le_mul_right _ kp
  linarith only [Nat.mul_le_mul_right m c1,q,Nat.zero_le ((K-u 0+1)*K^3)]

end A366724.Narrowing
#print axioms A366724.Narrowing.brief
