import RetGrade
namespace A366724.Return
open Local Orbit
variable {s : ℕ → ℕ} {R : ℕ → ℕ → ℕ} {K k v x m z H a J : ℕ}

theorem new_reach (p : Single k v x m) (big : (k+1)^3 ≤ 6*a*m) :
    start (k+1) ≤ x+a*m := by
  have b := p.big
  have e := Arc.rate_closed (by omega : 2 ≤ k)
  have t : 6*Arc.rate k ≤ (k+1)^3 := by
    unfold Quartic.Q at e
    exact_mod_cast (show 6*(Arc.rate k:ℤ) ≤ ((k:ℤ)+1)^3 by
      linarith only [e,show (2047:ℤ) ≤ k by omega])
  have l := p.lo
  rw [Arc.inc_start (by omega : 2 ≤ k)]
  rw [mul_assoc] at big
  omega

theorem single_stop (c : Crossing s (k+1) v x m z)
    (p : Phase s R (k+1) (start (k+1)) z H)
    (u : Straight s (start (k+1)) z (k+1) v) (g : Single k v x m)
    (small : 16*H^2 < k+1) : False := by
  let K := k+1
  have b : 2048 ≤ K := g.big
  have d : 97*K ≤ 100*v := g.close
  have e : 25*m ≤ 9*K^2 := g.cap
  have t := grade_small b small
  rcases le_or_gt (40*m) (9*K^2) with lo|lo
  · have l : H < v := by omega
    have step := c.step_size p l
    have r := rear g (by omega) lo
    have a := gained c p (J:=2*K/5) u r (by omega) (by omega) (by omega) (by change 2*_ ≤ K+2;omega)
    exact first_ray a b c.step t (by omega) lo
  rcases le_or_gt (4*m) (K^2) with z'|z'
  · let a := (3*K+3)/4
    have size : K^3 ≤ 6*a*m := by
      have v0 := Nat.mul_le_mul (show 3*K ≤ 4*a by unfold a;omega) lo.le
      linarith only [v0,Nat.zero_le (K^3)]
    have r := new_reach g size
    have a0 : a < v := by unfold a;omega
    have f := gained c p (J:=21*K/100) u r a0 (by unfold a;omega)
      (by omega) (by change 2*_ ≤ K+2;omega)
    exact second_ray f b t (Or.inl ⟨z',by omega⟩) lo.le e
  let a := (2*K+2)/3
  have size : K^3 ≤ 6*a*m := by
    have v0 := Nat.mul_le_mul (show 2*K ≤ 3*a by unfold a;omega) z'.le
    linarith only [v0]
  have r := new_reach g size
  have a0 : a < v := by unfold a;omega
  have f := gained c p (J:=29*K/100) u r a0 (by unfold a;omega)
    (by omega) (by change 2*_ ≤ K+2;omega)
  exact second_ray f b t (Or.inr (by omega)) lo.le e

theorem stop (c : Crossing s K v x m z) (p : Phase s R K (start K) z H)
    (u : Straight s (start K) z K v) (large : 2048 ≤ K) (high : K ≤ 16*v^2)
    (small : 16*H^2 < K) : False := by
  cases K with
  | zero => omega
  | succ k => exact single_stop c p u (fit_single (border c large high)) small

end A366724.Return
#check @A366724.Return.stop
#print axioms A366724.Return.stop
