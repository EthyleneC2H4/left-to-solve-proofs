import DyadicThree
namespace A366724.Dyadic
variable {k R E L : ℤ}

theorem growth (y : 2^48 ≤ k) (lp : 1000 ≤ L)
    (q : k^2 ≤ 60000000*L^3+50000*L*E) (f : E ≤ 10000*k) :
    k^2 ≤ 2^42*L^3 := by
  have kp : 0 < k := lt_of_lt_of_le (by decide) y
  have t : 0 ≤ L := by omega
  by_cases g : k ≤ 1000000000*L
  · have j := pow_le_pow_left₀ kp.le g 3
    have h := mul_le_mul_of_nonneg_right y (sq_nonneg k)
    linarith only [j,h,pow_nonneg t 3]
  have w := mul_le_mul_of_nonneg_left f t
  have j := mul_lt_mul_of_pos_right (lt_of_not_ge g) kp
  linarith only [j,q,w,pow_nonneg t 3]

theorem power_max (y : 2^48 ≤ k) (lp : 1000 ≤ L) (g : k^2 ≤ 2^42*L^3)
    (j : L*k^2 ≤ R+1000*k^2) : k^8 ≤ 2^45*R^3 := by
  have kp : 0 < k := lt_of_lt_of_le (by decide) y
  have u : 2000 ≤ L := by
    by_contra! bad
    have s := pow_le_pow_left₀ (show 0 ≤ L by omega) bad.le 3
    have t := pow_le_pow_left₀ (by decide : (0:ℤ) ≤ 2^48) y 2
    linarith only [t,s,g]
  have h : L*k^2 ≤ 2*R := by
    linarith only [j,mul_le_mul_of_nonneg_right u (sq_nonneg k)]
  have f := pow_le_pow_left₀ (mul_nonneg (show 0 ≤ L by omega) (sq_nonneg k)) h 3
  linarith only [f,mul_le_mul_of_nonneg_right g (pow_nonneg kp.le 6)]

theorem wide (y : 2^48 ≤ k) (r : 0 ≤ R) (e : 0 ≤ E) (f : E ≤ 10000*k) :
    let d := R/(k^2)+1000
    Scale k R E d ∧ d*k^2 ≤ R+1000*k^2 := by
  have kk : 10000 ≤ k := le_trans (by decide) y
  have kp : 0 < k := by omega
  have tp : 0 < k^2 := by positivity
  have a := Int.ediv_mul_le R tp.ne'
  have b := Int.emod_lt_of_pos R tp
  have g := Int.emod_add_ediv_mul R (k^2)
  have t := Int.ediv_nonneg r tp.le
  dsimp only
  refine ⟨⟨by omega,r,e,?_,by omega,?_⟩,?_⟩
  · linarith only [f,mul_le_mul_of_nonneg_right kk kp.le]
  · linarith only [b,g,tp]
  linarith only [a]

end A366724.Dyadic
#print axioms A366724.Dyadic.power_max
#print axioms A366724.Dyadic.wide
