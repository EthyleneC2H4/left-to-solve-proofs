import SunExact
import SunBudget
import LadUniform
namespace A366724.Sun
open Bend
noncomputable section
variable {L i n : ℕ} {x y : Signal}

theorem reflected (e : ∀ j ≤ L, x j=y (L-j)) (s : i+n+1 ≤ L) :
    (decay^[n] (wave x)) i=Differences.drop y n (L-(i+n+1)) := by
  induction n generalizing i with
  | zero =>
    rw [Function.iterate_zero_apply,wave,Differences.drop_zero,e _ (by omega),e _ (by omega),
      show L-(i+0+1)+1=L-i by omega]
  | succ n ih =>
    rw [Function.iterate_succ_apply',decay,ih (by omega),ih (by omega),
      Differences.drop_succ,show L-(i+n+1)=L-(i+(n+1)+1)+1 by omega,
      show L-(i+1+n+1)=L-(i+(n+1)+1) by omega]

theorem unit_root (i : ℕ) : 1 ≤ root i := by
  apply less4 (root_nn _)
  rw [root_pow,one_pow]
  unfold stamp
  exact_mod_cast (show 1 ≤ 24*(i+1) by omega)

theorem moving : positive (wave root) := by
  intro n i
  let L := i+n+1
  let y (j : ℕ) := root (L-j)
  have e : ∀ j ≤ L, root j=y (L-j) := by
    intro j s
    unfold y
    rw [Nat.sub_sub_self s]
  have q : ∀ j ≤ L, 0 < y j := fun j _ ↦ lt_of_lt_of_le zero_lt_one (unit_root _)
  have r : ∀ j < L, y j^4-y (j+1)^4=24 := by
    intro j s
    unfold y
    rw [root_pow,root_pow,show L-j=L-(j+1)+1 by omega]
    unfold stamp
    push_cast
    ring
  rw [reflected e (show i+n+1 ≤ L from le_rfl),Differences.drop]
  apply neg_nonneg.mpr
  exact Differences.down_fourth q (by norm_num) r (n+1) n (by omega) _ (by unfold L;omega)

theorem doubled : ∃ r : ℝ, 1 ≤ r ∧ ∀ i, root (2*i+1)=r*root i := by
  let r := Real.sqrt (Real.sqrt 2)
  have z : r^4=2 := by
    unfold r
    rw [show 4=2*2 by rfl,pow_mul,Real.sq_sqrt (Real.sqrt_nonneg _),Real.sq_sqrt (by norm_num)]
  have rp : 0 ≤ r := Real.sqrt_nonneg _
  refine ⟨r,less4 rp (by rw [z];norm_num),?_⟩
  intro i
  have h : (r*root i)^4=root (2*i+1)^4 := by
    rw [mul_pow,z,root_pow,root_pow]
    unfold stamp
    push_cast
    ring
  exact le_antisymm (less4 (mul_nonneg rp (root_nn _)) h.symm.le) (less4 (root_nn _) h.le)

end
end A366724.Sun
#print axioms A366724.Sun.moving
#print axioms A366724.Sun.doubled
