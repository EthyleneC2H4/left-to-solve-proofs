import RetExtra
import RetRotor
import TwinTop
namespace A366724.Return.Ring
open Local Arc Steep
variable {v K A x m B H n k r h : ℕ}
theorem band_lock (high : 3000 ≤ K) (hv : 2 ≤ v)
    (p : ∀ i, x+i*m < start K → pos v (x+i*m)) (pos : 1 ≤ m)
    (vx : v+2 ≤ B) (w : r ≤ 2*(B-v-2))
    (le : x < start B) (bk : B+2*h ≤ K) (hi : start K ≤ x+(v+1)*m)
    (s : B ≤ k) (e : k < B+2*h)
    (l : rate k ≤ n*m) (u : n*m ≤ rate (k+1))
    (small : 204*h*K^2 < 25*(v*r^2))
    (big : 4*m < h*B^2*h) : False := by
  have hole := old_avoids hv pos (fun i hi ↦ p i (hi.trans_le (start_mono bk))) vx w le ((start_mono bk).trans hi)
  refine obstruct (n:=n) (by omega) le.le hole pos big ?_
  intro i il
  have t : 8*rate (B+i) < 8*(n*m)+v*r^2 := by
    rcases le_or_gt (B+i) k with a|a
    · have r0 := (slope hv (by omega : v ≤ B+i) a (by omega : k ≤ K)).1
      linarith only [r0,l,small,Nat.zero_le ((k-(B+i))*v^2),Nat.zero_le (h*K^2)]
    have t := rise_bound high (by omega : 2 ≤ k) a.le (by omega)
    have z := Nat.mul_le_mul_right (K^2) (show B+i-k ≤ 2*h by omega)
    linarith only [small,t,z,l]
  refine ⟨t,?_⟩
  rcases le_or_gt (k+1) (B+i) with a|a
  · have r0 := (slope hv (by omega : v ≤ k+1) a (by omega : B+i ≤ K)).1
    linarith only [r0,u,small,Nat.zero_le ((B+i-(k+1))*v^2),Nat.zero_le (h*K^2)]
  have t := rise_bound high (by omega : 2 ≤ B+i) a.le (by omega)
  have z := Nat.mul_le_mul_right (K^2) (show k+1-(B+i) ≤ 2*h by omega)
  linarith only [small,t,z,u]

theorem forbid (high : 3000 ≤ K) (hv : 2 ≤ v)
    (p : ∀ i, x+i*m < start K → pos v (x+i*m)) (pos : 1 ≤ m)
    (vx : v+2 ≤ H) (w : r ≤ 2*(H-v-2))
    (le : x < start H) (hk : H+2*h ≤ K) (hi : start K ≤ x+(v+1)*m)
    (room : rate H+m ≤ rate (K-1))
    (small : 204*h*K^2 < 25*(v*r^2))
    (big : 4*m < h*H^2*h) : False := by
  let n := rate H/m+1
  have lc : rate H < n*m := (Nat.div_lt_iff_lt_mul pos).mp (Nat.lt_succ_self _)
  have uc : n*m ≤ rate H+m := by
    unfold n;rw [Nat.succ_mul];exact Nat.add_le_add_right (Nat.div_mul_le_self _ _) _
  have hp : 0 < h := by by_contra! z;rw [show h=0 by omega,zero_mul,zero_mul] at big;omega
  obtain ⟨k,a,b,c,d⟩ := Lanes.bracket (show H ≤ K-1 by omega) lc (uc.trans room)
  let B := max H (k+1-2*h)
  have lb : H ≤ B := le_max_left _ _
  have bk : B+2*h ≤ K := by unfold B;omega
  refine band_lock (B:=B) high hv p pos (by omega) (by omega : r ≤ 2*(B-v-2))
    (le.trans_le (start_mono lb)) bk hi (by unfold B;omega : B ≤ k)
    (by unfold B;omega) c d small ?_
  exact lt_of_lt_of_le big (Nat.mul_le_mul_right _
    (Nat.mul_le_mul_left _ (Nat.pow_le_pow_left lb _)))

theorem band (high : 3000 ≤ K) (hv : 2 ≤ v)
    (p : ∀ i, x+i*m < start K → pos v (x+i*m)) (pos : 1 ≤ m)
    (vx : v+2 ≤ B) (w : r ≤ 2*(B-v-2))
    (le : x < start B) (bk : B+2*h ≤ K) (hi : start K ≤ x+(v+1)*m)
    (middle : k+1=B+h)
    (l : rate k ≤ n*m) (u : n*m ≤ rate (k+1))
    (_hm : 0 < h)
    (small : 102*h*K^2 < 25*(v*r^2))
    (big : 4*m < h*B^2*h) : False := by
  have hole := old_avoids hv pos (fun i hi ↦ p i (hi.trans_le (start_mono bk))) vx w le ((start_mono bk).trans hi)
  refine obstruct (n:=n) (by omega) le.le hole pos big ?_
  intro i il
  have t : 8*rate (B+i) < 8*(n*m)+v*r^2 := by
    rcases le_or_gt (B+i) k with a|a
    · have r0 := (slope hv (by omega : v ≤ B+i) a (by omega : k ≤ K)).1
      linarith only [r0,l,small,Nat.zero_le ((k-(B+i))*v^2),Nat.zero_le (h*K^2)]
    have t := rise_bound high (by omega : 2 ≤ k) a.le (by omega)
    have z := Nat.mul_le_mul_right (K^2) (show B+i-k ≤ h by omega)
    linarith only [small,t,z,l]
  refine ⟨t,?_⟩
  rcases le_or_gt (k+1) (B+i) with a|a
  · have r0 := (slope hv (by omega : v ≤ k+1) a (by omega : B+i ≤ K)).1
    linarith only [r0,u,small,Nat.zero_le ((B+i-(k+1))*v^2),Nat.zero_le (h*K^2)]
  have t := rise_bound high (by omega : 2 ≤ B+i) a.le (by omega)
  have z := Nat.mul_le_mul_right (K^2) (show k+1-(B+i) ≤ h by omega)
  linarith only [small,t,z,u]


theorem blocks (high : 3000 ≤ K) (hv : 2 ≤ v)
    (p : ∀ i, x+i*m < start K → pos v (x+i*m)) (pos : 1 ≤ m)
    (vx : v+2 ≤ H) (w : r ≤ 2*(H-v-2))
    (le : x < start H) (hk : H+2*h ≤ K) (hi : start K ≤ x+(v+1)*m)
    (room : rate (H+h)+m ≤ rate (K-h))
    (small : 102*h*K^2 < 25*(v*r^2)) (big : 4*m < h*H^2*h) : False := by
  let n := rate (H+h)/m+1
  have lc : rate (H+h) < n*m := (Nat.div_lt_iff_lt_mul pos).mp (Nat.lt_succ_self _)
  have uc : n*m ≤ rate (H+h)+m := by
    unfold n;rw [Nat.succ_mul];exact Nat.add_le_add_right (Nat.div_mul_le_self _ _) _
  have hp : 0 < h := by by_contra! z;rw [show h=0 by omega,zero_mul,zero_mul] at big;omega
  obtain ⟨k,a,b,c,d⟩ := Lanes.bracket (show H+h ≤ K-h by omega) lc (uc.trans room)
  let B := k+1-h
  have lb : H ≤ B := by unfold B;omega
  have bk : B+2*h ≤ K := by unfold B;omega
  refine band (B:=B) high hv p pos (by omega) (by omega : r ≤ 2*(B-v-2))
    (le.trans_le (start_mono lb)) bk hi (by unfold B;omega) c d hp small ?_
  exact lt_of_lt_of_le big (Nat.mul_le_mul_right _
    (Nat.mul_le_mul_left _ (Nat.pow_le_pow_left lb _)))

end A366724.Return.Ring
#print axioms A366724.Return.Ring.blocks
#print axioms A366724.Return.Ring.forbid
