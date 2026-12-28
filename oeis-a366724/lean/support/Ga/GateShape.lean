import GateTransfer
import GateAll

namespace A366724.Bay
open Contact Secant

variable {a m d p q k i j : ℕ}

theorem force_scale (e : Hit a m m) (y : 50000 < m) :
    9*m ≤ 2*a ∧ 57*m^4 < total a m m := by
  let x : ℤ := 2*a+1-(m:ℤ)
  have g : plane x m=0 := actual_plane e
  have y1 : 100 ≤ (m:ℤ) := by omega
  have u : 8*(m:ℤ)<x := by
    have c : 8*(m:ℤ)^3+29*x-192 > 0 := by
      have t : 100^2 ≤ (m:ℤ)^2 := pow_le_pow_left₀ (by decide) y1 2
      have j : 0 ≤ x+m := by unfold x;omega
      nlinarith [mul_le_mul_of_nonneg_right t (show 0 ≤ (m:ℤ) by omega)]
    have z : (x-8*m)*((x+4*m)^2+(m:ℤ)^2)=8*(m:ℤ)^3+29*x-192 := by
      unfold plane at g;linear_combination g
    rw [← z] at c
    exact sub_pos.mp (pos_of_mul_pos_left c (by positivity))
  have l : 456*(m:ℤ)^2 < J x m := by
    have t : 100^2 ≤ (m:ℤ)^2 := pow_le_pow_left₀ (by decide) y1 2
    unfold J
    nlinarith [mul_lt_mul_of_pos_right u (by omega : 0 < (m:ℤ))]
  have v : 8*(total a m m:ℤ)=(m:ℤ)^2*J x m := by
    have t := (Pair.Ray.square ⟨Or.inl rfl⟩ e)
    have k := congrArg (fun n : ℕ ↦ (n:ℤ)) t
    simp only [Nat.cast_mul,Nat.cast_pow,Nat.cast_ofNat,Int.natCast_natAbs,abs_of_pos (j_pos e)] at k
    unfold x
    rw [gap_value]
    linear_combination 2*k
  have w : 57*(m:ℤ)^4 < total a m m := by
    have k := mul_lt_mul_of_pos_left l (by positivity : 0 < (m:ℤ)^2)
    linarith only [v,k]
  exact ⟨by unfold x at u;omega,by exact_mod_cast w⟩

theorem large_m (t : Pair.Distribution a m d p q) (x : 50000 < p) : 50000 < m := by
  obtain ⟨r,k,_,u,v,_,y,_⟩ := t.kind
  rw [y]
  exact (x.trans_le (Nat.le_self_pow v.ne' p)).trans_le (Nat.le_mul_of_pos_right _ (by omega))

theorem new_pair (h : Reviewed) (e : Hit a m d)
    (hp : p.Prime) (hq : q.Prime) (w : total a m d ∣ p^i*q^j) :
    d=m ∧ 50000 < p ∧ 50000 < q ∧ 50000 < m ∧ 9*m ≤ 2*a ∧ 57*m^4 < total a m d := by
  obtain ⟨u,t,v⟩ := pair_beyond h Check.all_bases e hp hq w
  subst d
  have y : 50000 < m := by
    rcases Pair.detailed e hp hq w with b|b
    · exact large_m b t
    exact large_m b v
  exact ⟨rfl,t,v,y,force_scale e y⟩

end A366724.Bay
#print axioms A366724.Bay.new_pair
