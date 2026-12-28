import BendBase
namespace A366724.Bend
open A366724.Cross
variable {x y z w v m K k i a b c d : ℕ} {u : ℕ → ℕ}

theorem descending (hv : 2 ≤ v) (p : located v x a) (q : located v y b)
    (r : located v z c) (ap : x+z=2*y) (ab : a < b)
    (big : 2*(v^2+v-2) < b) : c-b < b-a := by
  by_contra! h
  have g := gap_ceiling hv p q r ap ab h
  have z1 := Nat.mul_le_mul_left b (Nat.pow_le_pow_left (show 1 ≤ b-a by omega) 2)
  norm_num at z1
  omega

theorem fourth (hv : 2 ≤ v) (p : located v w a) (q : located v x b)
    (r : located v y c) (s : located v z d)
    (ap : w+y=2*x) (bp : x+z=2*y) (ab : a < b) (bc : b < c) (cd : c < d)
    (late : 4*v ≤ b) (big : 2*(v^2+v-2) < b) :
    a+3*c+1 ≤ d+3*b := by
  have h := descending hv p q r ap ab big
  have j := descending hv q r s bp bc (by omega)
  have f := Nat.mul_le_mul (Nat.mul_le_mul_left b (show 2 ≤ c-b by omega))
    (show 1 ≤ b-a-(c-b) by omega)
  rw [Nat.mul_one] at f
  have t := third_drop hv p q r s ap bp bc cd h late (by omega)
  omega

theorem floor_phase (hv : 10 ≤ v) (p : path v x m u) (e : K=u (v+1))
    (l : 2048 ≤ K) (hi : i+3=v+1) : 4*K ≤ 5*u i := by
  have a := compare (by omega : 3 ≤ v) p e (by omega : i ≤ v+1)
    (by decide : 1 ≤ 7) (by decide : 7 ≤ 11) (by omega)
  by_contra! h
  have b := Nat.pow_le_pow_left (show 6*(u i+2) ≤ 5*K by omega) 4
  linarith only [a,b,Nat.zero_le (K^4)]

theorem high (hv : 10 ≤ v) (p : path v x m u) (e : K=u (v+1))
    (sm : 2*(v+2)^2 < K) (hi : i+2=v+1) :
    2*(v^2+v-2) < u i := by
  have r := total (by omega : 3 ≤ v) p e i (by omega)
  have s := Nat.mul_le_mul_left i sm.le
  have g : i+1=v := by omega
  have j := congrArg (fun w : ℕ ↦ w*(2*(v+2)^2)) g
  have k : (v+1)*(2*(v^2+v)) < (v+1)*u i := by
    have a := Nat.mul_le_mul_left v hv
    linarith only [s,r,j,a,hv]
  have z := Nat.lt_of_mul_lt_mul_left k
  omega

theorem strict (hv : 10 ≤ v) (hm : 1 ≤ m) (p : path v x m u) (e : K=u (v+1))
    (sm : 2*(v+2)^2 < K) (hi : i+3=v+1) :
    u i+3*u (i+2)+1 ≤ K+3*u (i+1) := by
  have l : 4*v ≤ K := by nlinarith only [sm,Nat.zero_le (v^2)]
  have act := high hv p e sm (by omega : (i+1)+2=v+1)
  have z : 4*v ≤ u (i+1) := by
    have a := Nat.mul_le_mul_left v hv
    have b : 10*v ≤ v^2 := by linarith only [a]
    omega
  have a : 3*v ≤ u (v+1) := by omega
  have inc {r s : ℕ} := @all_distinct v x m u (by omega) hm p a r s
  rw [e,← hi]
  exact fourth (by omega : 2 ≤ v) (p i (by omega)) (p (i+1) (by omega))
    (p (i+2) (by omega)) (p (i+3) (by omega)) (by ring) (by ring)
    (inc (by omega) (by omega)) (inc (by omega) (by omega)) (inc (by omega) (by omega)) z act

end A366724.Bend
#print axioms A366724.Bend.strict
#print axioms A366724.Bend.floor_phase
