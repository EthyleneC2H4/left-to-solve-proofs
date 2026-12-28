import Twin14

namespace A366724.TwoArc
open Local Arc Steep
variable {v K x m A h r : ℕ} {u : ℕ → ℕ}

theorem budget (large : 3000 ≤ K) (vk : 11*K ≤ 12*v) (va : v ≤ A) (ak : A < K)
    (lo : start A ≤ x) (hi : x+(v+1)*m < start (K+1)) :
    200*m ≤ 37*(K-A+1)*K^2 := by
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
    have b := mul_le_mul_of_nonneg_right (show (3000:ℤ) ≤ K by omega) (sq_nonneg (K:ℤ))
    unfold Quartic.Q at a
    exact_mod_cast (show 1000*(rate K:ℤ) ≤ 168*(K:ℤ)^3 by
      linarith only [a,b,show (3000:ℤ) ≤ K by omega,sq_nonneg (K:ℤ)])
  apply Nat.le_of_mul_le_mul_right _ (by omega : 0 < K)
  linarith only [rem,Nat.mul_le_mul_left (K-A+1) rc,Nat.mul_le_mul_right m vk,Nat.zero_le ((K-A+1)*K^3)]



theorem total2 (wide : 2 ≤ r) (kr : K=v+r) (small : r ≤ v)
    (top : 24*((v:ℤ)+1)*m ≤ Quartic.P K+Rigid.W v K-Quartic.P v) :
    6*m ≤ (r+2)*K^2 := by
  let a : ℤ := (r:ℤ)-2
  let b : ℤ := (v:ℤ)-r
  have ap : 0 ≤ a := by unfold a;omega
  have bp : 0 ≤ b := by unfold b;omega
  have ok : Quartic.P K+Rigid.W v K-Quartic.P v ≤
      4*((v:ℤ)+1)*(r+2:ℤ)*(K:ℤ)^2 := by
    unfold Quartic.P Rigid.W
    rw [show (K:ℤ)=2*a+b+4 by unfold a b;omega,show (v:ℤ)=a+b+2 by unfold a b;omega,
      show (r:ℤ)=a+2 by unfold a;omega]
    apply sub_nonneg.mp
    ring_nf
    positivity
  suffices 6*(m:ℤ) ≤ (r+2:ℤ)*(K:ℤ)^2 by exact_mod_cast this
  apply le_of_mul_le_mul_left _ (show (0:ℤ) < (v:ℤ)+1 by positivity)
  linarith only [ok,top]


theorem sharp (high : 25000 ≤ K) (hv : 2 ≤ v) (hm : 1 ≤ m)
    (p : Cross.path v x m u) (e : K=u (v+1)) (near : K ≤ 16*v) :
    (K-v)^3 ≤ 14*K^2 := by
  by_contra! big
  let r := K-v
  have prev := Steep.cubic hv hm p e near
  have a := as_pos (p 0 (by omega))
  rw [zero_mul,add_zero] at a
  have b := as_pos (p _ le_rfl)
  rw [← e] at b
  have vk : v ≤ K := b.2.1
  have kr : K=v+r := by unfold r;omega
  have va := a.2.1
  have ak : u 0 < K := by have := Cross.mixed hv hm p;omega
  have rv : r ≤ v := by
    by_contra! bad
    have t := Nat.pow_lt_pow_left (show K < 2*r by omega) (by decide : 3 ≠ 0)
    have z : r^3 ≤ 400*K^2 := prev
    linarith only [t,z,Nat.mul_le_mul_right (K^2) high,Nat.zero_le (K^2)]
  have rp : 2060 ≤ r := (choose high big).1
  obtain ⟨d,w⟩ := Rigid.ends hv hm p e
  have path : line v x m := fun i h ↦ (as_pos (p i h)).1
  have tr : Track K v (u 0) x m r :=
    ⟨high,hv,path,hm,va,ak,kr,prev,a.2.2.1,a.2.2.2,b.2.2.1,b.2.2.2,
      total2 (by omega) kr rv w,lower_m rv kr (by omega) d⟩
  exact big.not_ge tr.fourteen

theorem ratio (high : 25000 ≤ K) (_vk : v ≤ K) (small : (K-v)^3 ≤ 14*K^2) :
    12*(K-v) ≤ K := by
  by_contra! bad
  have p := Nat.pow_lt_pow_left bad (by decide : 3 ≠ 0)
  linarith only [p,Nat.mul_le_mul_right (K^2) high,small,Nat.zero_le (K^2)]

theorem size (high : 25000 ≤ K) (_vk : v ≤ K) (small : 12*(K-v) ≤ K)
    (cap : 6*m ≤ (K-v+2)*K^2) : 55*m ≤ v^3 := by
  have f := Nat.pow_le_pow_left (show 11*K ≤ 12*v by omega) 3
  have z := Nat.mul_le_mul_right (K^2) small
  have w := Nat.mul_le_mul_right (K^2) high
  linarith only [cap,f,z,w,Nat.zero_le (K^2)]

end A366724.TwoArc
#print axioms A366724.TwoArc.sharp
#print axioms A366724.TwoArc.size
