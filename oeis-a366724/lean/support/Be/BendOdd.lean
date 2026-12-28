import BendBase
namespace A366724.Bend
variable {x y v m K k j i a b n A : ℕ} {u : ℕ → ℕ}

theorem sizes (l : 2048 ≤ K) (u : K^4 < 7*(a+2)^4) (w : 4*K^4 < 7*(b+2)^4) :
    59*K ≤ 100*a ∧ 86*K ≤ 100*b := by
  constructor
  · by_contra! h
    have z := Nat.pow_le_pow_left (show 5*(a+2) ≤ 3*K by omega) 4
    linarith only [z,u,Nat.zero_le (K^4)]
  by_contra! h
  have z := Nat.pow_le_pow_left (show 200*(b+2) ≤ 173*K by omega) 4
  linarith only [z,w,Nat.zero_le (K^4)]

theorem mass (l : 2048 ≤ K) (a0 : 59*K ≤ 100*a) (b0 : 86*K ≤ 100*b) :
    7*(K:ℤ)^2 < 5*(2*core a+core b) ∧ 12*(K:ℤ)*a < 5*(2*core a+core b) := by
  have z : (2048:ℤ) ≤ K := by omega
  have ca := pow_le_pow_left₀ (show 0 ≤ 59*(K:ℤ) by positivity)
    (show 59*(K:ℤ) ≤ 100*(a:ℤ) by omega) 2
  have cb := pow_le_pow_left₀ (show 0 ≤ 86*(K:ℤ) by positivity)
    (show 86*(K:ℤ) ≤ 100*(b:ℤ) by omega) 2
  have t : (100:ℤ) ≤ a := by omega
  unfold core
  constructor <;> linarith only [ca,cb,sq_nonneg (5*(a:ℤ)-3*K),
      sq_nonneg (K:ℤ),t,Int.natCast_nonneg b]

theorem signed (a b : ℕ) :
    (2*core a+core b) ≤ 4*core a^2-core b^2 ∨
    (2*core a+core b) ≤ core b^2-4*core a^2 := by
  obtain ⟨j,h⟩ := parity b
  have pos : 0 ≤ 2*core a+core b ∨ 2*core a+core b < 0 := le_or_gt _ _
  rcases pos with z|z
  · rcases le_or_gt (core a) j with t|t
    · right
      linarith only [mul_nonneg (show 0 ≤ core b-2*core a-1 by omega) z]
    left
    linarith only [mul_nonneg (show 0 ≤ 2*core a-core b-1 by omega) z]
  omega

theorem forbid (l : 2048 ≤ K) (a0 : 59*K ≤ 100*a) (b0 : 86*K ≤ 100*b)
    (endpt : b ≤ K) (sm : 2*(A+2)^2 < K) (hi : 5*err v < 3*K)
    (h1 : core a^2 ≤ stamp x ∧ (stamp x:ℤ) ≤ core a^2+err v*(a:ℤ))
    (h4 : core b^2 ≤ stamp y ∧ (stamp y:ℤ) ≤ core b^2+err v*(b:ℤ))
    (ap : stamp y ≤ 4*stamp x) (bp : 4*stamp x ≤ stamp y+3*(A+2)^4) : False := by
  have e := mass l a0 b0
  have h : 5*(err v:ℤ) < 3*K := by omega
  have z := Int.ofNat_le.mpr bp
  have t := Int.ofNat_le.mpr ap
  have p := Int.ofNat_lt.mpr sm
  push_cast at z t p
  have small := pow_le_pow_left₀ (show 0 ≤ 2*((A:ℤ)+2)^2 by positivity) p.le 2
  have w := mul_le_mul_of_nonneg_right h.le (Int.natCast_nonneg b)
  have u := mul_le_mul_of_nonneg_right h.le (Int.natCast_nonneg a)
  have f := mul_le_mul_of_nonneg_left (show (b:ℤ) ≤ K by omega) (Int.natCast_nonneg K)
  rcases signed a b with q|q
  · linarith only [e.1,z,small,w,f,q,h1.1,h4.2,sq_nonneg (K:ℤ)]
  linarith only [e.2,t,u,q,h1.2,h4.1]

theorem square_or_small (hv : 3 ≤ v) (p : Cross.path v x m u)
    (e : K=u (v+1)) (l : 2048 ≤ K) (sm : 2*(u 0+2)^2 < K) :
    3*K ≤ 5*err v := by
  by_contra! hi
  let j := (v+1)/4
  have jv : 4*j ≤ v+1 := by unfold j;omega
  have many : v+1 ≤ 7*j := by unfold j;omega
  have r := compare hv p e (j:=j) (by omega) (by decide : 1 ≤ 1) (by decide : 1 ≤ 7)
    (by omega)
  have s := compare hv p e jv (by decide : 1 ≤ 4) (by decide : 4 ≤ 7) (by omega)
  obtain ⟨l0,h0⟩ := sizes l (a:=u j) (by omega) s
  have q := Cross.path_mono p jv le_rfl
  rw [← e] at q
  have first := (box hv (p 0 (by omega))).2
  have a := side hv (p j (by omega))
  have b := side hv (p (4*j) jv)
  apply forbid l l0 h0 q sm hi a b
  · unfold stamp
    linarith only [Nat.zero_le x]
  rw [zero_mul,add_zero] at first
  unfold stamp at *
  linarith only [first]

end A366724.Bend
#print axioms A366724.Bend.square_or_small
