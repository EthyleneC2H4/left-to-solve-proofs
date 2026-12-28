import Stratum

/-! Two gradings on Q[D][E]. The image lies in Q[u][D]. -/
namespace A366724.Horizon
open Polynomial
noncomputable section

def liftAt (j : ℕ) : V →+* V := eval₂RingHom (mapRingHom (C : ℚ →+* U)) (C X*X^j)

@[simp] theorem lift_C (j : ℕ) (s : U) : liftAt j (C s) = s.map C := by
  change eval₂ _ _ (C s)=_
  rw [eval₂_C]
  rfl
@[simp] theorem lift_X (j : ℕ) : liftAt j X=C X*X^j := by
  change eval₂ _ _ X=_
  rw [eval₂_X]

theorem lift_coeff (p : V) (j k i : ℕ) :
    ((liftAt j p).coeff k).coeff i =
      if j*i ≤ k then (p.coeff i).coeff (k-j*i) else 0 := by
  induction p using Polynomial.induction_on' with
  | add p q hp hq =>
    rw [map_add,coeff_add,coeff_add,hp,hq,coeff_add,coeff_add]
    split <;> simp
  | monomial n s =>
    rw [← C_mul_X_pow_eq_monomial,map_mul,map_pow,lift_C,lift_X,
      mul_pow,← pow_mul,← map_pow,← mul_assoc,coeff_mul_X_pow',coeff_C_mul_X_pow]
    by_cases e : i=n
    · subst i
      simp only [ite_true]
      split
      · rw [coeff_mul_C,coeff_map,coeff_C_mul_X_pow,if_pos rfl]
      rw [coeff_zero]
    rw [if_neg e,coeff_zero,ite_self]
    split
    · rw [coeff_mul_C,coeff_map,coeff_C_mul_X_pow,if_neg e]
    exact coeff_zero _

theorem lift_shift (p : V) (k i : ℕ) :
    ((liftAt 1 p).coeff k).coeff i = ((liftAt 2 p).coeff (k+i)).coeff i := by
  rw [lift_coeff,lift_coeff]
  split
  · next h =>
    rw [if_pos (by omega),show k+i-2*i=k-1*i by omega]
  next h => rw [if_neg (by omega)]

theorem lift_top (p : V) (j k i : ℕ) :
    ((liftAt j p).coeff (k+j*i)).coeff i=(p.coeff i).coeff k := by
  rw [lift_coeff,if_pos (by omega),Nat.add_sub_cancel]

theorem lift_bound {p : V} {j w : ℕ} (b : (liftAt j p).natDegree ≤ w)
    {k i : ℕ} (e : w < k+j*i) : (p.coeff i).coeff k=0 := by
  rw [← lift_top p j,coeff_eq_zero_of_natDegree_lt (b.trans_lt e),coeff_zero]

theorem lift_under {p : V} {j w : ℕ} (b : (liftAt j p).natDegree ≤ w)
    {i : ℕ} (e : w < j*i) : p.coeff i=0 := by
  ext k
  rw [lift_bound b (show w < k+j*i by omega),coeff_zero]

theorem lift_to_one {p : V} {w : ℕ} (b : (liftAt 2 p).natDegree ≤ w) :
    (liftAt 1 p).natDegree ≤ w := by
  rw [natDegree_le_iff_coeff_eq_zero]
  intro k h
  ext i
  rw [lift_shift,coeff_eq_zero_of_natDegree_lt (show (liftAt 2 p).natDegree < k+i by omega),coeff_zero]

theorem layer_to_one {p : V} {w : ℕ} {a : U} (b : Layer (liftAt 2 p) w a) :
    Layer (liftAt 1 p) w (C (a.coeff 0)) := by
  refine ⟨lift_to_one b.le,?_⟩
  ext i
  rw [lift_shift,coeff_C]
  split
  · next h => rw [h,add_zero,b.atK]
  next h =>
    rw [coeff_eq_zero_of_natDegree_lt (b.le.trans_lt (by omega : w < w+i)),coeff_zero]

end
end A366724.Horizon
#print axioms A366724.Horizon.lift_coeff
#print axioms A366724.Horizon.layer_to_one
