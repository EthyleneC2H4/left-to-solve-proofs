import IlexCore

/- IlexDifferentiate -/
section
namespace A366724.Ilex
open Finset Polynomial
noncomputable section

variable {K : Type} [CommRing K] {f g : K[X]} {a b u v : K} {s i j n m k : ℕ}
variable {q : ℕ} {t : K}

def diff (i : ℕ) (f : K[X]) := (derivative^[i]) f

@[simp] theorem diff_zero (f : K[X]) : diff 0 f=f := rfl
theorem diff_step (f : K[X]) (i : ℕ) :
    diff (i+1) f=derivative (diff i f) := Function.iterate_succ_apply' derivative i f

theorem diff_y (f : K[X]) (t : K) (i : ℕ) :
    diff i (Y t f)=Y (t-i) (diff i f) := by
  induction i with
  | zero => simp
  | succ i ih =>
    rw [diff_step,diff_step,ih,y_d,Nat.cast_succ,sub_add_eq_sub_sub]

theorem higher (p : Equation a b f) (i : ℕ) :
    (X-1)*diff (i+1) (Y b f)=C (a-i)*diff i (Y b f)-C a*diff (i+1) f := by
  induction i with
  | zero => simpa only [diff_step,diff_zero,Nat.cast_zero,sub_zero,mul_sub] using
      (show (X-1)*derivative (Y b f)=C a*(Y b f-derivative f) from p)
  | succ i ih =>
    have g := congrArg (fun v : K[X] ↦ derivative v) ih
    simp only [derivative_mul,map_sub,derivative_X,derivative_C,derivative_one] at g
    rw [Nat.cast_succ,sub_add_eq_sub_sub,map_sub,map_one]
    simp only [map_sub,diff_step] at g ⊢
    linear_combination g

theorem adj (p : Equation a b f) (g : K[X]) (i : ℕ) :
    (X-1)*(derivative (Y b f*diff i g)-Y b f*diff (i+1) g)=
      C a*(Y b f*diff i g-derivative (f*diff i g)+f*diff (i+1) g) := by
  rw [derivative_mul,derivative_mul,diff_step]
  unfold Equation at p
  linear_combination diff i g * p

theorem size_diff (f : K[X]) (i : ℕ) :
    (diff i f).natDegree ≤ f.natDegree-i := by
  induction i with
  | zero => simp
  | succ i ih =>
    rw [diff_step]
    exact (natDegree_derivative_le _).trans (by omega)

theorem diff_gt (t : f.natDegree < i) : diff i f=0 := by
  obtain _|n := i
  · omega
  rw [diff_step]
  have h : (diff n f).natDegree=0 := by have := size_diff f n;omega
  rw [eq_C_of_natDegree_eq_zero h,derivative_C]

end
end A366724.Ilex
#print axioms A366724.Ilex.diff_y
#print axioms A366724.Ilex.higher
#print axioms A366724.Ilex.adj
#print axioms A366724.Ilex.size_diff
#print axioms A366724.Ilex.diff_gt
end

/- IlexTower -/
section
namespace A366724.Ilex
open Finset Polynomial
noncomputable section

variable {K : Type} [Field K] {f : ℕ → K[X]} {c a b q : K} {n m B i : ℕ}

def columns (f : ℕ → K[X]) (m B i : ℕ) : K[X] :=
  ∑ j ∈ range m, f j*diff i (gen K B j)

def upper (f : ℕ → K[X]) (m B i : ℕ) : K[X] :=
  ∑ j ∈ range m, f j*diff i (Y (j:K) (gen K B j))

def lower (f : ℕ → K[X]) (m B : ℕ) (q : K) (i : ℕ) : K[X] :=
  ∑ j ∈ range m, Y (q-j) (f j)*diff i (gen K B j)

theorem partition (f : ℕ → K[X]) (m B i : ℕ) (q : K) :
    Y (q-i) (columns f m B i)=lower f m B q i+upper f m B i := by
  unfold columns lower upper
  rw [show Y (q-i) (∑ j ∈ range m, f j*diff i (gen K B j))=
    ∑ j ∈ range m, Y (q-i) (f j*diff i (gen K B j)) by
      unfold Y;rw [derivative_sum,Finset.mul_sum,Finset.mul_sum,sum_sub_distrib]]
  rw [← Finset.sum_add_distrib]
  apply Finset.sum_congr rfl
  intro j _
  rw [diff_y,show q-i=(q-j)+((j:K)-i) by ring,y_mul]

theorem ascend (f : ℕ → K[X]) (m B i : ℕ) :
    (X-1)*upper f m B (i+1) =
      C ((B:K)-i)*upper f m B i-C (B:K)*columns f m B (i+1) := by
  unfold upper columns
  rw [Finset.mul_sum,Finset.mul_sum,Finset.mul_sum,← Finset.sum_sub_distrib]
  apply Finset.sum_congr rfl
  intro j _
  linear_combination f j*higher (satisfies (K:=K) B j) i

theorem descend (h : ∀ j < m, Equation a (q-j) (f j)) (B i : ℕ) :
    (X-1)*(derivative (lower f m B q i)-lower f m B q (i+1))=
      C a*(lower f m B q i-derivative (columns f m B i)+columns f m B (i+1)) := by
  unfold lower columns
  rw [derivative_sum,derivative_sum,← Finset.sum_sub_distrib,← Finset.sum_sub_distrib,
    ← Finset.sum_add_distrib,Finset.mul_sum,Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro j y
  exact adj (h j (mem_range.mp y)) _ _

theorem move (h : ∀ j < m, Equation a (q-j) (f j)) (c : columns f m B i=0)
    (u : upper f m B i=0) :
    transport (q-↑(i+1:ℕ)) (a+B) (columns f m B (i+1)) := by
  have l : lower f m B q i=0 := by
    have s := partition f m B i q
    rw [c,u,Y,derivative_zero,mul_zero,mul_zero,sub_zero,add_zero] at s
    exact s.symm
  have y := ascend f m B i
  have t := descend h B i
  rw [u,mul_zero] at y
  rw [l,c,derivative_zero] at t
  rw [transport,partition,map_add]
  linear_combination y-t

end
end A366724.Ilex
#print axioms A366724.Ilex.partition
#print axioms A366724.Ilex.ascend
#print axioms A366724.Ilex.descend
#print axioms A366724.Ilex.move
end

/- IlexForce -/
section
namespace A366724.Ilex
open Finset Polynomial
noncomputable section

variable {p m a n i k q u v b : ℕ} [hp : Fact p.Prime]
variable {f : ℕ → (ZMod p)[X]}

structure Rows (p m q : ℕ) (f : ℕ → (ZMod p)[X]) : Prop where
  equation : ∀ j < m, Equation ((3*m+1:ℕ):ZMod p) ((q:ZMod p)-j) (f j)
  top : ∀ j < m, (f j).natDegree ≤ 3*m+1
  xpow : ∀ j < m, X^(q+1-p) ∣ f j
  low : q < p → ∀ j < m, (X-1)^(2*m+2) ∣ f j

theorem row_degree (e : p=4*m+1) (f₀ : Rows p m q f) (u : i < m) :
    (columns f m (3*m) i).natDegree + i < p := by
  have l : (columns f m (3*m) i).natDegree ≤ p-1-i := by
    apply natDegree_sum_le_of_forall_le
    intro j z
    have w := mem_range.mp z
    apply natDegree_mul_le.trans
    have a := f₀.top j w
    have b := size_diff (gen (ZMod p) (3*m) j) i
    have t := original (K:=ZMod p) (3*m) j
    omega
  omega

theorem row_zero (e : p=4*m+1) (f₀ : Rows p m q f)
    (c : columns f m (3*m) 0=0) (a : upper f m (3*m) 0=0) (u : i < m) :
    columns f m (3*m) i=0 ∧ upper f m (3*m) i=0 := by
  induction i with
  | zero => exact ⟨c,a⟩
  | succ i ih =>
    obtain ⟨t,w⟩ := ih (by omega)
    have z : columns f m (3*m) (i+1)=0 := by
      apply gate e (row_degree e f₀ u) _ _ (move f₀.equation t w)
      · apply Finset.dvd_sum
        intro j r
        exact dvd_mul_of_dvd_left (f₀.xpow j (mem_range.mp r)) _
      intro l
      apply Finset.dvd_sum
      intro j r
      exact dvd_mul_of_dvd_left (f₀.low l j (mem_range.mp r)) _
    have g := ascend f m (3*m) i
    rw [w,z,mul_zero,mul_zero,sub_zero] at g
    exact ⟨z,(mul_eq_zero.mp g).resolve_left disc_ne⟩

theorem tip (e : p=4*m+1) (u : i < m) : diff i (gen (ZMod p) (3*m) i)≠0 := by
  have t : (diff i (gen (ZMod p) (3*m) i)).coeff 0 ≠ 0 := by
    rw [diff,coeff_iterate_derivative,zero_add,Nat.descFactorial_self,gen_coeff,
      if_pos le_rfl,term,Nat.sub_self,show (3*m).choose 0=1 by simp,mul_one,nsmul_eq_mul]
    exact mul_ne_zero (fac_ne (by omega)) (choose_ne (by omega) (by omega))
  intro f
  rw [f,coeff_zero] at t
  exact t rfl

theorem independent (e : p=4*m+1) (f₀ : Rows p m q f)
    (c : columns f m (3*m) 0=0) (a : upper f m (3*m) 0=0) :
    ∀ i < m, f i=0 := by
  let S := (range m).filter (fun i ↦ f i≠0)
  intro l h
  by_contra b
  have v : S.Nonempty := ⟨l,mem_filter.mpr ⟨mem_range.mpr h,b⟩⟩
  let i := S.max' v
  obtain ⟨r,t⟩ := mem_filter.mp (S.max'_mem v)
  have q : i < m := mem_range.mp r
  have z := (row_zero e f₀ c a q).1
  unfold columns at z
  rw [Finset.sum_eq_single_of_mem i (by exact r)] at z
  · exact (mul_ne_zero t (tip e q)) z
  intro j s ne
  rcases lt_or_gt_of_ne ne with w|w
  · rw [diff_gt ((original _ _).trans_lt w),mul_zero]
  have g : f j=0 := by
    by_contra t
    exact (not_le.mpr w) (Finset.le_max' S j (mem_filter.mpr ⟨s,t⟩))
  rw [g,zero_mul]

end
end A366724.Ilex
#print axioms A366724.Ilex.row_degree
#print axioms A366724.Ilex.row_zero
#print axioms A366724.Ilex.tip
#print axioms A366724.Ilex.independent
end
