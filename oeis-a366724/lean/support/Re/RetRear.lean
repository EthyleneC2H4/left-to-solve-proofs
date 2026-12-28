import RetSingle
namespace A366724.Return
open Local RowTest
variable {k K v x m y L : ℕ}

theorem root_room (high : 500 ≤ K) (hm : 500 ≤ m) (low : 100*m ≤ 7*K^2) :
    ∃ j, 17 ≤ j ∧ 4*j ≤ K ∧ 20*(j+3)^2 ≤ 19*m ∧
      2*m ≤ j*(K-2-j) ∧ 2*m < j^3 := by
  let j := Nat.sqrt (16*m/25)
  have a : j^2 ≤ 16*m/25 := Nat.le_sqrt'.mp (show j ≤ Nat.sqrt _ from le_rfl)
  have b : 16*m/25 < (j+1)^2 := Nat.sqrt_lt'.mp (show Nat.sqrt _ < j+1 from Nat.lt_succ_self j)
  have c : 17 ≤ j := Nat.le_sqrt'.mpr (by norm_num; omega)
  have d : 4*j ≤ K := by
    by_contra! bad
    have w := Nat.pow_lt_pow_left bad (by decide : 2 ≠ 0)
    linarith only [w,low,show 25*j^2 ≤ 16*m by omega,Nat.zero_le (K^2)]
  have e : 20*(j+3)^2 ≤ 19*m := by
    have t := Nat.mul_le_mul c (Nat.le_refl j)
    linarith only [show 25*j^2 ≤ 16*m by omega,t,c]
  have g : 5*m ≤ 9*j^2 := by
    have t := Nat.mul_le_mul c (Nat.le_refl j)
    linarith only [show 16*m < 25*(j+1)^2 by omega,t,c]
  have z : 2*m < j^3 := by
    linarith only [g,Nat.mul_le_mul_right (j^2) c,c,Nat.mul_le_mul c c]
  refine ⟨j,c,d,e,?_,z⟩
  by_contra! sm
  have w := Nat.pow_lt_pow_left sm (by decide : 2 ≠ 0)
  have sec : 74*K ≤ 100*(K-2-j) := by omega
  have scale := Nat.mul_le_mul g (Nat.pow_le_pow_left sec 2)
  have broad := Nat.mul_le_mul_left m low
  rw [mul_pow] at w
  linarith only [w,scale,broad,Nat.zero_le (m^2)]

theorem away (g : Grid k m true L) (high : 2048 ≤ k+1)
    (hm : 500 ≤ m) (cost : 40*m ≤ 9*(k+1)^2) : 40*L < 19*m*(k+1) := by
  let K := k+1
  have l : 500 ≤ K := by unfold K;omega
  have kp : K ≤ k+1 := le_rfl
  have kk : k ≤ K := Nat.le_succ k
  change 40*m ≤ 9*K^2 at cost
  rcases le_or_gt (100*m) (7*K^2) with low|low
  · obtain ⟨j,c,d,e,s,z⟩ := root_room l hm low
    have a := wide g (by omega) (show 2 ≤ j by omega) (by omega)
      (s.trans (Nat.mul_le_mul_left _ (by unfold K;omega))) z
    exact bounded_end (by omega) (by omega) kk e a
  have km : K ≤ m := by
    linarith only [low,Nat.mul_le_mul_left K l,l]
  rcases le_or_gt (K^2) (10*m) with a|a
  · exact short_grid (K:=K) g l kp kk km a cost (Or.inl rfl)
  exact short_grid (K:=K) g l kp kk km (D:=2*m) (by omega) (by omega) (Or.inr ⟨rfl,by omega⟩)

theorem toward (c : Single k v x m) (vk : v ≤ k)
    (e : x+(k-v)+L = start k+Local.span k (k+1))
    (ly : y ≤ L) (yc : y ≡ L [MOD m]) (ky : k ≤ y) :
    ∃ t, t+(k-v)+y = start k+Local.span k (k+1) ∧ Local.pos v t := by
  obtain ⟨i,hi⟩ := (Nat.modEq_iff_dvd' ly).mp yc
  rw [mul_comm] at hi
  have step := start_step k (by have := c.low;omega)
  rw [span_step,show k+1-k=1 by omega,mul_one] at e ⊢
  exact ⟨x+i*m,by omega,c.prior i (by omega)⟩

theorem rear (q : Single k v x m) (mh : 500 ≤ m) (cap : 40*m ≤ 9*(k+1)^2) :
    start (k+1) ≤ x+((v+2)/2)*m := by
  by_contra! bad
  let L := start k+Local.span k (k+1)-(x+(k-v))
  have big := q.big
  have c := q.close
  have a := q.va
  have s := start_step k (by omega)
  have e : Local.span k (k+1)=Local.span k k+k := by
    rw [span_step,show k+1-k=1 by omega,mul_one]
  have u : x+(k-v)+L=start k+Local.span k (k+1) := by unfold L;omega
  have z : v*m ≤ 2*L := by
    have t := Nat.mul_le_mul_right m (show v ≤ 2*((v+2)/2) by omega)
    rw [mul_assoc] at t
    omega
  have g : Grid k m true L := by
    intro y h t p
    obtain ⟨w,w0,w1⟩ := toward q a u t p h
    have base := q.lo
    exact pass_of q.low a w1 (by simp only [orient,↓reduceIte];omega)
  have t := away g big mh cap
  linarith only [t,z,Nat.mul_le_mul_right m c,Nat.zero_le (m*(k+1))]

end A366724.Return
#print axioms A366724.Return.rear
