import StridePress
import StrideProduct
namespace A366724.Step
open RowTest
variable {k m L p x : ℕ}

theorem impossible (big : 250000 ≤ k) (hm : 1 ≤ m) (budget : 6*m ≤ 2*(x+27)*k^2)
    (thin : 500000*(x+27)^3 ≤ k^2)
    (est : ∀ i : ℕ, i ≤ 27 → k < 6*(x+i)*((x+i).gcd (6*m))^2) : False := by
  let P := x+27
  let C := 6^28*4*(Nat.factorial 27)^2
  have t : k^28 ≤ (6*P)^28*(6*m*Nat.factorial 27)^2 := by
    apply combine (x:=x) (n:=27) (by omega)
    intro i hi
    exact (est i hi).trans_le (Nat.mul_le_mul_right _ (by unfold P;omega))
  have g := Nat.mul_le_mul_left ((6*P)^28)
    (Nat.pow_le_pow_left (Nat.mul_le_mul_right (Nat.factorial 27) budget) 2)
  have a : k^28 ≤ C * P^30 * k^4 := (t.trans g).trans_eq (by unfold C P;ring)
  have b : 500000^10*P^30 ≤ k^20 := by
    have b := Nat.pow_le_pow_left thin 10
    rw [mul_pow,← pow_mul,← pow_mul] at b
    exact b
  have i : C < 500000^10 * k^4 := by
    have y : C < 500000^10 * 250000^4 := by unfold C;decide +kernel
    exact y.trans_le (Nat.mul_le_mul_left _ (Nat.pow_le_pow_left big 4))
  have kp : 0 < k := by omega
  have pp : 0 < P := by unfold P;omega
  have j := Nat.mul_lt_mul_of_pos_right i (show 0 < P^30*k^4 by positivity)
  have f := Nat.mul_le_mul_right (k^8) b
  linarith only [a,j,f]

theorem floor_step (big : 250000 ≤ k) (low : 60*k^2 ≤ m)
    (xe : x=4*m/k^2+2)
    (t : 500000*(x+27)^3 ≤ k^2) {i : ℕ} (ii : i ≤ 27) : Band k m (x+i) := by
  have kp : 0 < k := by omega
  have pre : 240 ≤ 4*m/k^2 :=
    (Nat.le_div_iff_mul_le (by positivity)).mpr (by omega)
  have l : 4*m < (4*m/k^2+1)*k^2 := by
    rw [Nat.succ_mul (4*m/k^2) (k^2)]
    exact Nat.lt_div_mul_add (show 0 < k^2 by positivity)
  have b := Nat.div_mul_le_self (4*m) (k^2)
  have bot : 4*m+k^2 ≤ (x+i)*k^2 := by
    rw [xe]
    linarith only [l,Nat.zero_le (i*k^2)]
  have top : (x+i)*k^2 ≤ 4*m+29*k^2 := by
    rw [xe]
    linarith only [b,Nat.mul_le_mul_right (k^2) ii]
  have thin := (Nat.mul_le_mul_left 500000
    (Nat.pow_le_pow_left (show x+i ≤ x+27 by omega) 3)).trans t
  have cap : 100*(x+i) ≤ k := by
    by_contra! bad
    have z := Nat.pow_lt_pow_left bad (by decide : 2 ≠ 0)
    have u := Nat.mul_le_mul_right ((x+i)^2) (show 1 ≤ x+i by omega)
    linarith only [u,z,thin,Nat.zero_le ((x+i)^2)]
  refine ⟨by omega,by omega,bot,by omega,?_,thin⟩
  have c := Nat.mul_le_mul_right k cap
  have v := Nat.mul_le_mul_left (x+i) big
  linarith only [low,top,c,v,Nat.zero_le (x+i),Nat.zero_le (k^2)]

theorem broad (g : Grid k m false L) (full : Local.span k k ≤ L)
    (big : 250000 ≤ k) (low : 60*k^2 ≤ m) :
    k^2 < 500000*(4*m/k^2+29)^3 := by
  let x := 4*m/k^2+2
  have kp : 0 < k := by omega
  have a : 0 < k^2 := by positivity
  have h := floor_step (x:=x) big low rfl
  by_contra! t
  have tx : 500000*(x+27)^3 ≤ k^2 := t
  have q := (h tx (i:=0) (by decide)).bot
  have b : 6*m ≤ 2*(x+27)*k^2 := by linarith only [q,a,Nat.zero_le m]
  exact impossible big (by omega) b tx (fun _ i ↦ (h tx i).restrict g full)

end A366724.Step
#print axioms A366724.Step.impossible
#print axioms A366724.Step.broad
