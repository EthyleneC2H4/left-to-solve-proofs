import DawnStep

namespace A366724.Dawn.Code
open Polynomial Finset
noncomputable section
variable {p n k i j : ℕ} {f g : Word p} {x y : Data p}

theorem actual (n i j : ℕ) : exactData p n i j=expect (exactData p) n i j := by
  rcases n with _|_|n
  · change read p base i j=one i j
    cases i <;> cases j <;> simp [read,base,constant,one,coeff_one]
  · exact seed_next i j
  change read p (high (n+2)) i j=_
  rw [high_succ,cleaned,read_next]
  rfl

theorem prod_eq (t : ∀ i ≤ n, ∀ j, f i j=g i j) (j : ℕ) : prod f n j=prod g n j := by
  simp only [prod,scan_eq]
  apply sum_congr rfl
  intro i hi
  have v : i ≤ n := by simpa using hi
  apply sum_congr rfl
  intro a _
  rw [t _ v,t _ (Nat.sub_le n i)]

theorem start_eq (t : ∀ i < n, ∀ j, f i j=g i j) (j : ℕ) : start f n j=start g n j := by
  rcases n with _|_|n
  · simp [start]
  · simp [start,lower,t 0 (by decide)]
  have u := prod_eq (n:=n) (fun i h ↦ t i (by omega))
  simp only [start,lower,Nat.succ_ne_zero,if_false,Nat.succ_sub_succ_eq_sub,Nat.sub_zero,
    t (n+1) (by omega),t n (by omega),u]

theorem multiplier_eq (t : ∀ k < n, x k 0 k=y k 0 k) :
    multiplier x n=multiplier y n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [multiplier,multiplier,t n (Nat.lt_succ_self n),ih (fun i h ↦ t i (by omega))]

theorem horner_eq (e : ∀ k < n, x k 0 k=y k 0 k) (a : ∀ k < n, x k i j=y k i j)
    (t : f i j=g i j) (u : ∀ k < n, f 0 k=g 0 k) :
    horner x f i j n=horner y g i j n := by
  induction n with
  | zero => exact t
  | succ n ih =>
    have b := Nat.lt_succ_self n
    have k : ∀ l < n, x l 0 l=y l 0 l := fun l h ↦ e l (by omega)
    rw [horner,horner,e n b,a n b,u n b,multiplier_eq k,
      ih k (fun l h ↦ a l (by omega)) (fun l h ↦ u l (by omega))]

theorem depends (h : ∀ r < n+2, ∀ b ≤ i+1, ∀ j, x r b j=y r b j) :
    expect x (n+2) i j=expect y (n+2) i j := by
  rw [expect,expect]
  apply horner_eq (fun r l ↦ h r l _ (by omega) r) (fun r l ↦ h r l _ (by omega) _)
  · simp only [rise,lower,h n (by omega) 0 (by omega),h (n+1) (by omega) 0 (by omega),
      h n (by omega) (i+1) le_rfl,h (n+1) (by omega) (i+1) le_rfl]
  intro a _
  simp only [rise,lower,h n (by omega) 0 (by omega),h (n+1) (by omega) 0 (by omega),
      h n (by omega) (0+1) (by omega),h (n+1) (by omega) (0+1) (by omega)]

end
end A366724.Dawn.Code
#print axioms A366724.Dawn.Code.actual
#print axioms A366724.Dawn.Code.depends
