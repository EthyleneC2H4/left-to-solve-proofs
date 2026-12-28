import IlexFamilyCore

/- AsterFull -/
section
namespace A366724.Aster
open Finset Polynomial Matrix
noncomputable section

open Ilex
variable {p m i n k t M b : ℕ} {f : ℤ[X]} {w c : ℕ → ℤ} {d : ℤ}

theorem primitive [hp : Fact p.Prime] (e : p=4*m+1) (a : Root (p*m) f)
    (h : Covers p m f c d) (i : ℕ) : c i=0 := by
  generalize v : (c i).natAbs=N
  induction N using Nat.strong_induction_on generalizing c d with
  | h N ih =>
    by_contra u
    obtain ⟨⟨t,j⟩,g⟩ := strip e a h
    choose b l using g
    have r : c=fun i ↦ (p:ℤ)*b i := funext l
    rw [r,j] at h
    have y := Ilex.cancel _ (by exact_mod_cast hp.out.ne_zero : (p:ℤ)≠0) h
    have z : b i≠0 := by
      intro k
      exact u (by rw [l i,k,mul_zero])
    have q : (b i).natAbs < N := by
      rw [← v,l,Int.natAbs_mul,Int.natAbs_natCast]
      exact lt_mul_of_one_lt_left (Int.natAbs_pos.mpr z) hp.out.one_lt
    exact z (ih _ q y rfl)

abbrev Ind (n : ℕ) := Option (Fin n)

def table (p m : ℕ) (f : ℤ[X]) : Matrix (Ind (p*m)) (block p) ℤ :=
  Matrix.of fun i s ↦ i.elim (cost s) (fun j ↦ signal f j.val s)

theorem injective [Fact p.Prime] (e : p=4*m+1) (g : Root (p*m) f)
    (v : Ind (p*m) → ℤ) (h : (table p m f)ᵀ *ᵥ v=0) : v=0 := by
  let c : ℕ → ℤ := fun i ↦ if t : i < p*m then v (some ⟨i,t⟩) else 0
  have y : Covers p m f c (v none) := by
    refine ⟨fun i t ↦ dif_neg (not_lt.mpr t),?_⟩
    intro i j l u
    let s : block p := (⟨i,l⟩,⟨j,u⟩)
    have z := congrFun h s
    rw [mulVec_transpose,vecMul,dotProduct,Fintype.sum_option] at z
    change v none*cost s+∑ i : Fin (p*m), v (some i)*signal f i.val s=0 at z
    rw [add_comm] at z
    change (∑ i ∈ range (p*m), c i*signal f i s)+v none*cost s=0
    rw [← Fin.sum_univ_eq_sum_range (fun i ↦ c i*signal f i s)]
    simpa only [c,dif_pos (Fin.isLt _),Fin.eta] using z
  funext i
  cases i with
  | none => exact divide e g y
  | some i =>
    have a := primitive e g y i.val
    simpa only [c,dif_pos i.isLt,Fin.eta,Pi.zero_apply] using a

end
end A366724.Aster
#print axioms A366724.Aster.primitive
#print axioms A366724.Aster.injective
end

/- AsterGram -/
section
namespace A366724.Aster
open Finset Polynomial Matrix
noncomputable section

variable {ι κ : Type} [Fintype ι] [Fintype κ] [DecidableEq ι]
variable {M : Matrix ι κ ℤ} {d n k : ℕ}

def gram (M : Matrix ι κ ℤ) := M*Mᵀ

omit [DecidableEq ι] in
theorem definite (x : ι → ℤ) (h : x ⬝ᵥ x=0) : x=0 := by
  funext i
  have y := (Finset.sum_eq_zero_iff_of_nonneg
    (fun k _ ↦ mul_self_nonneg (x k))).mp h i (mem_univ i)
  exact (mul_eq_zero.mp y).elim id id

theorem regular (h : ∀ x, Mᵀ *ᵥ x=0 → x=0) : (gram M).det ≠ 0 := by
  intro t
  obtain ⟨v,g,a⟩ := exists_mulVec_eq_zero_iff.mpr t
  apply g
  apply h
  apply definite
  have q : v ⬝ᵥ ((gram M) *ᵥ v)=0 := by rw [a,dotProduct_zero]
  rw [gram,← mulVec_mulVec,dotProduct_mulVec,← mulVec_transpose] at q
  exact q

omit [DecidableEq ι] [Fintype ι] in
theorem abs_sum (s : Finset ι) (f : ι → ℤ) (h : ∀ i ∈ s, |f i| ≤ n) :
    |∑ i ∈ s, f i| ≤ ((s.card*n:ℕ):ℤ) := by
  apply (Finset.abs_sum_le_sum_abs _ _).trans
  apply le_trans (sum_le_sum h)
  simp

theorem abs_det (M : Matrix ι ι ℤ) (h : ∀ i j, |M i j| ≤ n) :
    |M.det| ≤ (((Fintype.card ι).factorial*n^(Fintype.card ι):ℕ):ℤ) := by
  rw [det_apply]
  have k : Fintype.card (Equiv.Perm ι)=(Fintype.card ι).factorial := Fintype.card_perm
  rw [← k,← Finset.card_univ]
  apply abs_sum
  intro σ _
  rw [Units.smul_def,smul_eq_mul,abs_mul,
    ← Int.natCast_natAbs,Int.units_natAbs,Nat.cast_one,one_mul,Finset.abs_prod]
  apply le_trans (Finset.prod_le_prod (fun i _ ↦ abs_nonneg (M (σ i) i))
    (fun i _ ↦ h (σ i) i))
  simp

omit [DecidableEq ι] in
theorem dot_bound (x y : ι → ℤ) (a : ∀ i, |x i| ≤ n) (b : ∀ i, |y i| ≤ k) :
    |x ⬝ᵥ y| ≤ ((Fintype.card ι*(n*k):ℕ):ℤ) := by
  rw [dotProduct,← Finset.card_univ]
  apply abs_sum
  intro i _
  rw [abs_mul,Nat.cast_mul]
  exact mul_le_mul (a i) (b i) (abs_nonneg _) (by positivity)

end
end A366724.Aster
#print axioms A366724.Aster.definite
#print axioms A366724.Aster.regular
#print axioms A366724.Aster.abs_sum
#print axioms A366724.Aster.abs_det
#print axioms A366724.Aster.dot_bound
end

/- AsterSize -/
section
namespace A366724.Aster
open Finset Polynomial Matrix
noncomputable section

variable {ι κ : Type} [Fintype ι] [Fintype κ] [DecidableEq ι]
variable {M : Matrix ι κ ℤ} {d n k : ℕ}

def cap (d n k : ℕ) := d*(k*(d.factorial*(n*(k*k))^d))

omit [Fintype ι] [DecidableEq ι] in
theorem gram_bound (h : ∀ i j, |M i j| ≤ n) (i j : ι) :
    |gram M i j| ≤ ((Fintype.card κ*(n*n):ℕ):ℤ) := by
  rw [gram,Matrix.mul_apply]
  exact dot_bound (M i) (M j) (h i) (h j)

theorem cramer_bound (h : ∀ i j, |M i j| ≤ n) (a : 1 ≤ n)
    (b : 1 ≤ Fintype.card κ) (y : ι → ℤ) (v : ∀ i, |y i| ≤ 1) (i : ι) :
    |(gram M).cramer y i| ≤
      (((Fintype.card ι).factorial*(Fintype.card κ*(n*n))^(Fintype.card ι):ℕ):ℤ) := by
  rw [Matrix.cramer_apply]
  apply abs_det
  intro i j
  rw [Matrix.updateCol_apply]
  split
  · exact (v _).trans (by exact_mod_cast
      (show 1 ≤ Fintype.card κ*(n*n) by exact Nat.one_le_iff_ne_zero.mpr (by positivity)))
  exact gram_bound h i j

theorem kernel (h : ∀ i j, |M i j| ≤ n) (a : 1 ≤ n) (b : 1 ≤ Fintype.card κ)
    (r : ∀ x, Mᵀ *ᵥ x=0 → x=0) (j : ι) :
    ∃ w : κ → ℤ, (∀ s, |w s| ≤ (cap (Fintype.card ι) (Fintype.card κ) n:ℤ)) ∧
      0 < (M *ᵥ w) j ∧ ∀ i ≠ j, (M *ᵥ w) i=0 := by
  let z := (gram M).det
  let y (i : ι) : ℤ := if i=j then z.sign else 0
  have v : ∀ i, |y i| ≤ 1 := by
    intro i;unfold y;split
    · rcases lt_trichotomy z 0 with l|l|l
      · simp [Int.sign_eq_neg_one_of_neg l]
      · simp [l]
      simp [Int.sign_eq_one_of_pos l]
    simp
  let w := Mᵀ *ᵥ (gram M).cramer y
  have p : M *ᵥ w=z • y := by
    rw [show w=Mᵀ *ᵥ (gram M).cramer y by rfl,Matrix.mulVec_mulVec]
    exact Matrix.mulVec_cramer (gram M) y
  refine ⟨w,?_,?_,?_⟩
  · intro s
    exact dot_bound (fun i ↦ M i s) _ (fun i ↦ h i s) (cramer_bound h a b y v)
  · rw [p,Pi.smul_apply,smul_eq_mul,show y j=z.sign by simp [y],mul_comm,Int.sign_mul_self]
    exact_mod_cast Int.natAbs_pos.mpr (regular r)
  intro i t
  simp [p,y,t]

end
end A366724.Aster
#print axioms A366724.Aster.gram_bound
#print axioms A366724.Aster.cramer_bound
#print axioms A366724.Aster.kernel
end

/- AsterRoot -/
section
namespace A366724.Aster
open Finset Polynomial Matrix
noncomputable section

open Ilex
variable {p m i n k t M b : ℕ} {f : ℤ[X]} {w c : ℕ → ℤ} {d : ℤ}

theorem differential (h : Root n f) :
    X^(n-1) ∣ C 4*derivative f+C 32*(X*derivative f)-C 8*f := by
  have d := h.2
  have g : X^(n-1) ∣ derivative (f^4-(1+8*X)) := by
    obtain ⟨w,e⟩ := d
    rw [e,derivative_mul,derivative_pow]
    exact dvd_add (dvd_mul_of_dvd_left (dvd_mul_of_dvd_left (dvd_mul_left _ _) _) _)
      (dvd_mul_of_dvd_left (pow_dvd_pow _ (by omega : n-1 ≤ n)) _)
  have i : X^(n-1) ∣ f^4-(1+8*X) := (pow_dvd_pow _ (by omega : n-1 ≤ n)).trans h.2
  obtain ⟨a,r⟩ := g
  obtain ⟨b,k⟩ := i
  rw [derivative_sub,derivative_pow,derivative_add,derivative_one,derivative_mul,
    show derivative (8:ℤ[X])=0 by rw [show (8:ℤ[X])=C 8 by rw [map_ofNat],derivative_C],
    derivative_X,show 4-1=3 by rfl] at r
  refine ⟨f*a-4*derivative f*b,?_⟩
  norm_num only [Nat.cast_ofNat,map_ofNat] at r ⊢
  linear_combination f*r-4*derivative f*k

theorem recurrence (h : Root n f) (b : i+1 < n) :
    f.coeff (i+1)*(i+1)=f.coeff i*(2-8*i) := by
  have t := X_pow_dvd_iff.mp (differential h) i (by omega)
  rw [coeff_sub,coeff_add,coeff_C_mul,coeff_C_mul,coeff_C_mul,
    coeff_xd,coeff_derivative] at t
  linarith only [t]

theorem coef (h : Root n f) (b : i < n) : |f.coeff i| ≤ 8^i := by
  induction i with
  | zero => rw [h.1,pow_zero,abs_one]
  | succ i ih =>
    have q : |(2:ℤ)-8*i| ≤ 8*(i+1) := by rw [abs_le];omega
    have t := mul_le_mul (ih (by omega)) q (abs_nonneg _) (by positivity)
    apply le_of_mul_le_mul_right _ (show (0:ℤ) < i+1 by positivity)
    rw [← abs_mul,← recurrence h b,abs_mul,abs_of_pos (by positivity : (0:ℤ) < i+1)] at t
    rw [pow_succ,mul_assoc]
    exact t

end
end A366724.Aster
#print axioms A366724.Aster.differential
#print axioms A366724.Aster.recurrence
#print axioms A366724.Aster.coef
end

/- AsterEntries -/
section
namespace A366724.Aster
open Finset Polynomial Matrix
noncomputable section

open Ilex
variable {p m i n k t M b : ℕ} {f : ℤ[X]} {w c : ℕ → ℤ} {d : ℤ}
variable {i₀ j : ℕ} {s : block p}

def mass (p n : ℕ) := (2*p)^2+n*(16*p)^n

theorem mass_pos (a : 1 ≤ p) (n : ℕ) : 1 ≤ mass p n := by
  have u : 1 ≤ (2*p)^2 := one_le_pow₀ (by omega)
  unfold mass;omega

theorem single (h : Root n f) (b : i < n) (a : j ≤ 2*p) :
    |f.coeff i*(j:ℤ)^i| ≤ (((16*p)^i:ℕ):ℤ) := by
  have e := mul_le_mul_of_nonneg_right (coef h b) (show 0 ≤ (j:ℤ)^i by positivity)
  rw [abs_mul,abs_of_nonneg (show 0 ≤ (j:ℤ)^i by positivity)]
  apply e.trans
  rw [← mul_pow]
  push_cast
  apply pow_le_pow_left₀ (by positivity)
  exact_mod_cast (show 8*j ≤ 16*p by omega)

theorem signal_le (a : 1 ≤ p) (h : Root n f) (s : block p) (l : i < n) :
    |signal f i s| ≤ (mass p n:ℤ) := by
  rw [signal,dist_coeff]
  have e : (range (i+1)).card*(16*p)^i ≤ mass p n := by
    refine le_trans ?_ (Nat.le_add_left (n*(16*p)^n) ((2*p)^2))
    rw [card_range]
    exact Nat.mul_le_mul l (Nat.pow_le_pow_right (by omega) l.le)
  refine le_trans (abs_sum _ _ ?_) (by exact_mod_cast e)
  intro k t
  have y := mem_range.mp t
  rw [if_neg (by decide : ¬ false=true),one_mul,abs_mul]
  have g := mul_le_mul (single h (by omega : k < n) s.1.isLt.le)
    (single h (by omega : i-k < n) s.2.isLt.le) (abs_nonneg _) (by positivity)
  rwa [← Nat.cast_mul,← pow_add,Nat.add_sub_of_le (by omega : k ≤ i)] at g

theorem cost_le (s : block p) : |cost s| ≤ (mass p n:ℤ) := by
  have x := s.1.isLt
  have y := s.2.isLt
  rw [cost,abs_of_nonneg (sq_nonneg _),← sq_abs]
  have t : |(s.1.val:ℤ)-s.2.val| ≤ ((2*p:ℕ):ℤ) := by rw [abs_le];omega
  have g := pow_le_pow_left₀ (abs_nonneg _) t 2
  rw [← Nat.cast_pow] at g
  unfold mass;omega

theorem measured (a : 1 ≤ p) (h : Root (p*m) f)
    (i : Ind (p*m)) (s : block p) : |table p m f i s| ≤ (mass p (p*m):ℤ) := by
  cases i with
  | none => exact cost_le s
  | some i => exact signal_le a h s i.isLt

end
end A366724.Aster
#print axioms A366724.Aster.mass_pos
#print axioms A366724.Aster.single
#print axioms A366724.Aster.signal_le
#print axioms A366724.Aster.cost_le
#print axioms A366724.Aster.measured
end

/- AsterWitness -/
section
namespace A366724.Aster
open Finset Polynomial Matrix
noncomputable section

open Ilex
variable {p m i n k t M b : ℕ} {f : ℤ[X]} {w c : ℕ → ℤ} {d : ℤ}

def amplitude (p n : ℕ) := cap (n+1) ((2*p)^2) (mass p n)

theorem block_card (p : ℕ) : Fintype.card (block p)=(2*p)^2 := by
  simp [block,pow_two]

theorem peak [hp : Fact p.Prime] (e : p=4*m+1) (h : Root (p*m) f) :
    ∃ w : block p → ℤ, (∀ s, |w s| ≤ (amplitude p (p*m):ℤ)) ∧
       0 < ∑ s, w s*cost s ∧ ∀ i < p*m, ∑ s, w s*signal f i s=0 := by
  have b : 1 ≤ Fintype.card (block p) := by
    rw [block_card]
    exact one_le_pow₀ (by have := hp.out.pos;omega)
  obtain ⟨w,y,l,t⟩ := kernel (measured hp.out.pos h) (mass_pos hp.out.pos _) b (injective e h) none
  have card : Fintype.card (Ind (p*m))=p*m+1 := by simp [Ind]
  rw [card,block_card] at y
  refine ⟨w,y,?_,?_⟩
  · change 0 < (fun i ↦ cost i) ⬝ᵥ w at l
    simpa only [dotProduct,mul_comm] using l
  intro i q
  have m := t (some ⟨i,q⟩) (by simp)
  change (fun s ↦ signal f i s) ⬝ᵥ w=0 at m
  simpa only [dotProduct,mul_comm] using m

theorem truncated (h : Root n f) (u : 0 < n) : Root n (Ilex.trunc n f) := by
  have t := trunc_mod n f
  have k := X_pow_dvd_iff.mp t 0 u
  rw [coeff_sub,sub_eq_zero] at k
  refine ⟨k.symm.trans h.1,?_⟩
  let g := Ilex.trunc n f
  have y : X^n ∣ f^4-g^4 := by
    rw [show f^4-g^4=(f-g)*((f+g)*(f^2+g^2)) by ring]
    exact dvd_mul_of_dvd_left t _
  have := dvd_sub h.2 y
  rw [show f^4-(1+8*X)-(f^4-g^4)=g^4-(1+8*X) by ring] at this
  exact this

end
end A366724.Aster
#print axioms A366724.Aster.block_card
#print axioms A366724.Aster.peak
#print axioms A366724.Aster.truncated
end

/- AsterTape -/
section
namespace A366724.Aster
open Finset Polynomial Matrix
noncomputable section

open Ilex
variable {p m i n k t M b : ℕ} {f : ℤ[X]} {w c : ℕ → ℤ} {d : ℤ}
variable {P : Series.Poly} {j : ℕ}

def tape (f : ℤ[X]) (n : ℕ) := (List.range n).map f.coeff

theorem off (P : Series.Poly) (v B : ℤ) :
    Lyric.digit B (P++[v])=Lyric.digit B P+v*B^P.length := by
  induction P with
  | nil => simp [Lyric.digit]
  | cons a t h =>
    rw [List.cons_append,Lyric.digit,Lyric.digit,h,List.length_cons,pow_succ];ring

theorem fee (P : Series.Poly) (v : ℤ) (k : ℕ) :
    Lyric.size k (P++[v])=Lyric.size k P+v.natAbs*k^P.length := by
  induction P with
  | nil => simp [Lyric.size]
  | cons a t h =>
    rw [List.cons_append,Lyric.size,Lyric.size,h,List.length_cons,pow_succ];ring

theorem tape_succ (f : ℤ[X]) (n : ℕ) : tape f (n+1)=tape f n++[f.coeff n] := by
  simp [tape,List.range_succ]

theorem length (f : ℤ[X]) (n : ℕ) : (tape f n).length=n := by simp [tape]

theorem read (f : ℤ[X]) (n : ℕ) (B : ℤ) :
    Lyric.digit B (tape f n)=eval B (Ilex.trunc n f) := by
  induction n with
  | zero => simp [tape,Lyric.digit,Ilex.trunc]
  | succ n ih =>
    rw [tape_succ,off,length,ih,Ilex.trunc,Ilex.trunc,Finset.sum_range_succ,eval_add,
      eval_mul,eval_C,eval_pow,eval_X]

theorem sum_value (f : ℤ[X]) (n i : ℕ) :
    Lyric.size i (tape f n)=∑ j ∈ range n, (f.coeff j).natAbs*i^j := by
  induction n with
  | zero => simp [tape,Lyric.size]
  | succ n ih => rw [tape_succ,fee,length,ih,Finset.sum_range_succ]

theorem tape_small (a : 1 ≤ p) (h : Root n f) (k : i ≤ 2*p) :
    Lyric.size i (tape f n) ≤ mass p n := by
  rw [sum_value]
  have b (j) (l : j ∈ range n) : (f.coeff j).natAbs*i^j ≤ (16*p)^n := by
    have t := mem_range.mp l
    have u := single h t k
    rw [abs_mul,abs_of_nonneg (show 0≤ (i:ℤ)^j by positivity),← Int.natCast_natAbs] at u
    have v : (f.coeff j).natAbs*i^j ≤ (16*p)^j := by exact_mod_cast u
    exact v.trans (Nat.pow_le_pow_right (by omega) t.le)
  apply le_trans (Finset.sum_le_sum b)
  simp [mass]

theorem weight_one (P : Series.Poly) : Series.weight P=Lyric.size 1 P := by
  induction P with
  | nil => rfl
  | cons a t h => rw [Series.weight,Lyric.size,h,one_mul]

end
end A366724.Aster
#print axioms A366724.Aster.read
#print axioms A366724.Aster.tape_small
#print axioms A366724.Aster.weight_one
end

/- AsterNorms -/
section
namespace A366724.Aster
open Finset Polynomial Matrix
noncomputable section

open Ilex
variable {p m i n k t M b : ℕ} {f : ℤ[X]} {w c : ℕ → ℤ} {d : ℤ}
variable {s : Lyric.Stencil} {P : Series.Poly}

theorem realize (p : ℕ) (w : block p → ℤ) (b : ∀ i, |w i| ≤ (M:ℤ))
    (S : Finset (block p)) :
    ∃ s : Lyric.Stencil, Lyric.scope (2*p-1) s=true ∧ Lyric.total s ≤ S.card*M ∧
      ∀ f : ℕ → ℕ → ℤ, Lyric.act f s=∑ i ∈ S, w i*f i.1.val i.2.val := by
  classical
  induction S using Finset.induction_on with
  | empty => exact ⟨[],rfl,by simp [Lyric.total],fun _ ↦ by rw [sum_empty];rfl⟩
  | @insert i s t ih =>
    obtain ⟨a,c,y,g⟩ := ih
    refine ⟨(i.1.val,i.2.val,w i)::a,?_,?_,?_⟩
    · have h := i.1.isLt
      have q := i.2.isLt
      simp [Lyric.scope,c];omega
    · rw [Lyric.total,card_insert_of_notMem t,add_mul,one_mul]
      have e := b i
      rw [← Int.natCast_natAbs] at e
      omega
    intro f
    rw [Lyric.act,g,sum_insert t,Int.cast_id]

theorem tally (z : Lyric.scope n s=true) (g : ∀ i ≤ n, Lyric.size i P ≤ M) :
    Lyric.cost P s ≤ Lyric.total s*(M*M) := by
  induction s with
  | nil => simp [Lyric.cost,Lyric.total]
  | cons a s ih =>
    obtain ⟨i,j,w⟩ := a
    simp only [Lyric.scope,Bool.and_eq_true,decide_eq_true_eq] at z
    rw [Lyric.cost,Lyric.total,add_mul]
    exact Nat.add_le_add (Nat.mul_le_mul_left _
      (Nat.mul_le_mul (g i z.1.1) (g j z.1.2))) (ih z.2)

theorem moment_cap (z : Lyric.scope n s=true) :
    |Lyric.dist s| ≤ ((Lyric.total s*n^2:ℕ):ℤ) := by
  induction s with
  | nil => simp [Lyric.total,Lyric.dist,Lyric.act]
  | cons a s ih =>
    obtain ⟨i,j,w⟩ := a
    simp only [Lyric.scope,Bool.and_eq_true,decide_eq_true_eq] at z
    rw [Lyric.dist,Lyric.act,Lyric.total,add_mul,Nat.cast_add]
    apply (abs_add_le _ _).trans
    apply add_le_add _ (ih z.2)
    rw [Int.cast_id,abs_mul,abs_of_nonneg (sq_nonneg ((i:ℤ)-j)),Nat.cast_mul,
      Int.natCast_natAbs,Nat.cast_pow,← sq_abs]
    exact mul_le_mul_of_nonneg_left (pow_le_pow_left₀ (abs_nonneg _)
      (by rw [abs_le];omega) 2) (abs_nonneg _)

end
end A366724.Aster
#print axioms A366724.Aster.realize
#print axioms A366724.Aster.tally
#print axioms A366724.Aster.moment_cap
end

/- AsterBudget -/
section
namespace A366724.Aster
open Finset Polynomial Matrix
noncomputable section

open Ilex
variable {p m i n k t M b : ℕ} {f : ℤ[X]} {w c : ℕ → ℤ} {d : ℤ}
variable {s : Lyric.Stencil} {P : Series.Poly}

def totalBound (p n : ℕ) := (2*p)^2*amplitude p n
def radix (M W : ℕ) := W*(M*M)+M^4+10
def budget (b M W : ℕ) := 10^24+W*b^2+W+M+1+(1+4*W)*radix M W
def height (p n : ℕ) := budget (2*p-1) (mass p n) (totalBound p n)

theorem plan {W : ℕ} (k₀ : 1 ≤ k)
    (a : Lyric.scope b s=true) (d : 1 ≤ Lyric.dist s)
    (z : Series.zeroTo 1 (P +ₚ [-1])=true)
    (l : Series.weight P ≤ M) (g : ∀ i ≤ b, Lyric.size i P ≤ M) (u : Lyric.total s ≤ W)
    (e : ∀ B : ℤ, B^(2*k+2) ∣ Lyric.digit B P^4-1-8*B)
    (q : ∀ B : ℤ, B^(2*k+2) ∣ Lyric.read B P s) :
    Lyric.Fits k b (budget b M W) s := by
  let B := radix M W
  let H := budget b M W
  have i : 1 ≤ H := by unfold H budget;omega
  have r : Lyric.cost P s ≤ W*(M*M) :=
    (tally a g).trans (Nat.mul_le_mul_right _ u)
  have x : Series.weight P^4 ≤ M^4 := Nat.pow_le_pow_left l 4
  have y : Lyric.total s*b^2 ≤ W*b^2 := Nat.mul_le_mul_right _ u
  have v := moment_cap a
  refine ⟨B,P,a,d,?_,?_,z,?_,?_,k₀,?_,?_,?_,e _,q _⟩
  · have h := (le_abs_self _).trans v
    have t : W*b^2 ≤ budget b M W := by unfold budget;omega
    exact h.trans (by exact_mod_cast (y.trans t))
  · unfold budget;omega
  · apply (Lyric.cost_add _ _).trans
    rw [show Series.weight [-1]=1 by rfl]
    unfold budget;omega
  · unfold budget;omega
  · exact_mod_cast (show Lyric.cost P s < B by unfold B radix;omega)
  · exact_mod_cast (show Series.weight P^4+9 < B by unfold B radix;omega)
  rw [Int.toNat_natCast]
  apply le_trans _ (le_self_pow₀ i (by omega : 2*k≠0))
  have t : (1+4*Lyric.total s)*B ≤ (1+4*W)*B := Nat.mul_le_mul_right _ (by omega)
  change (1+4*Lyric.total s)*B ≤ 10^24+W*b^2+W+M+1+(1+4*W)*B
  omega

end
end A366724.Aster
#print axioms A366724.Aster.plan
end

/- AsterEffective -/
section
namespace A366724.Aster
open Finset Polynomial Matrix
noncomputable section

open Ilex
variable {p m i n k t M b : ℕ} {f : ℤ[X]} {w c : ℕ → ℤ} {d : ℤ}

theorem fixed [hp : Fact p.Prime] (e : p=4*m+1) (r : 1 ≤ k) (u : 2*k+2 ≤ p*m) :
    ∃ s, Lyric.Fits k (2*p-1) (height p (p*m)) s := by
  obtain ⟨f,h⟩ := existsRoot (p*m)
  have z := truncated h (by omega)
  obtain ⟨w,a,l,t⟩ := peak e z
  obtain ⟨s,b,i,j⟩ := realize p w a univ
  have o : 1 ≤ p := hp.out.pos
  have o₀ := prime_size e
  let P := tape f (p*m)
  have v := read f (p*m)
  obtain ⟨g,y⟩ := meets z v u
  have b₀ : 1 ≤ Lyric.dist s := by rw [Lyric.dist,j];exact l
  have d : Lyric.total s ≤ totalBound p (p*m) := by
    rw [Finset.card_univ,block_card] at i
    exact i
  have h₀ : Series.weight P ≤ mass p (p*m) := by
    rw [weight_one];exact tape_small o h (by omega)
  refine ⟨s,plan r b b₀ g h₀ (fun i l ↦ tape_small o h (by omega)) d y ?_⟩
  intro B
  rw [bracket_eval v j]
  obtain ⟨F,c⟩ := bracket_order t
  rw [c,eval_mul,eval_pow,eval_X]
  exact dvd_mul_of_dvd_left (pow_dvd_pow _ u) _

theorem quadratic [hp : Fact p.Prime] (e : p=4*m+1) :
    ∃ s, Lyric.Fits (power p m) (2*p-1) (height p (p*m)) s :=
  fixed e (power_size e).1 (power_size e).2

theorem effective [hp : Fact p.Prime] {N K b x : ℝ} {G X : ℕ → ℤ}
    (e : p=4*m+1) (h : Lyric.Scale N K b x) (l : (↑(2*p-1:ℕ):ℝ) ≤ N)
    (q : ∀ i ≤ 2*p-1, Lyric.raw N K b x i (G i) (X i)) :
    K^(4*power p m-1) < (10^6*(height p (p*m):ℝ)*N^3*b)^(power p m) :=
  Lyric.force h l (quadratic e) q

end
end A366724.Aster
#print axioms A366724.Aster.fixed
#print axioms A366724.Aster.quadratic
#print axioms A366724.Aster.effective
end
