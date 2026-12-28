import CheckedTree

/-!
# OEIS A366724. Local link to all four remaining conditions
EthyleneC2H4 with Codex.
Sources: https://github.com/lefttosolve2/open-math-agents/pull/239901 and
https://github.com/lefttosolve2/open-math-agents/pull/273426
This file uses the preceding verified local modules and retains all open premises.
-/

/- RoundRank -/
/-! A simultaneous rounding bound for an approximate integral dependency.
All coefficients are rounded using a single multiplier of controlled size. -/
namespace A366724.Mesh
open Finset

noncomputable def cost (n : ℕ) (B : ℝ) := 2*(2*n*B+1)^n

theorem cost_one {B : ℝ} (b : 1 ≤ B) (n : ℕ) : 1 ≤ cost n B := by
  unfold cost
  have a : 0 ≤ 2*(n:ℝ)*B := by positivity
  exact one_le_mul_of_one_le_of_one_le (by norm_num) (one_le_pow₀ (by linarith))

variable {α : Type} {I : ℕ → Prop}

theorem simultaneous (s : Finset α) (x : α → ℝ) {Q : ℕ} (q : 0 < Q) :
    ∃ (d : ℤ) (r : α → ℤ), d ≠ 0 ∧ |d| ≤ (Q:ℤ)^#s ∧
      ∀ j ∈ s, |(d:ℝ)*x j-r j| ≤ 1/Q := by
  classical
  let K := Q^#s
  let bucket (i : Fin (K+1)) (j : s) : Fin Q :=
    ⟨⌊Q * Int.fract ((i.val:ℝ)*x j)⌋₊, by
      rw [Nat.floor_lt (mul_nonneg (Nat.cast_nonneg _) (Int.fract_nonneg _))]
      exact mul_lt_of_lt_one_right (by positivity) (Int.fract_lt_one _)⟩
  obtain ⟨u,v,ne,eq⟩ := Fintype.exists_ne_map_eq_of_card_lt bucket
    (by simp only [Fintype.card_fun,Fintype.card_fin,Fintype.card_coe]; exact Nat.lt_succ_self _)
  have ul : (u.val:ℤ) ≤ (Q:ℤ)^#s := by exact_mod_cast (show u.val ≤ K from Nat.le_of_lt_succ u.isLt) 
  have vl : (v.val:ℤ) ≤ (Q:ℤ)^#s := by exact_mod_cast (show v.val ≤ K from Nat.le_of_lt_succ v.isLt)
  have sn : u.val ≠ v.val := fun e ↦ ne (Fin.ext e)
  refine ⟨(u.val:ℤ)-v.val,fun j ↦ ⌊(u.val:ℝ)*x j⌋-⌊(v.val:ℝ)*x j⌋,by omega,
    by rw [abs_le]; omega,?_⟩
  intro j hj
  let a := (u.val:ℝ)*x j
  let b := (v.val:ℝ)*x j
  have same : ⌊Q*Int.fract a⌋₊ = ⌊Q*Int.fract b⌋₊ :=
    congrArg Fin.val (congrFun eq ⟨j,hj⟩)
  have al := Nat.floor_le (show (0:ℝ) ≤ Q*Int.fract a by
    exact mul_nonneg (Nat.cast_nonneg _) (Int.fract_nonneg _))
  have bl := Nat.floor_le (show (0:ℝ) ≤ Q*Int.fract b by
    exact mul_nonneg (Nat.cast_nonneg _) (Int.fract_nonneg _))
  have ah := Nat.lt_floor_add_one ((Q:ℝ)*Int.fract a)
  have bh := Nat.lt_floor_add_one ((Q:ℝ)*Int.fract b)
  rw [same] at al ah
  push_cast
  rw [show ((u.val:ℝ)-v.val)*x j-((⌊a⌋:ℝ)-⌊b⌋) =
    Int.fract a-Int.fract b by unfold a b Int.fract; ring]
  rw [le_div_iff₀ (by positivity),← abs_of_pos (by positivity : 0 < (Q:ℝ)),← abs_mul,abs_le]
  constructor <;> linarith only [al,bl,ah,bh]

set_option maxHeartbeats 900000 in
theorem exact_span (s : Finset α) (n : ℕ) (num : #s ≤ n)
    (A : α → ℕ → ℤ) (z : ℕ → ℤ) (B : ℝ) (big : 1 ≤ B)
    (bd : ∀ j ∈ s, ∀ i, I i → |(A j i : ℝ)| ≤ B) (x : α → ℝ)
    (approx : ∀ i, I i →
      |(z i:ℝ) - ∑ j ∈ s, x j * A j i| * cost n B < 1) :
    ∃ y : α → ℝ, ∀ i, I i → (z i:ℝ) = ∑ j ∈ s, y j * A j i := by
  let Q := ⌊2*(n:ℝ)*B⌋₊+1
  have qp : 0 < Q := Nat.succ_pos _
  have ql : 2*(n:ℝ)*B < Q := by unfold Q; push_cast; exact Nat.lt_floor_add_one _
  have qh : (Q:ℝ) ≤ 2*n*B+1 := by
    unfold Q; push_cast; exact add_le_add (Nat.floor_le (by positivity)) le_rfl
  obtain ⟨d,r,ne,ds,ok⟩ := simultaneous s x qp
  have dpos : (d:ℝ) ≠ 0 := by exact_mod_cast ne
  have ds' : |(d:ℝ)| ≤ (2*n*B+1)^n := by
    have q1 : (1:ℝ) ≤ Q := by exact_mod_cast qp
    have used : |(d:ℝ)| ≤ (Q:ℝ)^#s := by exact_mod_cast ds
    exact (used.trans (pow_le_pow_right₀ q1 num)).trans (pow_le_pow_left₀ (by positivity) qh _)
  refine ⟨fun j ↦ (d:ℝ)⁻¹*r j,fun i hi ↦ ?_⟩
  have half : |(d:ℝ)*((z i:ℝ)-∑ j ∈ s, x j*A j i)| < 1/2 := by
    rw [abs_mul]
    apply lt_of_le_of_lt (mul_le_mul_of_nonneg_right ds' (abs_nonneg _))
    have h := approx i hi
    unfold cost at h
    linarith only [h]
  have rest : |∑ j ∈ s, ((d:ℝ)*x j-r j)*A j i| < 1/2 := by
    apply lt_of_le_of_lt (abs_sum_le_sum_abs _ _)
    calc
      _ ≤ ∑ _j ∈ s, 1/(Q:ℝ)*B := by
        apply sum_le_sum
        intro j hj
        rw [abs_mul]
        exact mul_le_mul (ok j hj) (bd j hj i hi) (abs_nonneg _) (by positivity)
      _ = (#s:ℝ)*B/Q := by rw [sum_const,nsmul_eq_mul]; ring
      _ < 1/2 := by
        rw [div_lt_iff₀ (by positivity)]
        linarith only [ql,mul_le_mul_of_nonneg_right
          (by exact_mod_cast num : (#s:ℝ) ≤ n) (by linarith : 0 ≤ B)]
  have total : |((d*z i-∑ j ∈ s, r j*A j i : ℤ):ℝ)| < 1 := by
    push_cast
    have t := (abs_add_le _ _).trans_lt (add_lt_add half rest)
    rw [show (1:ℝ)/2+1/2=1 by norm_num] at t
    simp only [mul_sub,mul_sum,sub_mul,sum_sub_distrib,mul_assoc] at t
    rw [abs_lt] at t ⊢
    constructor <;> linarith only [t.1,t.2]
  have h0 : |d*z i-∑ j ∈ s, r j*A j i| < 1 := by exact_mod_cast total
  rw [abs_lt] at h0
  have fact : d*z i=∑ j ∈ s, r j*A j i := by omega
  have fact' := congrArg (fun z : ℤ ↦ (z:ℝ)) fact
  push_cast at fact'
  simp only [mul_assoc]
  rw [← mul_sum,← fact',inv_mul_cancel_left₀ dpos]

end A366724.Mesh

/- Fit -/
namespace A366724.Mesh
open Polynomial Finset

def Fits (n : ℕ) (f : ℝ → ℝ) : Prop :=
  ∃ p : ℝ[X], p.natDegree ≤ n ∧ ∀ u, p.eval u = f u

variable {f g : ℝ → ℝ} {m n : ℕ}

theorem fixed (a : ℝ) : Fits 0 (fun _ ↦ a) :=
  ⟨C a,by simp,fun _ ↦ by simp⟩

theorem arg : Fits 1 (fun u ↦ u) := ⟨X,by simp,fun _ ↦ by simp⟩

theorem Fits.up (h : Fits m f) (le : m ≤ n) : Fits n f := by
  obtain ⟨p,b,e⟩ := h
  exact ⟨p,b.trans le,e⟩

theorem Fits.mul (h : Fits m f) (l : Fits n g) : Fits (m+n) (fun u ↦ f u*g u) := by
  obtain ⟨p,b,e⟩ := h
  obtain ⟨q,c,r⟩ := l
  exact ⟨p*q,natDegree_mul_le.trans (Nat.add_le_add b c),fun x ↦ by rw [eval_mul,e,r]⟩

theorem Fits.add (h : Fits m f) (l : Fits m g) : Fits m (fun u ↦ f u+g u) := by
  obtain ⟨p,b,e⟩ := h
  obtain ⟨q,c,r⟩ := l
  exact ⟨p+q,(natDegree_add_le _ _).trans (max_le b c),fun x ↦ by rw [eval_add,e,r]⟩

theorem Fits.sub (h : Fits m f) (l : Fits m g) : Fits m (fun u ↦ f u-g u) := by
  obtain ⟨p,b,e⟩ := h
  obtain ⟨q,c,r⟩ := l
  exact ⟨p-q,(natDegree_sub_le _ _).trans (max_le b c),fun x ↦ by rw [eval_sub,e,r]⟩

theorem Fits.scale (h : Fits n f) (c : ℝ) : Fits n (fun x ↦ c*f x) :=
  ((fixed c).mul h).up (by omega)

theorem Fits.pow (h : Fits m f) (i : ℕ) : Fits (i*m) (fun u ↦ (f u)^i) := by
  obtain ⟨p,b,e⟩ := h
  exact ⟨p^i,natDegree_pow_le.trans (Nat.mul_le_mul_left _ b),fun x ↦ by rw [eval_pow,e]⟩

theorem fit_sum {ι : Type} {s : Finset ι} {v : ι → ℝ → ℝ}
    (h : ∀ i ∈ s, Fits n (v i)) : Fits n (fun u ↦ ∑ i ∈ s, v i u) := by
  classical
  induction s using Finset.induction_on with
  | empty => simpa using (fixed 0).up (Nat.zero_le n)
  | @insert a s ha ih =>
    simp only [sum_insert ha]
    exact (h a (mem_insert_self _ _)).add
      (ih fun i hi ↦ h i (mem_insert_of_mem hi))

theorem line (a b : ℝ) : Fits 1 (fun x ↦ a-b*x) :=
  ((fixed a).up (by decide : 0 ≤ 1)).sub (arg.scale b)

theorem Fits.components (h : Fits n f) :
    ∃ c : ℕ → ℝ, ∀ x, f x=∑ j ∈ range (n+1), c j*x^j := by
  obtain ⟨p,b,e⟩ := h
  exact ⟨p.coeff,fun x ↦ by rw [← e]; exact eval_eq_sum_range' (Nat.lt_succ_of_le b) _⟩

theorem Fits.bound_degree {p : ℝ[X]} (h : p.natDegree ≤ n) {k : ℕ} (l : n < k) :
    p.degree < k := degree_le_natDegree.trans_lt (by exact_mod_cast h.trans_lt l)

theorem separate {F : ℝ → ℝ → ℝ}
    (fx : ∀ y, Fits n (fun x ↦ F x y)) (fy : ∀ x, Fits m (F x)) :
    ∃ c : ℕ × ℕ → ℝ, ∀ x y, F x y =
      ∑ j ∈ range (m+1) ×ˢ range (n+1), c j * (x^j.2*y^j.1) := by
  let s := range (m+1)
  let v (k : ℕ) := (k:ℝ)
  let b (i j : ℕ) := (Lagrange.basis s v i).coeff j
  let d (j : ℕ) (x : ℝ) := ∑ i ∈ s, b i j * F x (v i)
  have fit (j : ℕ) : Fits n (d j) :=
    fit_sum (v:=fun i x ↦ b i j*F x (v i)) fun i _ ↦ (fx (v i)).scale _
  choose c hc using fun j ↦ (fit j).components
  refine ⟨fun a ↦ c a.1 a.2,fun x y ↦ ?_⟩
  obtain ⟨p,le,e⟩ := fy x
  have pin : Set.InjOn v s := fun i _ j _ h ↦ by unfold v at h; exact_mod_cast h
  have pol := Lagrange.eq_interpolate pin
    (Fits.bound_degree le (show m < #s by simp [s]))
  rw [Lagrange.interpolate_apply] at pol
  have coef (j : ℕ) : p.coeff j = d j x := by
    rw [pol,finsetSum_coeff]
    apply sum_congr rfl
    intro i _
    rw [coeff_C_mul,e,mul_comm]
  rw [← e y,eval_eq_sum_range' (Nat.lt_succ_of_le le),sum_product]
  apply sum_congr rfl
  intro j _
  rw [coef,hc,sum_mul]
  apply sum_congr rfl
  intro i _
  ring

theorem Fits.divstep (h : Fits (n+1) f) (a : ℝ) :
    ∃ g, Fits n g ∧ ∀ x, f x-f a=(x-a)*g x := by
  obtain ⟨p,b,e⟩ := h
  let q := p-C (p.eval a)
  let r := q /ₘ (X-C a)
  have root : q.IsRoot a := by simp [q,IsRoot]
  have eq : (X-C a)*r=q := mul_divByMonic_eq_iff_isRoot.mpr root
  have d : q.natDegree ≤ n+1 := (natDegree_sub_le _ _).trans (max_le b (by simp))
  have le : r.natDegree ≤ n := by
    unfold r
    rw [natDegree_divByMonic _ (monic_X_sub_C _),natDegree_X_sub_C]
    omega
  refine ⟨fun x ↦ r.eval x,⟨r,le,fun _ ↦ rfl⟩,?_⟩
  intro x
  have t := congrArg (eval x) eq
  simpa only [q,eval_mul,eval_sub,eval_X,eval_C,e] using t.symm

end A366724.Mesh

/- Interpolate -/
namespace A366724.Mesh
open Finset Polynomial

variable {f : ℝ → ℝ} {n : ℕ} {M δ : ℝ} {w : ℕ → ℝ} {s : Finset ℕ}

def Apart (w : ℕ → ℝ) (s : Finset ℕ) (δ : ℝ) : Prop :=
  ∀ i ∈ s, ∀ j ∈ s, i ≠ j → δ ≤ |w i - w j|

theorem smaller {g : ℝ → ℝ} {j : ℕ}
    (ap : Apart w s δ) (dp : 0 < δ) (mem : j ∈ s)
    (bd : ∀ i ∈ s, |f (w i)| ≤ M)
    (e : ∀ x, f x-f (w j)=(x-w j)*g x) :
    ∀ i ∈ s.erase j, |g (w i)| ≤ 2*M/δ := by
  intro i hi
  obtain ⟨ne,him⟩ := mem_erase.mp hi
  rw [le_div_iff₀ dp,mul_comm]
  have up := (abs_sub _ _).trans (add_le_add (bd i him) (bd _ mem))
  rw [e,abs_mul,← two_mul] at up
  exact (mul_le_mul_of_nonneg_right (ap i him j mem ne) (abs_nonneg _)).trans up

theorem interp (fit : Fits n f) (num : n < #s) (ap : Apart w s δ)
    (dp : 0 < δ) (mp : 0 ≤ M) (bd : ∀ i ∈ s, |f (w i)| ≤ M)
    (y R : ℝ) (rp : 0 ≤ R) (dist : ∀ i ∈ s, |y-w i| ≤ R*δ) :
    |f y| ≤ M*(1+2*R)^n := by
  induction n generalizing f s M with
  | zero =>
    obtain ⟨p,b,h⟩ := fit
    obtain ⟨j,hj⟩ := card_pos.mp num
    have d : f y=f (w j) := by
      rw [← h,← h,eq_C_of_natDegree_eq_zero (show p.natDegree=0 by omega)]
      simp
    rw [d,pow_zero,mul_one]
    exact bd j hj
  | succ n ih =>
    obtain ⟨j,hj⟩ := card_pos.mp (show 0 < #s by omega)
    obtain ⟨g,pg,shift⟩ := fit.divstep (w j)
    have few : n < #(s.erase j) := by rw [card_erase_of_mem hj]; omega
    have inc := erase_subset j s
    have est := ih pg few (fun i hi a ha ↦ ap i (inc hi) a (inc ha))
      (show 0 ≤ 2*M/δ by positivity) (smaller ap dp hj bd shift) (fun i hi ↦ dist i (inc hi))
    have one : 1 ≤ (1+2*R)^n := one_le_pow₀ (by linarith)
    have h := mul_le_mul (dist j hj) est (abs_nonneg _) (by positivity)
    have t := abs_add_le (f y-f (w j)) (f (w j))
    rw [sub_add_cancel,shift,abs_mul] at t
    have id : R*δ*(2*M/δ*(1+2*R)^n) = 2*R*M*(1+2*R)^n := by field_simp
    rw [id] at h
    rw [pow_succ]
    linarith only [t,h,bd j hj,mul_le_mul_of_nonneg_left one mp]

theorem move (fit : Fits (n+1) f) (num : n+1 < #s) (ap : Apart w s δ)
    (dp : 0 < δ) (mp : 0 ≤ M) (bd : ∀ i ∈ s, |f (w i)| ≤ M)
    (y R : ℝ) (rp : 0 ≤ R) (dist : ∀ i ∈ s, |y-w i| ≤ R*δ)
    (j : ℕ) (hj : j ∈ s) :
    |f y-f (w j)| ≤ |y-w j| * (2*M/δ*(1+2*R)^n) := by
  obtain ⟨g,pg,e⟩ := fit.divstep (w j)
  have few : n < #(s.erase j) := by rw [card_erase_of_mem hj]; omega
  have inc := erase_subset j s
  rw [e,abs_mul]
  exact mul_le_mul_of_nonneg_left (interp pg few (fun i hi a ha ↦ ap i (inc hi) a (inc ha))
    dp (by positivity) (smaller ap dp hj bd e) y R rp (fun i hi ↦ dist i (inc hi))) (abs_nonneg _)

theorem close_or_spread {B r : ℕ} (len : #s > B*r) (dp : 0 < δ) (w : ℕ → ℝ) :
    (∃ j ∈ s, ∃ u ⊆ s, B < #u ∧ ∀ i ∈ u, |w i-w j| < δ) ∨
    (∃ u ⊆ s, r < #u ∧ Apart w u δ) := by
  classical
  induction r generalizing s with
  | zero =>
    obtain ⟨j,hj⟩ := card_pos.mp (show 0 < #s by simpa using len)
    exact Or.inr ⟨{j},singleton_subset_iff.mpr hj,by simp,by simp [Apart]⟩
  | succ r ih =>
    obtain ⟨j,hj⟩ := card_pos.mp (show 0 < #s by omega)
    let v := s.filter fun i ↦ |w i-w j| < δ
    have sub : v ⊆ s := filter_subset _ _
    by_cases c : B < #v
    · exact Or.inl ⟨j,hj,v,sub,c,fun i hi ↦ (mem_filter.mp hi).2⟩
    have rest : #(s \ v) > B*r := by
      rw [card_sdiff_of_subset sub]
      rw [Nat.mul_succ] at len; omega
    have back (i) (h : i ∈ s \ v) : i ∈ s ∧ δ ≤ |w i-w j| := by
      obtain ⟨hs,hv⟩ := mem_sdiff.mp h
      exact ⟨hs,le_of_not_gt (fun bad ↦ hv (mem_filter.mpr ⟨hs,bad⟩))⟩
    rcases ih rest with ⟨a,ha,u,hu,ct,g⟩|⟨u,hu,ct,g⟩
    · exact Or.inl ⟨a,(back a ha).1,u,hu.trans sdiff_subset,ct,g⟩
    have lo (i) (hi : i ∈ u) := (back _ (hu hi)).2
    have ne : j ∉ u := by
      intro e
      have h := lo j e
      rw [sub_self,abs_zero] at h
      linarith
    refine Or.inr ⟨insert j u,insert_subset hj (hu.trans sdiff_subset),
      by rw [card_insert_of_notMem ne]; omega,?_⟩
    intro a ha b hb ab
    rcases mem_insert.mp ha with rfl|a'
    · have bu := (mem_insert.mp hb).resolve_left (Ne.symm ab)
      rw [abs_sub_comm]
      exact lo _ bu
    rcases mem_insert.mp hb with rfl|b'
    · exact lo _ a'
    exact g _ a' _ b' ab
end A366724.Mesh

/- Detect -/
namespace A366724.Mesh
open Finset
variable {D L T N r B : ℕ} {U δ : ℝ}

def block (j T L : ℕ) := Icc (j*T) (j*T+L)

def Cluster (w : ℕ → ℝ) (B L N : ℕ) (δ : ℝ) : Prop :=
  ∃ a ≤ N, ∃ r : ℝ, ∃ s : Finset ℕ, B < #s ∧
    ∀ i ∈ s, a ≤ i ∧ i ≤ a+L ∧ i ≤ N ∧ |w i-r| < δ

theorem points_apart {T : ℕ} (s : Finset ℕ) :
    Apart (fun j ↦ ((j*T:ℕ):ℝ)) s T := by
  intro i _ j _ ne
  push_cast
  rw [← sub_mul,abs_mul,abs_of_nonneg (Nat.cast_nonneg (α:=ℝ) T)]
  have e : (1:ℝ) ≤ |(i:ℝ)-j| := by
    rw [le_abs]
    rcases lt_or_gt_of_ne ne with l|g
    · right; have : (i:ℝ)+1 ≤ j := by exact_mod_cast (show i+1 ≤ j by omega)
      linarith
    · left; have : (j:ℝ)+1 ≤ i := by exact_mod_cast (show j+1 ≤ i by omega)
      linarith
  exact le_mul_of_one_le_left (by positivity) e

theorem dense_block (w : ℕ → ℝ) (j : ℕ) (dp : 0 < δ) (wide : B*r ≤ L)
    (room : j*T+L ≤ N) (no : ¬ Cluster w B L N δ) :
    ∃ s ⊆ block j T L, r < #s ∧ Apart w s δ := by
  have len : #(block j T L) > B*r := by
    rw [block,Nat.card_Icc]; omega
  rcases close_or_spread len dp w with ⟨a,_,s,sub,ct,h⟩|u
  · apply False.elim
    apply no
    refine ⟨j*T,by omega,w a,s,ct,fun i hi ↦ ?_⟩
    have ⟨l,g⟩ := mem_Icc.mp (sub hi)
    exact ⟨l,g,g.trans room,h _ hi⟩
  exact u

def Rect (D r : ℕ) (F : ℝ → ℝ → ℝ) :=
  (∀ y, Fits D (fun x ↦ F x y)) ∧ (∀ x, Fits r (F x))

noncomputable def need (D r L : ℕ) (U δ : ℝ) :=
  2*L*(1+2*((D:ℝ)+2))^D*(1+2*(2*U/δ))^r

set_option maxHeartbeats 750000 in
theorem detect (w : ℕ → ℝ) (F : ℝ → ℝ → ℝ) (deg : Rect (D+1) r F)
    (up : 0 ≤ U) (dp : 0 < δ) (tp : 0 < T) (step : L ≤ T)
    (wide : B*r ≤ L) (room : (D+1)*T+L ≤ N)
    (gap : need D r L U δ < T) (size : ∀ i ≤ N, |w i| ≤ U)
    (zero : ∀ i ≤ N, F i (w i)=0) (ne : ∃ y, F 0 y ≠ 0) :
    Cluster w B L N δ := by
  classical
  by_contra no
  let s := range (D+2)
  let v (j : ℕ) := ((j*T:ℕ):ℝ)
  let S := s ×ˢ range (N+1)
  have sm : 0 ∈ s := mem_range.mpr (by omega)
  have non : S.Nonempty := ⟨(0,0),mem_product.mpr ⟨sm,mem_range.mpr (by omega)⟩⟩
  obtain ⟨⟨j,z⟩,mem,mx⟩ := exists_max_image S (fun p ↦ |F (v p.1) (w p.2)|) non
  obtain ⟨hj,hz⟩ := mem_product.mp mem
  let M := |F (v j) (w z)|
  have mp : 0 ≤ M := abs_nonneg _
  have bd (i) (hi : i ≤ N) (a) (ha : a ∈ s) : |F (v a) (w i)| ≤ M :=
    mx (a,i) (mem_product.mpr ⟨ha,mem_range.mpr (by omega)⟩)
  have Tr : 0 < (T:ℝ) := by exact_mod_cast tp
  have window (a) (ha : a ∈ s) : a*T+L ≤ N := by
    have h : a ≤ D+1 := Nat.le_of_lt_succ (mem_range.mp ha)
    have := Nat.mul_le_mul_right T h
    omega
  have strict : 0 < M := by
    by_contra! bad
    obtain ⟨u,sub,num,ap⟩ := dense_block w 0 dp wide (window _ sm) no
    obtain ⟨y,yn⟩ := ne
    have tiny (i) (hi : i ∈ u) : |F (v 0) (w i)| ≤ 0 :=
      (bd i ((mem_Icc.mp (sub hi)).2.trans (window _ sm)) 0 sm).trans bad
    have dist (i) (hi : i ∈ u) : |y-w i| ≤ ((|y|+U)/δ)*δ := by
      rw [div_mul_cancel₀ _ dp.ne']
      exact (abs_sub _ _).trans (add_le_add le_rfl (size _ ((mem_Icc.mp (sub hi)).2.trans (window _ sm))))
    have b := interp (deg.2 _) num ap dp le_rfl tiny y _ (by positivity) dist
    rw [zero_mul,show v 0=0 by simp [v]] at b
    exact (abs_pos.mpr yn).not_ge b
  obtain ⟨u,sub,num,ap⟩ := dense_block w j dp wide (window _ hj) no
  let R : ℝ := D+2
  let E := (L:ℝ)*(2*M/T*(1+2*R)^D)
  have rp : 0 ≤ R := by unfold R; positivity
  have near (i) (hi : i ∈ u) : |F (v j) (w i)| ≤ E := by
    obtain ⟨l,h⟩ := mem_Icc.mp (sub hi)
    have big := h.trans (window j hj)
    have bounds : i ≤ (D+2)*T := by
      have a := Nat.mul_le_mul_right T (show j ≤ D+1 from Nat.le_of_lt_succ (mem_range.mp hj))
      rw [Nat.succ_mul D.succ T]
      exact h.trans (Nat.add_le_add a step)
    have ds (a) (ha : a ∈ s) : |(i:ℝ)-v a| ≤ R*T := by
      have hh := Nat.mul_le_mul_right T (show a ≤ D+2 from (mem_range.mp ha).le)
      have h1 : (i:ℝ) ≤ R*T := by unfold R; exact_mod_cast bounds
      have h2 : v a ≤ R*T := by unfold v R; exact_mod_cast hh
      have nn : 0 ≤ v a := by unfold v; positivity
      rw [abs_le]; constructor <;> linarith [Nat.cast_nonneg (α:=ℝ) i]
    have dx : |(i:ℝ)-v j| ≤ L := by
      have p : v j ≤ (i:ℝ) := by unfold v; exact_mod_cast l
      rw [abs_of_nonneg (sub_nonneg.mpr p),sub_le_iff_le_add']
      unfold v
      exact_mod_cast h
    have mv := move (deg.1 (w i)) (show D+1 < #s by simp [s]) (points_apart s)
      Tr mp (bd i big) (i:ℝ) R rp ds j hj
    change |F i (w i) - F (v j) (w i)| ≤ |(i:ℝ)-v j| * (2*M/T*(1+2*R)^D) at mv
    rw [zero _ big,zero_sub,abs_neg] at mv
    exact mv.trans (mul_le_mul_of_nonneg_right dx (by positivity))
  have out (i) (hi : i ∈ u) : |w z-w i| ≤ (2*U/δ)*δ := by
    rw [div_mul_cancel₀ _ dp.ne']
    have e := size z (Nat.le_of_lt_succ (mem_range.mp hz))
    exact (abs_sub _ _).trans (by linarith [size i ((mem_Icc.mp (sub hi)).2.trans (window j hj))])
  have final := interp (deg.2 _) num ap dp (show 0 ≤ E by unfold E; positivity)
    near (w z) (2*U/δ) (by positivity) out
  have too : E*(1+2*(2*U/δ))^r < M := by
    apply lt_of_mul_lt_mul_right _ Tr.le
    calc
      _ = M*need D r L U δ := by unfold E need R; field_simp
      _ < _ := mul_lt_mul_of_pos_left gap strict
  exact too.not_ge final
end A366724.Mesh

/- Restore -/
namespace A366724.Mesh
open Finset Polynomial
variable {m n N : ℕ} {V : ℝ} {I : ℕ → Prop}

noncomputable def price (m n : ℕ) (V : ℝ) :=
  cost ((n+1)*(m+1)) (V^(m+n))

theorem price_pos (m n : ℕ) (h : 1 ≤ V) : 0 < price m n V :=
  lt_of_lt_of_le zero_lt_one (cost_one (one_le_pow₀ h) _)

def Broad (m n : ℕ) (Q : ℝ → ℝ → ℝ) :=
  ∀ (p r : ℕ) {f g : ℝ → ℝ}, Fits p f → Fits r g →
    Fits (m*p+n*r) (fun u ↦ Q (f u) (g u))

theorem recover (x y z : ℕ → ℤ) (Q : ℝ → ℝ → ℝ) (h : Rect m n Q)
    (v : 1 ≤ V) (hx : ∀ i, I i → |(x i:ℝ)| ≤ V)
    (hy : ∀ i, I i → |(y i:ℝ)| ≤ V)
    (e : ∀ i, I i → |(z i:ℝ) - Q (x i) (y i)| * price m n V < 1) :
    ∃ R, Broad m n R ∧ ∀ i, I i → (z i:ℝ) = R (x i) (y i) := by
  let s := range (n+1) ×ˢ range (m+1)
  let A (j : ℕ × ℕ) (i : ℕ) := (x i)^j.2*(y i)^j.1
  have box (j : ℕ × ℕ) (hj : j ∈ s) : j.1 ≤ n ∧ j.2 ≤ m := by
    simpa [s] using hj
  have bound (j) (hj : j ∈ s) (i) (hi : I i) : |(A j i:ℝ)| ≤ V^(m+n) := by
    unfold A
    push_cast
    rw [abs_mul,abs_pow,abs_pow,pow_add]
    obtain ⟨l,r⟩ := box _ hj
    have p := zero_le_one.trans v
    exact mul_le_mul ((pow_le_pow_left₀ (abs_nonneg _) (hx i hi) _).trans
      (pow_le_pow_right₀ v r)) ((pow_le_pow_left₀ (abs_nonneg _) (hy i hi) _).trans
      (pow_le_pow_right₀ v l)) (by positivity) (by positivity)
  obtain ⟨c,eq⟩ := separate h.1 h.2
  obtain ⟨b,hb⟩ := exact_span (I:=I) s ((n+1)*(m+1)) (by simp [s]) A z _
    (one_le_pow₀ v) bound c (by
      intro i hi
      have q := e i hi
      rw [eq] at q
      simpa only [price,s,A,Int.cast_mul,Int.cast_pow] using q)
  refine ⟨fun u t ↦ ∑ j ∈ s, b j * (u^j.2*t^j.1),?_,?_⟩
  · intro p r f g fp gr
    apply fit_sum (v:=fun j u ↦ b j*(f u^j.2*g u^j.1))
    intro j hj
    obtain ⟨u,w⟩ := box j hj
    exact (((fp.pow _).mul (gr.pow _)).scale _).up
      (Nat.add_le_add (Nat.mul_le_mul_right p w) (Nat.mul_le_mul_right r u))
  · intro i hi
    simpa only [A,Int.cast_mul,Int.cast_pow] using hb i hi

theorem recover_line (a : ℕ) (z : ℕ → ℤ) {F : ℝ → ℝ} (fit : Fits m F)
    (v : 1 ≤ V) (hx : ∀ i, I i → |(i:ℝ)-a| ≤ V)
    (e : ∀ i, I i → |(z i:ℝ) - F i| * price m 0 V < 1) :
    ∃ R, Fits m R ∧ ∀ i, I i → (z i:ℝ) = R i := by
  let Q (u _ : ℝ) := F (u+a)
  have h : Rect m 0 Q := by
    refine ⟨fun _ ↦ ?_,fun x ↦ fixed _⟩
    obtain ⟨c,hc⟩ := fit.components
    unfold Q
    simp_rw [hc]
    apply fit_sum (v:=fun j u ↦ c j*(u+(a:ℝ))^j)
    intro i hi
    exact (((arg.add ((fixed (a:ℝ)).up (by decide))).pow i).scale _).up (by simpa using hi)
  have vp := zero_le_one.trans v
  obtain ⟨R,d,g⟩ := recover (I:=I) (fun i ↦ (i:ℤ)-a) (fun _ ↦ 0) z Q h v
    (by intro i hi; push_cast; exact hx _ hi) (by simp [vp])
    (by intro i hi; simpa [Q] using e i hi)
  refine ⟨fun u ↦ R (u-a) 0,?_,?_⟩
  · exact (d 1 0 (arg.sub ((fixed (a:ℝ)).up (by decide))) (fixed _)).up (by simp)
  · intro i hi; simpa using g i hi

noncomputable def boxSize (n N : ℕ) (U : ℝ) := 1+U+((n:ℝ)+1)*((N:ℝ)+1)^n+N

theorem rounded {P : ℝ → ℝ} (h : Fits n P) (f : ℕ → ℤ)
    {U : ℝ} (near : ∀ i ≤ N, |(f i:ℝ)-P i| ≤ U) :
    ∃ R : ℝ → ℝ, ∃ y : ℕ → ℤ, Fits n R ∧
      (∀ i, (y i:ℝ) = (f i:ℝ) - R i) ∧ ∀ i ≤ N, |(y i:ℝ)| ≤ boxSize n N U := by
  obtain ⟨c,eq⟩ := h.components
  let R (u : ℝ) := ∑ j ∈ range (n+1), (⌊c j⌋:ℝ)*u^j
  let y (i : ℕ) := f i - ∑ j ∈ range (n+1), ⌊c j⌋*(i:ℤ)^j
  have rep (i) : (y i:ℝ) = (f i:ℝ) - R i := by unfold y R; push_cast; rfl
  refine ⟨R,y,?_,rep,?_⟩
  · apply fit_sum (v:=fun j u ↦ (⌊c j⌋:ℝ)*u^j)
    intro j hj
    exact ((arg.pow j).scale _).up (by simpa using hj)
  intro i hi
  have e : |P i - R i| ≤ ((n:ℝ)+1)*((N:ℝ)+1)^n := by
    unfold R
    rw [eq,← sum_sub_distrib]
    apply (abs_sum_le_sum_abs _ _).trans
    have l : (i:ℝ) ≤ N := by exact_mod_cast hi
    calc
      _ ≤ ∑ _j ∈ range (n+1), ((N:ℝ)+1)^n := by
        apply sum_le_sum
        intro j hj
        rw [← sub_mul,abs_mul,abs_pow,abs_of_nonneg (Nat.cast_nonneg (α:=ℝ) i)]
        have d : |c j-⌊c j⌋| ≤ 1 := by
          rw [abs_le]; constructor <;> linarith [Int.floor_le (c j),Int.lt_floor_add_one (c j)]
        apply (mul_le_mul_of_nonneg_right d (by positivity : 0 ≤ (i:ℝ)^j)).trans
        rw [one_mul]
        exact (pow_le_pow_left₀ (Nat.cast_nonneg _) (by linarith : (i:ℝ) ≤ N+1) j).trans
          (pow_le_pow_right₀ (by linarith) (by simpa using hj))
      _ = _ := by simp
  rw [rep]
  exact (abs_sub_le (f i:ℝ) (P i) (R i)).trans ((add_le_add (near _ hi) e).trans
    (by unfold boxSize; linarith [Nat.cast_nonneg (α:=ℝ) N]))

end A366724.Mesh

/- Quotient -/
namespace A366724.Mesh
open Finset Polynomial

noncomputable def divApprox (a b d x u : ℝ) :=
  (a-b*x)*(∑ j ∈ range 11, (1-d⁻¹*u)^j)*d⁻¹

theorem div_close {a b d x u z t E G : ℝ} (tp : 1 ≤ t) (bp : t^5 ≤ d)
    (gp : 0 ≤ G) (ep : 0 ≤ E) (small : |u-d| ≤ E*t^4) (cap : |z| ≤ G*t^10)
    (aff : u*z=a-b*x) :
    |z-divApprox a b d x u| * t ≤ G*E^11 := by
  have pt := zero_lt_one.trans_le tp
  have pd := lt_of_lt_of_le (by positivity : 0 < t^5) bp
  have eq : z-divApprox a b d x u = z*(1-d⁻¹*u)^11 := by
    unfold divApprox
    rw [← aff]
    have h := geom_sum_mul_neg (1-d⁻¹*u) 11
    linear_combination -z*h
  have mid : |1-d⁻¹*u| ≤ E/t := by
    rw [show 1-d⁻¹*u=(d-u)/d by field_simp,abs_div,abs_of_pos pd,abs_sub_comm]
    apply (div_le_div_of_nonneg_right small pd.le).trans
    apply (div_le_div_of_nonneg_left (by positivity : 0 ≤ E*t^4) (by positivity) bp).trans
    exact le_of_eq (by field_simp)
  rw [eq,abs_mul,abs_pow]
  apply (mul_le_mul_of_nonneg_right (mul_le_mul cap
    (pow_le_pow_left₀ (abs_nonneg _) mid 11) (by positivity) (by positivity)) pt.le).trans
  exact le_of_eq (by field_simp)

theorem div_fits {F : ℝ → ℝ} {m n : ℕ} (a b d : ℝ) (h : Fits m F)
    (nn : 1+10*m ≤ n) : Fits n (fun x ↦ divApprox a b d x (F x)) := by
  have sub : Fits m (fun x ↦ 1-d⁻¹*F x) :=
    ((fixed 1).up (Nat.zero_le m)).sub (h.scale _)
  have g : Fits (10*m) (fun x ↦ ∑ j ∈ range 11, (1-d⁻¹*F x)^j) := by
    apply fit_sum (v:=fun j x ↦ (1-d⁻¹*F x)^j)
    intro j hj
    exact (sub.pow j).up (Nat.mul_le_mul_right _ (Nat.le_of_lt_succ (mem_range.mp hj)))
  exact (((line a b).mul g).mul (fixed _)).up (by omega)

theorem div_rect {F : ℝ → ℝ} {m n : ℕ} (a b d : ℝ) (h : Fits m F)
    (nn : 1+10*m ≤ n) : Rect n 10 (fun x y ↦ divApprox a b d x (F x+y)) := by
  constructor
  · intro y
    exact div_fits a b d (h.add ((fixed y).up (Nat.zero_le _))) nn
  · intro x
    have t : Fits 1 (fun y ↦ 1-d⁻¹*(F x+y)) :=
      ((fixed _).up (by decide)).sub ((((fixed (F x)).up (by decide)).add arg).scale _)
    have s : Fits 10 (fun y ↦ ∑ j ∈ range 11, (1-d⁻¹*(F x+y))^j) := by
      apply fit_sum (v:=fun j y ↦ (1-d⁻¹*(F x+y))^j)
      intro j hj
      exact (t.pow j).up (by have := mem_range.mp hj; omega)
    exact ((s.scale (a-b*x)).mul (fixed _)).up (by decide)

theorem two_factors {s : Finset ℕ} {m n : ℕ} {f g : ℝ → ℝ} {a b : ℝ}
    (fdeg : Fits m f) (gdeg : Fits n g) (card : m+n < #s)
    (nf : ∃ i ∈ s, ∃ j ∈ s, f i ≠ f j) (ng : ∃ i ∈ s, ∃ j ∈ s, g i ≠ g j)
    (eq : ∀ i ∈ s, f i*g i = a-b*i) : False := by
  obtain ⟨p,hp,ep⟩ := fdeg
  obtain ⟨q,hq,eq'⟩ := gdeg
  obtain ⟨r,hr,er⟩ := line a b
  have non {z : ℝ[X]} {v : ℝ → ℝ} (e : ∀ x, z.eval x = v x)
      (ne : ∃ i ∈ s, ∃ j ∈ s, v i ≠ v j) : 0 < z.natDegree := by
    obtain ⟨i,_,j,_,h⟩ := ne
    by_contra! bad
    rw [← e,← e,eq_C_of_natDegree_eq_zero (show z.natDegree=0 by omega),eval_C,eval_C] at h
    contradiction
  have pp := non ep nf
  have pq := non eq' ng
  have same : p*q=r := by
    apply eq_of_degrees_lt_of_eval_index_eq (v:=fun i : ℕ ↦ (i:ℝ)) s
      (fun i _ j _ h ↦ by change (i:ℝ) = j at h; exact_mod_cast h)
      (Fits.bound_degree (natDegree_mul_le.trans (Nat.add_le_add hp hq)) card)
      (Fits.bound_degree hr (by omega))
    intro i hi
    rw [eval_mul,ep,eq',er,eq i hi]
  have pe : p ≠ 0 := by intro h; simp [h] at pp
  have qe : q ≠ 0 := by intro h; simp [h] at pq
  rw [← same,natDegree_mul pe qe] at hr
  omega

end A366724.Mesh

/- NoProduct -/
/-! If the row errors are very close on sufficiently many nearby indices, the
two integral factors coincide there with polynomials, which is impossible.
Otherwise the bounded columns produce a bivariate relation and force a cluster. -/
namespace A366724.Mesh
open Finset

structure Straight (N : ℕ) (a b d : ℝ) (f g : ℕ → ℤ) : Prop where
  ne : a ≠ 0
  val : ∀ i ≤ N, (f i:ℝ)*g i = a-b*i
  left : ∀ i ≤ N, ∀ j ≤ N, i < j → f i ≠ f j
  right : ∀ i ≤ N, ∀ j ≤ N, i < j → g i ≠ g j

variable {N n m L D T : ℕ} {a b d U δ : ℝ} {f g : ℕ → ℤ} {P : ℝ → ℝ}

theorem distinct_on {F : ℝ → ℝ} {s : Finset ℕ} (big : 1 < #s)
    (le : ∀ i ∈ s, i ≤ N) (h : ∀ i ≤ N, ∀ j ≤ N, i < j → f i ≠ f j)
    (e : ∀ i ∈ s, (f i:ℝ) = F i) :
    ∃ i ∈ s, ∃ j ∈ s, F i ≠ F j := by
  obtain ⟨i,hi,j,hj,ne⟩ := one_lt_card.mp big
  refine ⟨i,hi,j,hj,?_⟩
  rw [← e _ hi,← e _ hj]
  have g : f i ≠ f j := by
    rcases lt_or_gt_of_ne ne with lt|lt
    · exact h _ (le i hi) _ (le j hj) lt
    exact (h _ (le j hj) _ (le i hi) lt).symm
  exact_mod_cast g

set_option maxHeartbeats 700000 in
theorem no_cluster (p : Straight N a b d f g)
    (degree : Fits n P) (count : 1+10*n ≤ m)
    (tiny : δ*price n 0 ((L:ℝ)+1) ≤ 1)
    (close : ∀ i ≤ N, |(g i:ℝ)-divApprox a b d i (f i)| * price m 0 ((L:ℝ)+1) < 1) :
    ¬ Cluster (fun i ↦ (f i:ℝ)-P i) (n+m) L N δ := by
  rintro ⟨k,_,r,s,card,h⟩
  have v : 1 ≤ (L:ℝ)+1 := by linarith [Nat.cast_nonneg (α:=ℝ) L]
  have box (i) (hi : i ∈ s) : |(i:ℝ)-k| ≤ (L:ℝ)+1 := by
    obtain ⟨l,u,_⟩ := h i hi
    have low : (k:ℝ) ≤ i := by exact_mod_cast l
    have up : (i:ℝ) ≤ k+L := by exact_mod_cast u
    rw [abs_of_nonneg (sub_nonneg.mpr low)]; linarith
  have le (i) (hi : i ∈ s) := (h i hi).2.2.1
  obtain ⟨F,hf,ef⟩ := recover_line (I:=fun i ↦ i ∈ s) k f
    (degree.add ((fixed r).up (Nat.zero_le _))) v box (by
      intro i hi
      rw [← sub_sub]
      exact lt_of_lt_of_le (mul_lt_mul_of_pos_right (h i hi).2.2.2 (price_pos n 0 v)) tiny)
  obtain ⟨G,hg,eg⟩ := recover_line (I:=fun i ↦ i ∈ s) k g
    (div_fits a b d hf count) v box (by
      intro i hi
      rw [← ef i hi]
      exact close i (le i hi))
  have ct : 1 < #s := by omega
  apply two_factors (a:=a) (b:=b) hf hg card (distinct_on ct le p.left ef)
    (distinct_on ct le p.right eg)
  intro i hi
  rw [← ef i hi,← eg i hi]
  exact p.val i (le i hi)

set_option maxHeartbeats 900000 in
theorem no_product (p : Straight N a b d f g)
    (degree : Fits n P) (count : 1+10*n ≤ m) (width : n+(m*1+10*n) ≤ D+1)
    (dp : 0 < δ) (up : 0 ≤ U) (tp : 0 < T) (step : L ≤ T)
    (wide : (n+m)*11 ≤ L) (room : (D+1)*T+L ≤ N)
    (gap : need D 11 L U δ < T)
    (small : ∀ i ≤ N, |(f i:ℝ)-P i| ≤ U)
    (tiny : δ*price n 0 ((L:ℝ)+1) ≤ 1)
    (localQ : ∀ i ≤ N, |(g i:ℝ)-divApprox a b d i (f i)| * price m 0 ((L:ℝ)+1) < 1)
    (globalQ : ∀ i ≤ N, |(g i:ℝ)-divApprox a b d i (f i)| * price m 10 (boxSize n N U) < 1) :
    False := by
  obtain ⟨R,y,dr,eq,near⟩ := rounded degree f small
  have box : (N:ℝ)+1 ≤ boxSize n N U := by
    unfold boxSize
    linarith [show 0 ≤ ((n:ℝ)+1)*((N:ℝ)+1)^n by positivity]
  have large : 1 ≤ boxSize n N U := by linarith [Nat.cast_nonneg (α:=ℝ) N]
  obtain ⟨Q,hq,q⟩ := recover (I:=fun i ↦ i ≤ N) (fun i ↦ i) y g _
    (div_rect a b d dr count) large
    (by intro i hi; simp only [Int.cast_natCast,abs_of_nonneg (Nat.cast_nonneg (α:=ℝ) i)]
        have : (i:ℝ) ≤ N := by exact_mod_cast hi
        linarith) near
    (by intro i hi
        rw [Int.cast_natCast,eq,add_sub_cancel]
        exact globalQ i hi)
  let W (i : ℕ) := (f i:ℝ)-P i
  let F (x z : ℝ) := (P x+z)*Q x (P x+z-R x)-(a-b*x)
  have deg : Rect (D+1) 11 F := by
    constructor
    · intro z
      have A := degree.add ((fixed z).up (Nat.zero_le _))
      exact ((A.mul (hq 1 n arg (A.sub dr))).up width).sub ((line a b).up (by omega))
    · intro x
      have A := ((fixed (P x)).up (by decide : 0 ≤ 1)).add arg
      have B := hq 0 1 (fixed x) (A.sub ((fixed (R x)).up (by decide)))
      exact ((A.mul B).up (by simp)).sub ((fixed _).up (by decide))
  have vanish i (hi : i ≤ N) : F i (W i)=0 := by
    have t := q i hi
    rw [Int.cast_natCast,eq] at t
    unfold F W
    rw [add_sub_cancel,← t,p.val _ hi,sub_self]
  have ne : ∃ z, F 0 z ≠ 0 :=
    ⟨-P 0,by simp [F,p.ne]⟩
  exact no_cluster p degree count tiny localQ
    (detect W F deg up dp tp step wide room gap small vanish ne)
end A366724.Mesh

/- Tangent -/
/-! Five polynomial iterations for the inverse of the row cubic on the interior strip. -/
namespace A366724.Mesh

noncomputable def curve (k x : ℝ) := (3*k+2)*x+3*k*x^2-2*x^3
noncomputable def tangent (k x y : ℝ) := 3*k+2+3*k*(x+y)-2*(x^2+x*y+y^2)

theorem slope_identity (k x y : ℝ) :
    curve k x-curve k y=tangent k x y*(x-y) := by unfold curve tangent; ring

theorem slope_floor {k x y t : ℝ} (tp : 1 ≤ t)
    (hx : t^5 ≤ x) (xk : x+t^5 ≤ k) (hy : t^5 ≤ y) (yk : y+t^5 ≤ k) :
    t^10 ≤ tangent k x y := by
  have p := mul_le_mul hx (show t^5 ≤ k-x by linarith) (by positivity) (by linarith [show 0 < t^5 by positivity])
  have q := mul_le_mul hy (show t^5 ≤ k-y by linarith) (by positivity) (by linarith [show 0 < t^5 by positivity])
  have tk : 0 ≤ k := by linarith [show 0 < t^5 by positivity]
  unfold tangent
  linarith only [p,q,sq_nonneg (x-y),tk,show 0 < t^10 by positivity]

theorem smallProduct {a b c d : ℝ} (u : |a| ≤ c) (v : |b| ≤ d) : |a*b| ≤ c*d := by
  rw [abs_mul]
  exact mul_le_mul u v (abs_nonneg _) ((abs_nonneg _).trans u)

theorem slope_distance {x y d k t E : ℝ} (tp : 1 ≤ t) (ep : 1 ≤ E)
    (kk : |k| ≤ E*t^5) (xk : |x| ≤ E*t^5) (dk : |d| ≤ E*t^5)
    (xd : |x-d| ≤ E*t^4) (xy : |y-x| ≤ 3*E*t^4) :
    |tangent k d d-tangent k x y| ≤ 128*E^2*t^9 := by
  have p := show E*t^4 ≤ E*t^5 from mul_le_mul_of_nonneg_left
    (pow_le_pow_right₀ tp (by decide)) (by linarith)
  have yk : |y| ≤ 4*E*t^5 := by
    have s := abs_add_le (y-x) x
    rw [sub_add_cancel] at s
    linarith only [s,xk,xy,p]
  have yd : |y-d| ≤ 4*E*t^4 := by
    have s := abs_add_le (y-x) (x-d)
    rw [sub_add_sub_cancel] at s
    linarith only [s,xy,xd]
  have a : |2*(x+y+d)-3*k| ≤ 15*E*t^5 := by
    rw [abs_le]
    obtain ⟨u,v⟩ := abs_le.mp xk
    obtain ⟨b,c⟩ := abs_le.mp kk
    obtain ⟨l,r⟩ := abs_le.mp dk
    obtain ⟨p,q⟩ := abs_le.mp yk
    constructor <;> linarith only [u,v,b,c,l,r,p,q]
  have b : |2*(y+2*d)-3*k| ≤ 15*E*t^5 := by
    rw [abs_le]
    obtain ⟨b,c⟩ := abs_le.mp kk
    obtain ⟨l,r⟩ := abs_le.mp dk
    obtain ⟨p,q⟩ := abs_le.mp yk
    constructor <;> linarith only [b,c,l,r,p,q]
  rw [show tangent k d d-tangent k x y =
    (x-d)*(2*(x+y+d)-3*k)+(y-d)*(2*(y+2*d)-3*k) by unfold tangent; ring]
  apply (abs_add_le _ _).trans
  linarith only [smallProduct xd a,smallProduct yd b,show 0 < E^2*t^9 by positivity]

noncomputable def step (k a b d : ℝ) (p : ℝ → ℝ) (i : ℝ) :=
  p i+(tangent k d d)⁻¹*(a-b*i-curve k (p i))

noncomputable def seq (k a b d : ℝ) : ℕ → ℝ → ℝ
  | 0 => fun _ ↦ d
  | n+1 => step k a b d (seq k a b d n)

def deg : ℕ → ℕ
  | 0 => 0
  | n+1 => max 1 (3*deg n)

theorem seq_fit (k a b d : ℝ) (n : ℕ) : Fits (deg n) (seq k a b d n) := by
  induction n with
  | zero => exact fixed _
  | succ n ih =>
    let m := deg (n+1)
    have z : 3*deg n ≤ m := le_max_right _ _
    have p := ih.up (show deg n ≤ m by omega)
    have q := (ih.pow 2).up (show 2*deg n ≤ m by omega)
    have r := (ih.pow 3).up z
    have l := (line a b).up (show 1 ≤ m from le_max_left _ _)
    exact p.add ((l.sub (((p.scale (3*k+2)).add (q.scale (3*k))).sub
      (r.scale 2))).scale (tangent k d d)⁻¹)

theorem step_error {k a b d i y x t E J : ℝ} (tp : 1 ≤ t) (ep : 1 ≤ E)
    (kk : |k| ≤ E*t^5) (xk : |x| ≤ E*t^5) (dk : |d| ≤ E*t^5)
    (xd : |x-d| ≤ E*t^4) (xy : |y-x| ≤ 3*E*t^4)
    (floor : t^10 ≤ tangent k d d) (pos : 0 ≤ J)
    (err : |a-b*i-curve k x| ≤ J*t^10) :
    |y+(tangent k d d)⁻¹*(a-b*i-curve k y)-x| ≤ 128*E^2/t*|y-x|+J := by
  have dt := (by positivity : 0 < t^10).trans_le floor
  apply le_of_mul_le_mul_left _ dt
  rw [← abs_of_pos dt,← abs_mul,abs_of_pos dt]
  have eq : tangent k d d*(y+(tangent k d d)⁻¹*(a-b*i-curve k y)-x) =
      (tangent k d d-tangent k x y)*(y-x)+(a-b*i-curve k x) := by
    rw [mul_sub,mul_add,← mul_assoc, mul_inv_cancel₀ dt.ne']
    linear_combination slope_identity k x y
  rw [eq]
  apply (abs_add_le _ _).trans
  apply (add_le_add (smallProduct (slope_distance tp ep kk xk dk xd xy)
    (le_refl |y-x|)) err).trans
  apply le_trans _ (mul_le_mul_of_nonneg_right floor (by positivity))
  exact le_of_eq (by field_simp)

end A366724.Mesh

/- Inverse -/
namespace A366724.Mesh

variable {k a b d x t E J i : ℝ}

theorem distance_bound {B : ℝ} (tp : 1 ≤ t) (_bp : 0 ≤ B) (jp : 0 ≤ J)
    (sx : t^5 ≤ x) (xk : x+t^5 ≤ k) (sd : t^5 ≤ d) (dk : d+t^5 ≤ k)
    (p : |a-b*i-curve k x| ≤ J*t^10) (q : |a-curve k d| ≤ J*t^10)
    (move : |b*i| ≤ B*t^14) (huge : 2*J+B ≤ E) : |x-d| ≤ E*t^4 := by
  have l := slope_floor tp sx xk sd dk
  have z := le_trans (by positivity : 0 ≤ t^10) l
  have bound := (abs_sub _ _).trans (add_le_add q p)
  have r := abs_sub (a-curve k d-(a-b*i-curve k x)) (b*i)
  rw [show a-curve k d-(a-b*i-curve k x)-b*i=curve k x-curve k d by ring,
    slope_identity,abs_mul,abs_of_nonneg z] at r
  apply le_of_mul_le_mul_left _ (show 0 < t^10 by positivity)
  have e := mul_le_mul_of_nonneg_left (pow_le_pow_right₀ tp (show 10 ≤ 14 by decide)) jp
  linarith only [e,bound,r,move,mul_le_mul_of_nonneg_right huge
    (by positivity : 0 ≤ t^14),mul_le_mul_of_nonneg_right l (abs_nonneg (x-d))]

set_option maxHeartbeats 650000 in
theorem inverse_estimate (tp : 1 ≤ t) (ep : 1 ≤ E) (jp : 0 ≤ J) (je : J ≤ E)
    (kk : |k| ≤ E*t^5) (xk : |x| ≤ E*t^5) (dk : |d| ≤ E*t^5)
    (xd : |x-d| ≤ E*t^4) (floor : t^10 ≤ tangent k d d)
    (err : |a-b*i-curve k x| ≤ J*t^10) (t1 : 256*E^2 ≤ t)
    (t2 : E*(128*E^2)^5 ≤ t) :
    |x-seq k a b d 5 i| ≤ 1+2*J := by
  let u := 128*E^2/t
  have tu := zero_lt_one.trans_le tp
  have up : 0 ≤ u := by unfold u; positivity
  have uh : u ≤ 1/2 := (div_le_iff₀ tu).mpr (by linarith)
  have tail (j : ℕ) : |seq k a b d j i-x| ≤ E*t^4*u^j+2*J := by
    induction j with
    | zero =>
      change |d-x| ≤ _
      rw [abs_sub_comm,pow_zero]; linarith
    | succ j ih =>
      let y := seq k a b d j i
      have ue := mul_le_mul_of_nonneg_left (pow_le_one₀ up (by linarith : u ≤ 1) (n:=j))
        (by positivity : 0 ≤ E*t^4)
      have scale := mul_le_mul_of_nonneg_left (one_le_pow₀ tp (n:=4)) (by linarith : 0 ≤ E)
      have cap : |y-x| ≤ 3*E*t^4 := by
        unfold y
        linarith only [ue,scale,ih,je]
      apply (step_error tp ep kk xk dk xd cap floor jp err).trans
      change u * |seq k a b d j i-x| + J ≤ _
      rw [pow_succ u j]
      linarith only [mul_le_mul_of_nonneg_left ih up,mul_le_mul_of_nonneg_right uh jp]
  rw [abs_sub_comm]
  apply (tail 5).trans
  have z : E*t^4*u^5 ≤ 1 := by
    unfold u
    rw [div_pow,← mul_div_assoc,div_le_iff₀ (by positivity)]
    linarith only [mul_le_mul_of_nonneg_right t2 (by positivity : 0 ≤ t^4)]
  linarith only [z]

/-- The straight line is the product of the integer row and its quotient. -/
structure Patch (N : ℕ) (t H B k a b : ℝ) (f g : ℕ → ℤ) : Prop where
  hp : 1 ≤ H
  bp : 0 ≤ B
  kp : k ≤ H*t^5
  flank : ∀ i ≤ N, t^5 ≤ (f i:ℝ) ∧ (f i:ℝ)+t^5 ≤ k
  near : ∀ i ≤ N, |a-b*i-curve k (f i)| ≤ 6*H^2*t^10
  change : |b| ≤ B*t^14
  qcap : ∀ i ≤ N, |(g i:ℝ)| ≤ 8*H^2*t^10
  model : Straight N a b (f 0) f g

variable {N : ℕ} {H B : ℝ} {f g : ℕ → ℤ}

set_option maxHeartbeats 650000 in
theorem Patch.approx (p : Patch N t H B k a b f g) (tp : 1 ≤ t)
    (large : H+12*H^2+B*N ≤ E)
    (fast : 256*E^2 ≤ t) (tall : E*(128*E^2)^5 ≤ t) :
    ∃ P, Fits 81 P ∧ ∀ i ≤ N, |(f i:ℝ)-P i| ≤ 1+12*H^2 ∧
      |(g i:ℝ)-divApprox a b (f 0) i (f i)| * t ≤ 8*H^2*E^11 := by
  have hp := p.hp
  have bp := p.bp
  have n0 := Nat.zero_le N
  have hu : 0 ≤ B*N := by positivity
  have he : H ≤ E := by linarith [sq_nonneg H]
  have ep := hp.trans he
  have je : 6*H^2 ≤ E := by linarith [sq_nonneg H]
  have cap := p.kp.trans (mul_le_mul_of_nonneg_right he (by positivity))
  have size i (hi : i ≤ N) : |(f i:ℝ)| ≤ E*t^5 := by
    have ⟨q,u⟩ := p.flank i hi
    rw [abs_of_nonneg (le_trans (by positivity) q)]
    linarith only [u,cap,show 0 < t^5 by positivity]
  obtain ⟨d0,d1⟩ := p.flank 0 n0
  have k0 : 0 ≤ k := by linarith [show 0 < t^5 by positivity]
  have ed := p.near 0 n0
  rw [Nat.cast_zero,mul_zero,sub_zero] at ed
  refine ⟨seq k a b (f 0) 5,seq_fit k a b (f 0) 5,?_⟩
  intro j hj
  obtain ⟨l,r⟩ := p.flank j hj
  have span : |b*j| ≤ B*N*t^14 := by
    rw [abs_mul,abs_of_nonneg (Nat.cast_nonneg (α:=ℝ) j)]
    have nb : (j:ℝ) ≤ N := by exact_mod_cast hj
    linarith only [mul_le_mul p.change nb (Nat.cast_nonneg _) (by positivity)]
  have diff := distance_bound tp hu (by positivity) l r d0 d1 (p.near j hj) ed span
    (show 2*(6*H^2)+B*N ≤ E by linarith)
  have u := inverse_estimate tp ep (by positivity) je
    (by rwa [abs_of_nonneg k0] : |k| ≤ E*t^5) (size j hj) (size 0 n0) diff
    (slope_floor tp d0 d1 d0 d1) (p.near j hj) fast tall
  exact ⟨by linarith only [u],div_close tp d0 (by positivity) (by linarith) diff
    (p.qcap j hj) (p.model.val j hj)⟩

end A366724.Mesh

/- ExplicitMesh -/
/-! All bounds below use only natural addition, multiplication and exponentiation
at fixed exponents once n,m,D,L have been chosen. -/
namespace A366724.Mesh

def fee (m n V : ℕ) := 2*(2*((n+1)*(m+1))*V^(m+n)+1)^((n+1)*(m+1))

def blockCost (D L U R : ℕ) :=
  2*L*(1+2*(D+2))^D*(1+4*U*R)^11

def across (D L U R : ℕ) := blockCost D L U R + L + 1

def size (n N U : ℕ) := 1+U+(n+1)*(N+1)^n+N

def spread (H B N : ℕ) := H+12*H^2+B*N

def trial (H E u v : ℕ) :=
  256*E^2 + E*(128*E^2)^5 + 8*H^2*E^11*(u+v) + 1

def windowLength (n D L H : ℕ) :=
  (D+1)*across D L (1+12*H^2) (fee n 0 (L+1)) + L

def threshold (n m L H B N : ℕ) :=
  trial H (spread H B N) (fee m 0 (L+1)) (fee m 10 (size n N (1+12*H^2)))

theorem fee_cast (m n V : ℕ) : (fee m n V:ℝ) = price m n V := by
  unfold fee price cost
  push_cast
  rfl

theorem size_cast (n N U : ℕ) : (size n N U:ℝ) = boxSize n N U := by
  unfold size boxSize
  push_cast
  rfl

theorem block_gap (D L U R : ℕ) (_p : 0 < (R:ℝ)) :
    need D 11 L U (R:ℝ)⁻¹ < (across D L U R:ℝ) := by
  have e : need D 11 L U (R:ℝ)⁻¹ = (blockCost D L U R:ℝ) := by
    unfold need blockCost
    push_cast
    rw [div_inv_eq_mul]
    ring
  rw [e]
  exact_mod_cast (show blockCost D L U R < across D L U R by unfold across; omega)

theorem pay {V W v w t C : ℝ} (vp : 0 ≤ V) (wp : 0 ≤ W) (cp : 0 ≤ C)
    (xy : C*(V+W) < t) (hd : |v-w| * t ≤ C) :
    |v-w| * V < 1 ∧ |v-w| * W < 1 := by
  have pt := (show 0 ≤ C*(V+W) by positivity).trans_lt xy
  constructor
  · apply lt_of_mul_lt_mul_right _ pt.le
    linarith only [xy,mul_nonneg cp wp,mul_le_mul_of_nonneg_right hd vp]
  · apply lt_of_mul_lt_mul_right _ pt.le
    linarith only [xy,mul_nonneg cp vp,mul_le_mul_of_nonneg_right hd wp]

variable {N n m L D H B : ℕ} {t k a b : ℝ} {f g : ℕ → ℤ}

set_option maxHeartbeats 1400000 in
theorem no_patch (p : Patch N t H B k a b f g)
    (tp : 1 ≤ t) (dn : 81 ≤ n) (count : 1+10*n ≤ m)
    (width : n+(m*1+10*n) ≤ D+1) (wide : (n+m)*11 ≤ L)
    (len : windowLength n D L H ≤ N) (large : (threshold n m L H B N:ℝ) ≤ t) :
    False := by
  let U := 1+12*H^2
  let E := spread H B N
  let V := fee m 0 (L+1)
  let W := fee m 10 (size n N U)
  let R := fee n 0 (L+1)
  let T := across D L U R
  have rp : 0 < (R:ℝ) := by unfold R fee; positivity
  have vv : 0 < (V:ℝ) := by unfold V fee; positivity
  have ww : 0 < (W:ℝ) := by unfold W fee; positivity
  have eq : (U:ℝ) = 1+12*(H:ℝ)^2 := by unfold U; push_cast; rfl
  have he : (H:ℝ)+12*(H:ℝ)^2+(B:ℝ)*N ≤ E := by unfold E spread; push_cast; exact le_rfl
  change (trial H E V W:ℝ) ≤ t at large
  unfold trial at large
  push_cast at large
  have l : 256*(E:ℝ)^2 ≤ t ∧ (E:ℝ)*(128*(E:ℝ)^2)^5 ≤ t ∧
      8*(H:ℝ)^2*(E:ℝ)^11*(V+W) < t := by
    have r : 0 ≤ 8*(H:ℝ)^2*(E:ℝ)^11*(V+W) := by positivity
    have s : 0 ≤ (E:ℝ)*(128*(E:ℝ)^2)^5 := by positivity
    refine ⟨?_,?_,?_⟩ <;> linarith only [large,r,s,sq_nonneg (E:ℝ)]
  obtain ⟨P,hP,close⟩ := p.approx tp he l.1 l.2.1
  have full (i) (hi : i ≤ N) := pay vv.le ww.le (by positivity) l.2.2 (close i hi).2
  have e0 : (V:ℝ) = price m 0 ((L:ℝ)+1) := by unfold V; rw [fee_cast]; push_cast; rfl
  have e1 : (W:ℝ) = price m 10 (boxSize n N U) := by unfold W; rw [fee_cast,size_cast]
  apply no_product (T:=T) (δ:=(R:ℝ)⁻¹) (U:=(U:ℝ)) p.model (hP.up dn)
    count width (by positivity) (by positivity) (by unfold T across; omega)
    (by unfold T across; omega) wide len (block_gap D L U R rp)
  · intro i hi
    rw [eq]
    exact (close i hi).1
  · have same : (R:ℝ) = price n 0 ((L:ℝ)+1) := by unfold R; rw [fee_cast]; push_cast; rfl
    rw [← same,inv_mul_cancel₀ rp.ne']
  · intro i hi; rw [← e0]; exact (full i hi).1
  · intro i hi; rw [← e1]; exact (full i hi).2

end A366724.Mesh

/- RealGrid -/
namespace A366724.Mesh
open Edge

theorem value_pos {v k t y : ℕ} {side : Bool} {d q : ℤ} (tp : 2 ≤ t)
    (cell : Cell v k t y side d q) : 0 < coord v k y := by
  have hi : (32:ℤ) ≤ (t:ℤ)^5 := by
    exact_mod_cast (show 32 ≤ t^5 from Nat.pow_le_pow_left tp 5)
  have lo := cell.lower
  have up := cell.upper
  have e := (abs_le.mp cell.row).2
  unfold quad at e
  rw [cell.eq]
  apply mul_pos (by omega)
  have a : 33*(k:ℤ) ≤ (d+1)*(3*(k:ℤ)+2-2*d) := by
    exact mul_le_mul (by omega) (by omega) (by omega) (by omega)
  linarith only [a,e,lo,hi,up]

def drift := 6*stride*speed

set_option maxHeartbeats 1500000 in
theorem realize {N t v k m y : ℕ} {side : Bool}
    (tp : 2 ≤ t) (kl : k ≤ 16*v) (big : 4096*t^5 ≤ v) (vk : v ≤ k)
    (high : v ≤ 131072*t^5) (slow : m ≤ speed*t^14) (gap : v^2 < 4096*m)
    (hits : ∀ i ≤ N, Zone k t (y+i*(stride*m)) side ∧ Local.pos v (y+i*(stride*m))) :
    ∃ a b f g, Patch N t ceiling drift k a b f g := by
  have kb := big.trans vk
  have all (i : ℕ) :
      ∃ f g, Cell v k t (y+min i N*(stride*m)) side f g := by
    obtain ⟨z,p⟩ := hits _ (min_le_right i N)
    exact make_cell (by omega) kb z p
  choose f g hc using all
  let Y (i : ℕ) := y+i*(stride*m)
  have cells (i : ℕ) (hi : i ≤ N) : Cell v k t (Y i) side (f i) (g i) := by
    have h := hc i
    rw [min_eq_left hi] at h
    exact h
  have cap : k ≤ ceiling*t^5 := by unfold ceiling; omega
  have poly : (k:ℤ)^2 ≤ (ceiling:ℤ)^2*(t:ℤ)^10 := by
    have d := Nat.pow_le_pow_left cap 2
    rw [mul_pow,← pow_mul] at d
    exact_mod_cast d
  let a := coord v k (Y 0)
  let b : ℤ := 6*(stride:ℤ)*m
  have id (i : ℕ) : coord v k (Y i) = a-b*i := by
    unfold a b coord Y
    push_cast
    ring
  have val (i : ℕ) (hi : i ≤ N) : (f i:ℝ)*g i=(a:ℝ)-b*i := by
    have e := ((cells i hi).eq).symm.trans (id i)
    exact_mod_cast e
  have speedup : 192*(k:ℤ)^2 < b := by
    have h : 192*k^2 < 6*stride*m := by
      have u := Nat.pow_le_pow_left kl 2
      unfold stride
      linarith only [gap,u]
    unfold b
    exact_mod_cast h
  have far (i) (hi : i ≤ N) (j) (hj : j ≤ N) (lt : i < j) :
      f i ≠ f j ∧ g i ≠ g j := by
    have kk : 1 ≤ k := by have := one_le_pow₀ (by omega : 1 ≤ t) (n:=5); omega
    apply Edge.distinct kk (cells i hi) (cells j hj)
    rw [id,id]
    have bb := mul_le_mul_of_nonneg_left (show (i:ℤ)+1 ≤ j by omega)
      (show 0 ≤ b by unfold b; positivity)
    linarith only [speedup,bb]
  have hp : 1 ≤ ceiling := by decide
  refine ⟨a,b,f,g,by exact_mod_cast hp,by positivity,by exact_mod_cast cap,?_,?_,?_,?_,?_⟩
  · intro i hi
    exact ⟨by exact_mod_cast (cells i hi).lower,by exact_mod_cast (cells i hi).upper⟩
  · intro i hi
    have noise : |Grid.cubic k (f i)-f i*g i| ≤ 6*(ceiling:ℤ)^2*(t:ℤ)^10 :=
      (cells i hi).noise.trans (by linarith only [poly])
    rw [← val _ hi,abs_sub_comm,show curve k (f i) = (Grid.cubic k (f i):ℝ) by
      unfold curve Grid.cubic; push_cast; ring]
    exact_mod_cast noise
  · have pos : 0 ≤ (b:ℝ) := by unfold b; positivity
    rw [abs_of_nonneg pos]
    have w : 6*stride*m ≤ drift*t^14 := by
      unfold drift
      rw [mul_assoc (6*stride) speed]
      exact Nat.mul_le_mul_left _ slow
    unfold b
    exact_mod_cast w
  · intro i hi
    have u : |g i| ≤ 8*(ceiling:ℤ)^2*(t:ℤ)^10 :=
      (cells i hi).qsize.trans (by linarith only [poly])
    exact_mod_cast u
  · have gt : 0 < a := value_pos tp (cells 0 (Nat.zero_le N))
    exact ⟨by exact_mod_cast gt.ne',val,fun i hi j hj lt ↦ (far i hi j hj lt).1,
      fun i hi j hj lt ↦ (far i hi j hj lt).2⟩
end A366724.Mesh

/- Uniform -/
/-! Convert the grid obstruction into a common cutoff on positional paths and
real first deviations, with no use of the previous coloring theorem. -/
namespace A366724.Magnitude
open A366724.Edge A366724.Local A366724.Orbit A366724.Quant

structure Supports (W U : ℕ) : Prop where
  low : 32 ≤ U
  rate : (W*stride+1)*speed ≤ U
  exclude : ∀ {t v m k y : ℕ} {side : Bool}, U ≤ t → v ≤ k → k ≤ 16*v →
    4096*t^5 ≤ v → v ≤ 131072*t^5 → m ≤ speed*t^14 → v^2 < 4096*m →
    (∀ i ≤ W, Zone k t (y+i*(stride*m)) side ∧ Local.pos v (y+i*(stride*m))) → False

def budget (n m L W : ℕ) :=
  Mesh.threshold n m L ceiling Mesh.drift W + (W*stride+1)*speed + 32

theorem support {W n m D L : ℕ}
    (dn : 81 ≤ n) (count : 1+10*n ≤ m) (width : n+(m*1+10*n) ≤ D+1)
    (wide : (n+m)*11 ≤ L) (len : Mesh.windowLength n D L ceiling ≤ W) :
    Supports W (budget n m L W) := by
  refine ⟨by unfold budget; omega,by unfold budget; omega,?_⟩
  intro t v h k y side win vk kl big high slow gap hits
  have tp : 2 ≤ t := by unfold budget at win; omega
  obtain ⟨a,b,f,g,p⟩ := Mesh.realize tp kl big vk high slow gap hits
  have low : Mesh.threshold n m L ceiling Mesh.drift W ≤ t := by unfold budget at win; omega
  exact Mesh.no_patch p (by exact_mod_cast (show 1 ≤ t by omega)) dn count width wide len
    (by exact_mod_cast low)

def samples := Mesh.windowLength 81 1701 9812 ceiling
def steps := budget 81 811 9812 samples

theorem supplied : Supports samples steps :=
  support (n:=81) (m:=811) (D:=1701) (L:=9812) (W:=samples) (by decide) (by decide) (by decide) (by decide) le_rfl

theorem quantified_crossing {W U : ℕ} (suf : Supports W U)
    {s : ℕ → ℕ} {R : ℕ → ℕ → ℕ} {k H v x m z : ℕ}
    (c : Crossing s k v x m z) (phase : Phase s R k (Local.start k) z H)
    (unit : Straight s (Local.start k) z k v) (early : k ≤ 16*v) (small : 16*H^2 < k) :
    v < valueBound U := by
  by_contra! beyond
  unfold valueBound at beyond
  have := suf.low
  have := suf.rate
  obtain ⟨t,lo,big,high⟩ := scale (show 1 ≤ U by omega)
    (by omega : 4096*U^5 ≤ v)
  have win := lo
  have avail := c.available phase unit early small (by omega : 32 ≤ t) (by omega) big high
  obtain ⟨r,rp,gap,size⟩ := speed_multiple (by omega : 1 ≤ t) high c.step (c.upper_bounds early).2
  obtain ⟨a,side,y,va,ak,hits⟩ := avail.grid (W:=W) c.step rp big size (by omega)
  exact suf.exclude win va ak big high size gap hits

theorem quantified_path {W U : ℕ} (suf : Supports W U)
    {v x m : ℕ} {u : ℕ → ℕ} (hv : 2 ≤ v) (hm : 1 ≤ m) (p : Cross.path v x m u)
    (early : u (v+1) ≤ 16*v) : v < valueBound U := by
  by_contra! beyond
  unfold valueBound at beyond
  have := suf.low
  have := suf.rate
  obtain ⟨t,lo,big,high⟩ := scale (show 1 ≤ U by omega)
    (by omega : 4096*U^5 ≤ v)
  have win := lo
  have a := as_pos (p 0 (by omega))
  simp only [zero_mul,Nat.add_zero] at a
  have b := as_pos (p (v+1) le_rfl)
  have gap := path_step hv hm p
  have mix := Cross.mixed hv hm p
  have top : start (u 0+1) ≤ start (u (v+1)) := start_mono mix
  obtain ⟨k,side,vk,kl,l,r⟩ := edge_segment (by omega : 1 ≤ t) big gap a.2.1 mix
    early a.2.2.2 (top.trans b.2.2.1)
  have size := scale_speed high (bound_speed hv hm p early)
  have fit : (W*stride+1)*m ≤ margin k t := by
    have step := Nat.mul_le_mul_left (W*stride+1) size
    have aux := Nat.mul_le_mul_right (t^14) (show (W*stride+1)*speed ≤ t by omega)
    have z := Nat.mul_le_mul_right (t^10) (show t^5 ≤ k by omega)
    unfold margin
    linarith only [step,aux,z]
  have path : line v x m := fun i hi ↦ (as_pos (p i hi)).1
  obtain ⟨y,hits⟩ := subgrid hm path l r fit
  exact suf.exclude win vk (kl.trans early) big high size gap hits

theorem bound_common {W U : ℕ} (suf : Supports W U) : CommonCut (horizonFor U) := by
  have lower : 16*valueBound U ≤ horizonFor U := le_max_left _ _
  have spare : 2^(100000/76) ≤ horizonFor U := le_max_right _ _
  have q : 2^96 ≤ valueBound U := Nat.le_add_right _ _
  constructor
  · refine ⟨by omega,?_⟩
    intro s R k H v x m z c phase unit early small
    have := quantified_crossing suf c phase unit early small
    omega
  intro v x m u hv hm path low
  have late : u (v+1) < horizonFor U := by
    rcases lt_or_ge (16*v) (u (v+1)) with far|near
    · have small : u (v+1) < 2^(v/76) := low.resolve_left far.not_ge
      rcases lt_or_ge v 100000 with few|many
      · exact small.trans_le ((Nat.pow_le_pow_right (by decide : 0 < 2)
          (show v/76 ≤ 100000/76 by omega)).trans spare)
      exact (small.not_ge (Cross.exponential_end many hm path far.le)).elim
    have := quantified_path suf hv hm path near
    omega
  exact (as_pos (path (v+1) le_rfl)).2.2.2.trans_le (start_mono late)


def limit := horizonFor steps

theorem common : CommonCut limit := bound_common supplied

end A366724.Magnitude

/- BitCost -/
/-! A simple decimal upper bound, proved without evaluating the cutoff. -/
namespace A366724.Magnitude
open Edge Mesh Quant Orbit Local

def Bits (x e : ℕ) : Prop := x ≤ 2^e
namespace Bits
variable {x y a b n m j : ℕ}

theorem up (h : Bits x a) (p : a ≤ b) : Bits x b :=
  le_trans h (Nat.pow_le_pow_right (by decide) p)

theorem pow (h : Bits x a) (n : ℕ) : Bits (x^n) (a*n) := by
  unfold Bits
  rw [pow_mul]
  exact Nat.pow_le_pow_left h _

theorem mul (h : Bits x a) (g : Bits y b) : Bits (x*y) (a+b) := by
  unfold Bits
  rw [pow_add]
  exact Nat.mul_le_mul h g

theorem add (h : Bits x a) (g : Bits y b) : Bits (x+y) (max a b+1) := by
  unfold Bits
  rw [pow_succ,Nat.mul_two]
  exact Nat.add_le_add (h.up (le_max_left _ _)) (g.up (le_max_right _ _))

theorem one : Bits 1 0 := le_rfl
theorem two : Bits 2 1 := le_rfl
theorem top (a : ℕ) : Bits (2^a) a := le_rfl
theorem H : Bits ceiling 21 := by unfold Bits; decide +kernel
theorem strideB : Bits stride 25 := by unfold Bits; decide +kernel
theorem speedB : Bits speed 81 := by unfold Bits; decide +kernel

theorem rate (h : Bits x a) (r : Bits ((n+1)*(m+1)) b) :
    Bits (fee m n x) (1+(max (1+b+a*(m+n)) 0+1)*((n+1)*(m+1))) := by
  exact two.mul ((((two.mul r).mul (h.pow (m+n))).add one).pow ((n+1)*(m+1)))

theorem noise : Bits (1+12*ceiling^2) 47 :=
  one.add ((show Bits 12 4 by unfold Bits; decide).mul (H.pow 2))

theorem width : Bits samples 1054000 := by
  have r : Bits (fee 81 0 (9812+1)) 93727 :=
    (rate (m:=81) (n:=0) (by unfold Bits; decide : Bits (9812+1) 14) (by unfold Bits; decide : Bits ((0+1)*(81+1)) 7)).up (b:=93727) (by decide +kernel)
  have l : Bits 9812 14 := by unfold Bits; decide
  have a : Bits (1+2*(1701+2)) 12 := by unfold Bits; decide
  have b := one.add (((show Bits 4 2 by unfold Bits; decide).mul noise).mul r)
  have t := ((((two.mul l).mul (a.pow 1701)).mul (b.pow 11)).add l).add one
  unfold samples windowLength across blockCost
  exact (((show Bits (1701+1) 11 by unfold Bits; decide).mul t).add l).up (by decide +kernel)

theorem box {samples : ℕ} (width : Bits samples 1054000) : Bits (Mesh.size 81 samples (1+12*ceiling^2)) 85400000 := by
  have a := (show Bits (81+1) 7 by unfold Bits; decide).mul ((width.add one).pow 81)
  exact (((one.add noise).add a).add width).up (by decide +kernel)

theorem bound {samples : ℕ} (width : Bits samples 1054000) : Bits (spread ceiling drift samples) 1054200 := by
  have d : Bits drift (3+25+81) := ((show Bits 6 3 by unfold Bits; decide).mul strideB).mul speedB
  exact ((H.add ((show Bits 12 4 by unfold Bits; decide).mul (H.pow 2))).add (d.mul width)).up (by decide)

theorem budget_cap {samples : ℕ} (width : Bits samples 1054000) :
    Bits (budget 81 811 9812 samples) 630000000000000 := by
  have bound := bound width
  have box := box width
  have u := rate (by unfold Bits; decide : Bits (9812+1) 14)
    (by unfold Bits; decide : Bits ((0+1)*(811+1)) 10)
  have v := rate (m:=811) (n:=10) box (by unfold Bits; decide : Bits ((10+1)*(811+1)) 14)
  have a := (show Bits 256 8 by unfold Bits; decide).mul (bound.pow 2)
  have b := bound.mul (((show Bits 128 7 by unfold Bits; decide).mul (bound.pow 2)).pow 5)
  have c := (((show Bits 8 3 by unfold Bits; decide).mul (H.pow 2)).mul (bound.pow 11)).mul (u.add v)
  have t := ((a.add b).add c).add one
  have s := ((width.mul strideB).add one).mul speedB
  have ok := ((t.add s).add (show Bits 32 5 by unfold Bits; decide)).up (b:=630000000000000) (by decide +kernel)
  unfold budget threshold trial
  exact ok

end Bits

theorem horizon_bits {s : ℕ} (b : Bits s 630000000000000) :
    Bits (horizonFor s) 3200000000000000 := by
  have a := (Bits.top 96).add ((show Bits 4096 12 by unfold Bits; decide).mul (b.pow 5))
  have h := (show Bits 16 4 by unfold Bits; decide).mul a
  have hl := h.up (b:=3200000000000000) (by decide +kernel)
  have hr := (Bits.top (100000/76)).up (b:=3200000000000000) (by decide +kernel)
  unfold horizonFor valueBound Bits
  exact max_le hl hr

theorem exponent : Bits (horizonFor (budget 81 811 9812 samples)) 3200000000000000 :=
  horizon_bits (Bits.budget_cap Bits.width)

theorem decimal_cost {x a b : ℕ} (j : ℕ) (h : Bits x a) (lo : a=16*j) (hi : b=5*j) :
    x ≤ 10^b := by
  have w := Nat.pow_le_pow_left (by decide +kernel : 2^16 ≤ 10^5) j
  rw [← pow_mul,← pow_mul,← lo,← hi] at w
  exact le_trans h w

theorem decimal : horizonFor (budget 81 811 9812 samples) ≤ 10^1000000000000000 :=
  decimal_cost 200000000000000 exponent (by decide) (by decide)

theorem lift_cut {n m : ℕ} (c : CommonCut n) (h : n ≤ m) : CommonCut m := by
  obtain ⟨⟨l,u⟩,t⟩ := c
  refine ⟨⟨l.trans h,?_⟩,?_⟩
  · intro s R k H v x p z cr ph e near sm
    exact (u cr ph e near sm).trans_le h
  · intro v x p y hv hp path test
    exact (t v x p y hv hp path test).trans_le (start_mono h)

theorem decimal_cut : CommonCut (10^1000000000000000) := lift_cut common decimal

theorem late_end {v x m : ℕ} {u : ℕ → ℕ} (hv : 2 ≤ v) (hm : 1 ≤ m)
    (p : Cross.path v x m u) (after : 10^1000000000000000 ≤ u (v+1)) :
    16*v < u (v+1) ∧ 2^(v/76) ≤ u (v+1) := by
  have low := (start_mono after).trans (as_pos (p _ le_rfl)).2.2.1
  have h := decimal_cut.2 v x m u hv hm p
  exact ⟨lt_of_not_ge (fun a ↦ low.not_gt (h (Or.inl a))),
    le_of_not_gt (fun a ↦ low.not_gt (h (Or.inr a)))⟩

end A366724.Magnitude

/- ThirdCut -/
namespace A366724.Magnitude
open Orbit Local OMA.R_oeis_a366724_R2

def NearWindow (N : ℕ) : Prop :=
  ∀ (v x m : ℕ) (u : ℕ → ℕ), 2 ≤ v → 1 ≤ m → v^2 < 4096*m →
    Cross.path v x m u → u (v+1) ≤ 16*v → u (v+1) < N →
    x+(v+1)*m < start N → (u (v+1)-v)^5 ≤ 2^96*v^4 → m^5 ≤ 2^166*v^14 → False

def DistantPath : Prop :=
  ∀ (v x m : ℕ) (u : ℕ → ℕ), 2 ≤ v → 1 ≤ m → v^2 < 4096*m →
    Cross.path v x m u → 16*v < u (v+1) →
    (1500 ≤ v → v^3 < 81*u (v+1)) →
    (100000 ≤ v → 2^(v/76) ≤ u (v+1)) →
    (∀ i j, i < j → j ≤ v+1 → u i < u j) → False

theorem split {N : ℕ} (c : CommonCut N) : H3 ↔ NearWindow N ∧ DistantPath := by
  constructor
  · intro h
    have bad {v x m : ℕ} {u : ℕ → ℕ} (hv : 2 ≤ v) (hm : 1 ≤ m)
        (p : Cross.path v x m u) : False :=
      Cross.use_constraints h (x:=x) hv hm (fun i hi ↦ ⟨u i,p i hi⟩)
    exact ⟨fun _ _ _ _ hv hm _ p ↦ (bad hv hm p).elim,
      fun _ _ _ _ hv hm _ p ↦ (bad hv hm p).elim⟩
  rintro ⟨near,far⟩
  change Cross.Remaining
  intro v x m u hv hm p
  have gap := path_step hv hm p
  rcases le_or_gt (u (v+1)) (16*v) with early|late
  · have terminal := c.2 _ _ _ _ hv hm p (Or.inl early)
    have lo : u (v+1) < N := by
      by_contra! out
      exact terminal.not_ge ((start_mono out).trans (as_pos (p _ le_rfl)).2.2.1)
    exact (near _ _ _ _ hv hm gap p early lo terminal (Cross.early_cut hv hm p early)
      (Edge.bound_speed hv hm p early)).elim
  exact (far _ _ _ _ hv hm gap p late (fun h ↦ Cross.cubic_end h hm p late.le)
    (fun h ↦ Cross.exponential_end h hm p late.le)
    (fun _ _ ij j ↦ Cross.all_distinct hv hm p (by omega) ij j)).elim

theorem third_equivalence :
    H3 ↔ NearWindow (10^1000000000000000) ∧ DistantPath := split decimal_cut

theorem late_disproof {t : ℕ} (ok : safe t) (bad : ¬safe (t+1))
    (late : start (10^1000000000000000) ≤ t) :
    ¬(type_of% @OMA.S_oeis_a366724.main) := by
  obtain ⟨k,_,_,e⟩ := late_failure decimal_cut.1 ok bad late
  exact early_failure e

theorem via_paths (h1 : H1) (h2 : H2)
    (near : NearWindow (10^1000000000000000)) (far : DistantPath) :
    type_of% @OMA.S_oeis_a366724.main :=
  OMA.R_oeis_a366724_R2.main h1 h2 (third_equivalence.mpr ⟨near,far⟩)

end A366724.Magnitude

/- Compress -/
namespace A366724.Mesh
open Finset

variable {P : ℝ → ℝ} {m N : ℕ} {t C M : ℝ}

/-- On an interval of length 81t the scaled first divided difference
is again bounded. The 81 nonzero nodes determine a degree-80 polynomial. -/
theorem short_step (h : Fits 81 P) (tp : 0 < t) (cp : 2*163^80 ≤ C)
    (mp : 0 ≤ M) (bounded : ∀ x, 0 ≤ x → x ≤ 81*t → |P x| ≤ M) :
    ∃ q, Fits 81 q ∧ (∀ x, 0 ≤ x → x ≤ 81*t → |q x| ≤ M*C) ∧
      ∀ x, (P x-P 0)*t = x*q x := by
  obtain ⟨r,hr,e⟩ := h.divstep 0
  let q (x : ℝ) := t*r x
  have eq (x : ℝ) : (P x-P 0)*t=x*q x := by rw [e]; unfold q; ring
  have a : Fits 80 q := hr.scale t
  let s := Icc (1:ℕ) 81
  let w (i : ℕ) := (i:ℝ)*t
  have ap : Apart w s t := by
    intro i _ j _ ne
    unfold w
    rw [← sub_mul,abs_mul,abs_of_pos tp]
    have one : 1 ≤ |(i:ℝ)-j| := by
      rw [le_abs]
      rcases lt_or_gt_of_ne ne with l|g
      · right; have : (i:ℝ)+1 ≤ j := by exact_mod_cast (show i+1 ≤ j by omega)
        linarith
      · left; have : (j:ℝ)+1 ≤ i := by exact_mod_cast (show j+1 ≤ i by omega)
        linarith
    exact le_mul_of_one_le_left tp.le one
  have step (i) (hi : i ∈ s) : t ≤ w i ∧ w i ≤ 81*t := by
    have ⟨l,u⟩ := mem_Icc.mp hi
    exact ⟨le_mul_of_one_le_left tp.le (by exact_mod_cast l),
      mul_le_mul_of_nonneg_right (by exact_mod_cast u) tp.le⟩
  have b (i) (hi : i ∈ s) : |q (w i)| ≤ 2*M := by
    obtain ⟨l,u⟩ := step i hi
    have d := (abs_sub _ _).trans (add_le_add (bounded (w i) (by linarith) u)
      (bounded 0 le_rfl (by positivity)))
    have z := congrArg abs (eq (w i))
    rw [abs_mul,abs_mul,abs_of_pos tp,abs_of_pos (tp.trans_le l)] at z
    apply le_of_mul_le_mul_left _ tp
    linarith only [z,mul_le_mul_of_nonneg_right l (abs_nonneg (q (w i))),
      mul_le_mul_of_nonneg_right d tp.le]
  refine ⟨q,a.up (by decide),?_,eq⟩
  intro x low high
  have dist (i) (hi : i ∈ s) : |x-w i| ≤ 81*t := by
    obtain ⟨l,u⟩ := step i hi
    rw [abs_le]; constructor <;> linarith
  apply (interp a (show 80 < #s by rw [show s=Icc 1 81 by rfl,Nat.card_Icc]; decide)
    ap tp (by positivity) b x 81 (by norm_num) dist).trans
  rw [show (1:ℝ)+2*81=163 by norm_num]
  linarith only [mul_le_mul_of_nonneg_left cp mp]

set_option maxHeartbeats 500000 in
theorem compress (n : ℕ) (h : Fits 81 P) (tp : 0 < t) (cp : 2*163^80 ≤ C)
    (mp : 0 ≤ M) (bounded : ∀ x, 0 ≤ x → x ≤ 81*t → |P x| ≤ M) (nt : (N:ℝ) ≤ t) :
    ∃ q, Fits n q ∧ ∀ i : ℕ, i ≤ N →
      |P i-q i| * t^(n+1) ≤ M*(C*((N:ℝ)+1))^(n+1) := by
  have c0 : 0 ≤ C := le_trans (by positivity) cp
  induction n generalizing P M with
  | zero =>
    obtain ⟨r,_,cap,e⟩ := short_step h tp cp mp bounded
    refine ⟨_,fixed (P 0),?_⟩
    intro i hi
    have l : (i:ℝ) ≤ N := by exact_mod_cast hi
    have p : 0 ≤ (i:ℝ) := by positivity
    rw [pow_one,pow_one,← abs_of_pos tp,← abs_mul,e,abs_mul,abs_of_nonneg p]
    linarith only [mul_le_mul (by linarith : (i:ℝ) ≤ N+1)
      (cap i p (by linarith)) (abs_nonneg _) (by positivity)]
  | succ n ih =>
    obtain ⟨r,hr,cap,e⟩ := short_step h tp cp mp bounded
    obtain ⟨q,hq,err⟩ := ih hr (by positivity) cap
    have pol := ((fixed (P 0)).up (Nat.zero_le (n+1))).add
      (((arg.mul hq).scale t⁻¹).up (show 1+n ≤ n+1 by omega))
    refine ⟨_,pol,?_⟩
    intro i hi
    have l : (i:ℝ) ≤ N := by exact_mod_cast hi
    have identity : (P i-(P 0+t⁻¹*(i*q i)))*t=i*(r i-q i) := by
      rw [show P i-(P 0+t⁻¹*(i*q i))=P i-P 0-t⁻¹*(i*q i) by ring,sub_mul,e,
        mul_comm (t⁻¹*(i*q i)),← mul_assoc, mul_inv_cancel₀ tp.ne']
      ring
    rw [pow_succ t (n+1),mul_comm (t^(n+1)) t,← mul_assoc,
      ← abs_of_pos tp,← abs_mul,abs_of_pos tp,identity,abs_mul,abs_of_nonneg (Nat.cast_nonneg (α:=ℝ) i),
      pow_succ (C*((N:ℝ)+1)) (n+1)]
    linarith only [mul_le_mul (by linarith : (i:ℝ) ≤ N+1) (err i hi)
      (by positivity) (by positivity)]
end A366724.Mesh

/- Global -/
namespace A366724.Mesh

theorem curve_big {k x V : ℝ} (vp : 1 ≤ V) (kk : |k| ≤ V) (xx : |x| ≤ V) :
    |curve k x| ≤ 10*V^3 := by
  have inc : |3*k+2| ≤ 5*V := by
    have := abs_le.mp kk
    rw [abs_le]; constructor <;> linarith [this.1,this.2]
  have d : |3*k| ≤ 3*V := by rw [abs_mul,abs_of_pos (by norm_num : (0:ℝ) < 3)]; linarith
  have p : |x^2| ≤ V^2 := by rw [abs_pow]; exact pow_le_pow_left₀ (abs_nonneg _) xx _
  have q : |2*x^3| ≤ 2*V^3 := by
    rw [abs_mul,abs_pow,abs_of_pos (by norm_num : (0:ℝ) < 2)]
    exact mul_le_mul_of_nonneg_left (pow_le_pow_left₀ (abs_nonneg _) xx _) (by norm_num)
  unfold curve
  apply (abs_sub _ _).trans
  apply (add_le_add (abs_add_le _ _) le_rfl).trans
  linarith only [smallProduct inc xx,smallProduct d p,q,
    mul_le_mul_of_nonneg_left vp (sq_nonneg V)]

def bitsAt : ℕ → ℕ
  | 0 => 110
  | n+1 => 7+3*bitsAt n

theorem seed (n : ℕ) : 110 ≤ bitsAt n := by
  induction n with
  | zero => exact le_rfl
  | succ n h => rw [bitsAt]; omega

theorem iterate_bound {k x a b d t : ℝ} (tp : 1 ≤ t)
    (kp : |k| ≤ 2^110*t^5) (dp : |d| ≤ 2^110*t^5)
    (floor : t^10 ≤ tangent k d d)
    (ap : |a| ≤ 2^110*t^15) (bp : |b| ≤ 2^110*t^14)
    (xl : 0 ≤ x) (xu : x ≤ 81*t) (n : ℕ) :
    |seq k a b d n x| ≤ (2:ℝ)^bitsAt n*t^5 := by
  induction n with
  | zero => exact dp
  | succ n ih =>
    let M := (2:ℝ)^bitsAt n
    have mh : (2:ℝ)^110 ≤ M := pow_le_pow_right₀ (by norm_num) (seed n)
    have mp : 1 ≤ M := one_le_pow₀ (by norm_num)
    have mg : M ≤ M^3 := by simpa using (pow_le_pow_right₀ mp (by decide : 1 ≤ 3))
    have big := curve_big (one_le_mul_of_one_le_of_one_le mp (one_le_pow₀ tp))
      (kp.trans (mul_le_mul_of_nonneg_right mh (by positivity))) ih
    have af := ap.trans (mul_le_mul_of_nonneg_right mh (by positivity))
    have bf := bp.trans (mul_le_mul_of_nonneg_right mh (by positivity))
    have c := smallProduct bf (show |x| ≤ 81*t by rwa [abs_of_nonneg xl])
    let z := a-b*x-curve k (seq k a b d n x)
    have room := mul_le_mul_of_nonneg_right mg (by positivity : 0 ≤ t^15)
    have bound : |z| ≤ 92*M^3*t^15 := by
      apply (abs_sub _ _).trans
      apply (add_le_add (abs_sub _ _) big).trans
      linarith only [af,c,room]
    have ft := lt_of_lt_of_le (by positivity : 0 < t^10) floor
    have err : |(tangent k d d)⁻¹*z| ≤ 92*M^3*t^5 := by
      rw [abs_mul,abs_inv,abs_of_pos ft,inv_mul_le_iff₀ ft]
      apply bound.trans
      apply le_trans _ (mul_le_mul_of_nonneg_right floor (by positivity))
      exact le_of_eq (by ring)
    have eq : (2:ℝ)^bitsAt (n+1) = 128*M^3 := by
      rw [bitsAt,pow_add,mul_comm 3,pow_mul]
      unfold M; norm_num
    rw [eq]
    exact (abs_add_le (seq k a b d n x) _).trans ((add_le_add ih err).trans
      (by change M*t^5+92*M^3*t^5 ≤ _; linarith only
        [mul_le_mul_of_nonneg_right mg (by positivity : 0 ≤ t^5),show 0 ≤ M^3*t^5 by positivity]))

variable {N : ℕ} {t H B k a b : ℝ} {f g : ℕ → ℤ}

set_option maxHeartbeats 600000 in
theorem global_bound (p : Patch N t H B k a b f g) (tp : 1 ≤ t)
    (smallH : H ≤ 2^21) (smallB : B ≤ 2^110) (x : ℝ) (xl : 0 ≤ x) (xu : x ≤ 81*t) :
    |seq k a b (f 0) 5 x| ≤ (2:ℝ)^32000*t^5 := by
  have hp := p.hp
  have kk := p.kp
  obtain ⟨d0,d1⟩ := p.flank 0 (Nat.zero_le N)
  have lo : 0 ≤ (f 0:ℝ) := by linarith [show 0 < t^5 by positivity]
  have ku := kk.trans (mul_le_mul_of_nonneg_right smallH (by positivity))
  have k0 : 0 ≤ k := by linarith [show 0 < t^5 by positivity]
  have dh : |(f 0:ℝ)| ≤ 2^21*t^5 := by
    rw [abs_of_nonneg lo]; linarith [show 0 < t^5 by positivity]
  have upper := p.qcap 0 (Nat.zero_le N)
  have g0 : |(g 0:ℝ)| ≤ 8*(2^21)^2*t^10 := by
    exact upper.trans (by gcongr)
  have al : |a| ≤ 2^110*t^15 := by
    have e := p.model.val 0 (Nat.zero_le _)
    rw [Nat.cast_zero,mul_zero,sub_zero] at e
    rw [← e]
    linarith only [smallProduct dh g0,show 0 ≤ t^15 by positivity]
  have kh : |k| ≤ 2^110*t^5 := by
    rw [abs_of_nonneg k0]; linarith only [ku,show 0 < t^5 by positivity]
  apply (iterate_bound tp kh
    (by linarith only [dh,show 0 < t^5 by positivity] : |(f 0:ℝ)| ≤ 2^110*t^5)
    (slope_floor tp d0 d1 d0 d1) al
    (p.change.trans (mul_le_mul_of_nonneg_right smallB (by positivity))) xl xu 5).trans
  exact mul_le_mul_of_nonneg_right
    (pow_le_pow_right₀ (by norm_num) (by decide +kernel : bitsAt 5 ≤ 32000)) (by positivity)
end A366724.Mesh

/- DegreeFive -/
namespace A366724.Mesh
variable {N n m L D : ℕ} {H B t k a b E : ℝ} {f g : ℕ → ℤ}
set_option maxHeartbeats 650000 in
theorem Patch.with_seq (p : Patch N t H B k a b f g) (tp : 1 ≤ t)
    (large : H+12*H^2+B*N ≤ E)
    (fast : 256*E^2 ≤ t) (tall : E*(128*E^2)^5 ≤ t) :
    ∀ i ≤ N, |(f i:ℝ)-seq k a b (f 0) 5 i| ≤ 1+12*H^2 ∧
      |(g i:ℝ)-divApprox a b (f 0) i (f i)| * t ≤ 8*H^2*E^11 := by
  have hp := p.hp
  have bp := p.bp
  have n0 := Nat.zero_le N
  have hu : 0 ≤ B*N := by positivity
  have he : H ≤ E := by linarith [sq_nonneg H]
  have ep := hp.trans he
  have je : 6*H^2 ≤ E := by linarith [sq_nonneg H]
  have cap := p.kp.trans (mul_le_mul_of_nonneg_right he (by positivity))
  have size i (hi : i ≤ N) : |(f i:ℝ)| ≤ E*t^5 := by
    have ⟨q,u⟩ := p.flank i hi
    rw [abs_of_nonneg (le_trans (by positivity) q)]
    linarith only [u,cap,show 0 < t^5 by positivity]
  obtain ⟨d0,d1⟩ := p.flank 0 n0
  have k0 : 0 ≤ k := by linarith [show 0 < t^5 by positivity]
  have ed := p.near 0 n0
  rw [Nat.cast_zero,mul_zero,sub_zero] at ed
  intro j hj
  obtain ⟨l,r⟩ := p.flank j hj
  have span : |b*j| ≤ B*N*t^14 := by
    rw [abs_mul,abs_of_nonneg (Nat.cast_nonneg (α:=ℝ) j)]
    have nb : (j:ℝ) ≤ N := by exact_mod_cast hj
    linarith only [mul_le_mul p.change nb (Nat.cast_nonneg _) (by positivity)]
  have diff := distance_bound tp hu (by positivity) l r d0 d1 (p.near j hj) ed span
    (show 2*(6*H^2)+B*N ≤ E by linarith)
  have u := inverse_estimate tp ep (by positivity) je
    (by rwa [abs_of_nonneg k0] : |k| ≤ E*t^5) (size j hj) (size 0 n0) diff
    (slope_floor tp d0 d1 d0 d1) (p.near j hj) fast tall
  exact ⟨by linarith only [u],div_close tp d0 (by positivity) (by linarith) diff
    (p.qcap j hj) (p.model.val j hj)⟩


def truncCost (N : ℕ) := 2^32000*(2^640*(N+1))^6

set_option maxHeartbeats 600000 in
theorem Patch.five (p : Patch N t H B k a b f g) (tp : 1 ≤ t)
    (large : H+12*H^2+B*N ≤ E)
    (fast : 256*E^2 ≤ t) (tall : E*(128*E^2)^5 ≤ t)
    (hh : H ≤ 2^21) (bb : B ≤ 2^110)
    (nt : (N:ℝ) ≤ t) (tc : (truncCost N:ℝ) ≤ t) :
    ∃ P, Fits 5 P ∧ ∀ i ≤ N, |(f i:ℝ)-P i| ≤ 2+12*H^2 ∧
      |(g i:ℝ)-divApprox a b (f 0) i (f i)| * t ≤ 8*H^2*E^11 := by
  have cp : (2:ℝ)*163^80 ≤ 2^640 := by
    exact_mod_cast (by decide +kernel : 2*163^80 ≤ (2:ℕ)^640)
  obtain ⟨q,fit,e⟩ := compress 5 (seq_fit k a b (f 0) 5)
    (zero_lt_one.trans_le tp) cp (by positivity) (global_bound p tp hh bb) nt
  unfold truncCost at tc
  push_cast at tc
  refine ⟨q,fit,?_⟩
  intro j hj
  have one : |seq k a b (f 0) 5 j - q j| ≤ 1 := by
    apply le_of_mul_le_mul_right _ (show 0 < t^6 by positivity)
    have cap := mul_le_mul_of_nonneg_left tc (show 0 ≤ t^5 by positivity)
    apply (e j hj).trans
    rw [mul_comm ((2:ℝ)^32000) (t^5),mul_assoc,one_mul,pow_succ t 5]
    exact cap
  have r := p.with_seq tp large fast tall j hj
  exact ⟨(abs_sub_le _ (seq k a b (f 0) 5 j) _).trans
    (by linarith only [one,r.1]),r.2⟩
end A366724.Mesh

/- ShortMesh -/
namespace A366724.Mesh
def shortLength (n D L H : ℕ) :=
  (D+1)*across D L (2+12*H^2) (fee n 0 (L+1)) + L

def shortThreshold (n m L H B N : ℕ) :=
  trial H (spread H B N) (fee m 0 (L+1)) (fee m 10 (size n N (2+12*H^2)))

variable {N n m L D H B : ℕ} {t k a b : ℝ} {f g : ℕ → ℤ}

set_option maxHeartbeats 1400000 in
theorem no_long_patch (p : Patch N t H B k a b f g)
    (tp : 1 ≤ t) (hh : H ≤ 2^21)
    (bb : B ≤ 2^110) (nt : (N:ℝ) ≤ t) (tc : (truncCost N:ℝ) ≤ t)
    (dn : 5 ≤ n) (count : 1+10*n ≤ m)
    (width : n+(m*1+10*n) ≤ D+1) (wide : (n+m)*11 ≤ L)
    (len : shortLength n D L H ≤ N) (large : (shortThreshold n m L H B N:ℝ) ≤ t) :
    False := by
  let U := 2+12*H^2
  let E := spread H B N
  let V := fee m 0 (L+1)
  let W := fee m 10 (size n N U)
  let R := fee n 0 (L+1)
  let T := across D L U R
  have rp : 0 < (R:ℝ) := by unfold R fee; positivity
  have vv : 0 < (V:ℝ) := by unfold V fee; positivity
  have ww : 0 < (W:ℝ) := by unfold W fee; positivity
  have eq : (U:ℝ) = 2+12*(H:ℝ)^2 := by unfold U; push_cast; rfl
  have he : (H:ℝ)+12*(H:ℝ)^2+(B:ℝ)*N ≤ E := by unfold E spread; push_cast; exact le_rfl
  change (trial H E V W:ℝ) ≤ t at large
  unfold trial at large
  push_cast at large
  have l : 256*(E:ℝ)^2 ≤ t ∧ (E:ℝ)*(128*(E:ℝ)^2)^5 ≤ t ∧
      8*(H:ℝ)^2*(E:ℝ)^11*(V+W) < t := by
    have r : 0 ≤ 8*(H:ℝ)^2*(E:ℝ)^11*(V+W) := by positivity
    have s : 0 ≤ (E:ℝ)*(128*(E:ℝ)^2)^5 := by positivity
    refine ⟨?_,?_,?_⟩ <;> linarith only [large,r,s,sq_nonneg (E:ℝ)]
  obtain ⟨P,hP,close⟩ := p.five tp he l.1 l.2.1 (by exact_mod_cast hh) (by exact_mod_cast bb) nt tc
  have full (i) (hi : i ≤ N) := pay vv.le ww.le (by positivity) l.2.2 (close i hi).2
  have e0 : (V:ℝ) = price m 0 ((L:ℝ)+1) := by unfold V; rw [fee_cast]; push_cast; rfl
  have e1 : (W:ℝ) = price m 10 (boxSize n N U) := by unfold W; rw [fee_cast,size_cast]
  apply no_product (T:=T) (δ:=(R:ℝ)⁻¹) (U:=(U:ℝ)) p.model (hP.up dn)
    count width (by positivity) (by positivity) (by unfold T across; omega)
    (by unfold T across; omega) wide len (block_gap D L U R rp)
  · intro i hi
    rw [eq]
    exact (close i hi).1
  · have same : (R:ℝ) = price n 0 ((L:ℝ)+1) := by unfold R; rw [fee_cast]; push_cast; rfl
    rw [← same,inv_mul_cancel₀ rp.ne']
  · intro i hi; rw [← e0]; exact (full i hi).1
  · intro i hi; rw [← e1]; exact (full i hi).2

end A366724.Mesh

/- LowDegree -/
/-! Repeating the cutoff argument with the degree-five approximation.
The exponents are bounded symbolically before any large constants are substituted. -/
namespace A366724.Magnitude
open A366724.Edge A366724.Local A366724.Orbit A366724.Quant
open Mesh

def bill (n m L W : ℕ) :=
  shortThreshold n m L ceiling drift W + (W*stride+1)*speed + 32 + W + truncCost W

theorem trimmed {W n m D L : ℕ}
    (dn : 5 ≤ n) (count : 1+10*n ≤ m) (width : n+(m*1+10*n) ≤ D+1)
    (wide : (n+m)*11 ≤ L) (len : shortLength n D L ceiling ≤ W) :
    Supports W (bill n m L W) := by
  refine ⟨by unfold bill; omega,by unfold bill; omega,?_⟩
  intro t v h k y side win vk kl big high slow gap hits
  have tp : 2 ≤ t := by unfold bill at win; omega
  obtain ⟨a,b,f,g,p⟩ := realize tp kl big vk high slow gap hits
  have low : shortThreshold n m L ceiling drift W ≤ t := by unfold bill at win; omega
  have tr : truncCost W ≤ t := by unfold bill at win; omega
  have w : W ≤ t := by unfold bill at win; omega
  exact no_long_patch p (by exact_mod_cast (show 1 ≤ t by omega))
    (by decide +kernel) (by decide +kernel) (by exact_mod_cast w) (by exact_mod_cast tr)
    dn count width wide len (by exact_mod_cast low)

def length5 := shortLength 5 105 616 ceiling
def window5 := bill 5 51 616 length5

theorem enough5 : Supports length5 window5 :=
  trimmed (n:=5) (m:=51) (D:=105) (L:=616) (W:=length5)
    (by decide) (by decide) (by decide) (by decide) le_rfl

namespace Bits

theorem noise5 : Bits (2+12*ceiling^2) 47 :=
  two.add ((show Bits 12 4 by unfold Bits; decide).mul (H.pow 2))

theorem length_bound : Bits length5 5100 := by
  have r := (rate (m:=5) (n:=0) (by unfold Bits; decide : Bits (616+1) 10)
    (by unfold Bits; decide : Bits ((0+1)*(5+1)) 3)).up (b:=331) (by decide)
  have l : Bits 616 10 := by unfold Bits; decide
  have a : Bits (1+2*(105+2)) 8 := by unfold Bits; decide
  have b := one.add (((show Bits 4 2 by unfold Bits; decide).mul noise5).mul r)
  have t := ((((two.mul l).mul (a.pow 105)).mul (b.pow 11)).add l).add one
  unfold length5 shortLength across blockCost
  exact (((show Bits (105+1) 7 by unfold Bits; decide).mul t).add l).up (by decide +kernel)

theorem box_bound {W : ℕ} (w : Bits W 5100) :
    Bits (Mesh.size 5 W (2+12*ceiling^2)) 25600 := by
  have a := (show Bits (5+1) 3 by unfold Bits; decide).mul ((w.add one).pow 5)
  unfold Mesh.size
  exact (((one.add noise5).add a).add w).up (by decide +kernel)

theorem amount {W : ℕ} (w : Bits W 5100) :
    Bits (spread ceiling drift W) 5300 := by
  have d : Bits drift (3+25+81) := ((show Bits 6 3 by unfold Bits; decide).mul strideB).mul speedB
  exact ((H.add ((show Bits 12 4 by unfold Bits; decide).mul (H.pow 2))).add (d.mul w)).up
    (by decide)

theorem total_bound {W : ℕ} (w : Bits W 5100) : Bits (bill 5 51 616 W) 900000000 := by
  have bound := amount w
  have u := rate (m:=51) (n:=0) (by unfold Bits; decide : Bits (616+1) 10)
    (by unfold Bits; decide : Bits ((0+1)*(51+1)) 6)
  have v := rate (m:=51) (n:=10) (box_bound w)
    (by unfold Bits; decide : Bits ((10+1)*(51+1)) 10)
  have a := (show Bits 256 8 by unfold Bits; decide).mul (bound.pow 2)
  have b := bound.mul (((show Bits 128 7 by unfold Bits; decide).mul (bound.pow 2)).pow 5)
  have c := (((show Bits 8 3 by unfold Bits; decide).mul (H.pow 2)).mul (bound.pow 11)).mul (u.add v)
  have t := ((a.add b).add c).add one
  have s := ((w.mul strideB).add one).mul speedB
  have base := ((t.add s).add (show Bits 32 5 by unfold Bits; decide)).add w
  have extra := (top 32000).mul (((top 640).mul (w.add one)).pow 6)
  have ans := (base.add extra).up (b:=900000000) (by decide +kernel)
  unfold bill shortThreshold trial truncCost
  exact ans

theorem capped {s : ℕ} (b : Bits s 900000000) :
    Bits (horizonFor s) 4512000000 := by
  have a := (top 96).add ((show Bits 4096 12 by unfold Bits; decide).mul (b.pow 5))
  have h := (show Bits 16 4 by unfold Bits; decide).mul a
  have hl := h.up (b:=4512000000) (by decide +kernel)
  have hr := (top (100000/76)).up (b:=4512000000) (by decide +kernel)
  unfold horizonFor valueBound Bits
  exact max_le hl hr

end Bits

theorem bound5 : horizonFor (bill 5 51 616 length5) ≤ 10^1410000000 :=
  decimal_cost 282000000 (Bits.capped (Bits.total_bound Bits.length_bound))
    (by decide +kernel) (by decide +kernel)

theorem common5 : CommonCut (10^1410000000) :=
  lift_cut (bound_common enough5) bound5

end A366724.Magnitude

/- TwoScales -/
namespace A366724.Mesh
open Finset
variable {P : ℝ → ℝ} {t C M : ℝ}

set_option maxHeartbeats 500000 in
theorem local_power (n : ℕ) (h : Fits 81 P) (tp : 0 < t) (cp : 2*163^80 ≤ C)
    (mp : 0 ≤ M) (bounded : ∀ x, 0 ≤ x → x ≤ 81*t → |P x| ≤ M) :
    ∃ q, Fits n q ∧ ∀ i : ℝ, 0 ≤ i → i ≤ 81*t →
      |P i-q i| * t^(n+1) ≤ M*(C*i)^(n+1) := by
  have c0 : 0 ≤ C := le_trans (by positivity) cp
  induction n generalizing P M with
  | zero =>
    obtain ⟨r,_,cap,e⟩ := short_step h tp cp mp bounded
    refine ⟨_,fixed (P 0),?_⟩
    intro i p hi
    rw [pow_one,pow_one,← abs_of_pos tp,← abs_mul,e,abs_mul,abs_of_nonneg p]
    linarith only [mul_le_mul (le_refl i)
      (cap i p (by linarith)) (abs_nonneg _) (by positivity)]
  | succ n ih =>
    obtain ⟨r,hr,cap,e⟩ := short_step h tp cp mp bounded
    obtain ⟨q,hq,err⟩ := ih hr (by positivity) cap
    have pol := ((fixed (P 0)).up (Nat.zero_le (n+1))).add
      (((arg.mul hq).scale t⁻¹).up (show 1+n ≤ n+1 by omega))
    refine ⟨_,pol,?_⟩
    intro i p hi
    have identity : (P i-(P 0+t⁻¹*(i*q i)))*t=i*(r i-q i) := by
      rw [show P i-(P 0+t⁻¹*(i*q i))=P i-P 0-t⁻¹*(i*q i) by ring,sub_mul,e,
        mul_comm (t⁻¹*(i*q i)),← mul_assoc, mul_inv_cancel₀ tp.ne']
      ring
    rw [pow_succ t (n+1),mul_comm (t^(n+1)) t,← mul_assoc,
      ← abs_of_pos tp,← abs_mul,abs_of_pos tp,identity,abs_mul,abs_of_nonneg p,
      pow_succ (C*i) (n+1)]
    linarith only [mul_le_mul (le_refl i) (err i p hi)
      (by positivity) (by positivity)]

theorem shrink (n : ℕ) (h : Fits 81 P) (tp : 1 ≤ t) (cp : 2*163^80 ≤ C)
    (mp : 0 ≤ M) (bounded : ∀ x, 0 ≤ x → x ≤ 81*t → |P x| ≤ M*t^n) :
    ∃ q, Fits n q ∧
      (∀ i : ℝ, 0 ≤ i → i ≤ 81*t → |P i-q i| * t ≤ M*(C*i)^(n+1)) ∧
      ∀ x, 0 ≤ x → x ≤ 81*t → |q x| ≤ (M*(1+(C*81)^(n+1)))*t^n := by
  have t0 := zero_lt_one.trans_le tp
  have c0 : 0 ≤ C := (by positivity : (0:ℝ) ≤ 2*163^80).trans cp
  obtain ⟨q,deg,e⟩ := local_power n h t0 cp (by positivity) bounded
  have near i (lo : 0 ≤ i) (hi : i ≤ 81*t) :
      |P i-q i| * t ≤ M*(C*i)^(n+1) := by
    have k := e i lo hi
    rw [pow_succ t] at k
    apply le_of_mul_le_mul_left _ (show 0 < t^n by positivity)
    linarith only [k]
  refine ⟨q,deg,near,?_⟩
  intro x l u
  have b := near x l u
  have d := mul_le_mul_of_nonneg_left (pow_le_pow_left₀ (by positivity)
    (mul_le_mul_of_nonneg_left u c0) (n+1)) mp
  rw [← mul_assoc C 81 t,mul_pow (C*81) t,pow_succ t] at d
  have r := abs_sub (P x) (P x-q x)
  rw [sub_sub_cancel] at r
  apply le_of_mul_le_mul_right _ t0
  linarith only [mul_le_mul_of_nonneg_right r t0.le,
    mul_le_mul_of_nonneg_right (bounded x l u) t0.le,b,d]

theorem reduce_axis {n : ℕ} {R : ℝ} (hi : 1 ≤ t) (h : Fits 81 P)
    (cp : 2*163^80 ≤ C) (mp : 0 ≤ M) (_rn : 0 ≤ R) (room : R ≤ 81*t)
    (cap : ∀ x, 0 ≤ x → x ≤ 81*t → |P x| ≤ M*t^n) :
    ∃ F, Fits n F ∧ ∀ x, 0 ≤ x → x ≤ R → |P x-F x| * t ≤ M*(C*R)^(n+1) := by
  obtain ⟨f,fit,r,_⟩ := shrink n h hi cp mp cap
  have pos : 0 ≤ C := le_trans (by positivity) cp
  refine ⟨f,fit,fun x l u ↦ (r _ l (u.trans room)).trans ?_⟩
  gcongr

end A366724.Mesh

/- DualApprox -/
namespace A366724.Mesh
open Finset

noncomputable def quadApprox (A B D : ℝ → ℝ) (x y : ℝ) :=
  A x+(B x-A x)*y+(1/2)*(D x-2*B x+A x)*(y*(y-1))

theorem quad_shape {A B D : ℝ → ℝ} (p : Fits 10 A) (q : Fits 10 B) (r : Fits 10 D)
    {S : ℝ → ℝ} (s : Fits 5 S) :
    Rect 20 2 (fun x z ↦ quadApprox A B D x (z+S x)) := by
  constructor
  · intro z
    have j := ((fixed z).up (by decide : 0 ≤ 5)).add s
    have h := ((r.sub (q.scale 2)).add p).scale (1/2)
    have k := j.mul (j.sub ((fixed 1).up (by decide)))
    exact ((p.up (by decide : 10 ≤ 20)).add (((q.sub p).mul j).up (by decide))).add (h.mul k)
  · intro x
    have j := arg.add ((fixed (S x)).up (by decide))
    have k := j.mul (j.sub ((fixed 1).up (by decide)))
    exact (((fixed (A x)).up (by decide : 0 ≤ 2)).add
      ((j.scale (B x-A x)).up (by decide))).add (k.scale _)

theorem constant_y (A B D : ℝ → ℝ) (x : ℝ) : Fits 2 (quadApprox A B D x) := by
  have k := arg.mul (arg.sub ((fixed 1).up (by decide)))
  exact (((fixed (A x)).up (by decide : 0 ≤ 2)).add
    ((arg.scale (B x-A x)).up (by decide))).add (k.scale _)

noncomputable def losses (M C R S : ℝ) :=
  M*(C*S)^3+(M*(C*R)^11+M*(C*S)^3)*(1+2*S)^2

set_option maxHeartbeats 750000 in
theorem axes {F : ℝ → ℝ → ℝ} {t M C R S : ℝ} (tp : 1 ≤ t) (mp : 0 ≤ M)
    (cp : 2*163^80 ≤ C) (rp : 0 ≤ R) (room : R ≤ 81*t) (sp : 2 ≤ S)
    (span : S ≤ 81*t^5) (h : Rect 51 10 F)
    (cap : ∀ x, 0 ≤ x → x ≤ 81*t → ∀ y, 0 ≤ y → y ≤ 81*t^5 → |F x y| ≤ M*t^10) :
    ∃ Q : ℝ → ℝ → ℝ,
      Rect 10 2 Q ∧
      ∀ x, 0 ≤ x → x ≤ R → ∀ y, 0 ≤ y → y ≤ S → |F x y-Q x y| * t ≤ losses M C R S := by
  have t0 := zero_lt_one.trans_le tp
  have c0 : 0 ≤ C := le_trans (by positivity) cp
  have s0 : 0 ≤ S := by linarith
  have along (z : ℝ) (zp : 0 ≤ z) (zu : z ≤ 2) :=
    reduce_axis (n:=10) tp ((h.1 z).up (by decide)) cp mp rp room
      (fun x l u ↦ cap x l u z zp ((zu.trans sp).trans span))
  obtain ⟨A,da,ea⟩ := along 0 le_rfl (by norm_num)
  obtain ⟨B,db,eb⟩ := along 1 (by norm_num) (by norm_num)
  obtain ⟨D,dd,ed⟩ := along 2 (by norm_num) le_rfl
  refine ⟨quadApprox A B D,⟨?_,constant_y _ _ _⟩,?_⟩
  · intro z
    have k := (((dd.sub (db.scale 2)).add da).scale (1/2)).mul (fixed (z*(z-1)))
    exact (da.add ((db.sub da).mul (fixed z))).add k
  intro x xl xu y yl yu
  have aux (z : ℝ) (zl : 0 ≤ z) (zu : z ≤ 81*t^5) :
      |F x z| ≤ M*(t^5)^2 := by
    rw [← pow_mul]
    exact cap x xl (xu.trans room) z zl zu
  obtain ⟨P,dp,eq⟩ := reduce_axis (n:=2) (one_le_pow₀ tp) ((h.2 x).up (by decide))
    cp mp s0 span aux
  have small (z : ℝ) (hl : 0 ≤ z) (hu : z ≤ S) :
      |F x z-P z| * t ≤ M*(C*S)^3 :=
    (mul_le_mul_of_nonneg_left (by simpa using
      (pow_le_pow_right₀ tp (by decide : 1 ≤ 5))) (abs_nonneg _)).trans (eq z hl hu)
  let K := M*(C*R)^11 + M*(C*S)^3
  let g z := t*(P z-quadApprox A B D x z)
  have fit : Fits 2 g := (dp.sub (constant_y A B D x)).scale t
  have points (i : ℕ) (hi : i ∈ range 3) : |g i| ≤ K := by
    have l : 0 ≤ (i:ℝ) := by positivity
    have u : (i:ℝ) ≤ 2 := by exact_mod_cast (show i ≤ 2 from Nat.le_of_lt_succ (mem_range.mp hi))
    have app : |F x i-quadApprox A B D x i| * t ≤ M*(C*R)^11 := by
      have few := mem_range.mp hi
      interval_cases i
      · simpa [quadApprox] using ea x xl xu
      · simp [quadApprox]; exact eb x xl xu
      · rw [show quadApprox A B D x ((2:ℕ):ℝ)=D x by unfold quadApprox; push_cast; ring]
        push_cast
        exact ed x xl xu
    have tr := abs_sub_le (P i) (F x i) (quadApprox A B D x i)
    rw [abs_sub_comm (P i) (F x i)] at tr
    unfold g K
    rw [abs_mul,abs_of_pos t0]
    linarith only [small _ l (u.trans sp),app,mul_le_mul_of_nonneg_right tr t0.le]
  have ap : Apart (fun i : ℕ ↦ (i:ℝ)) (range 3) 1 := by
    simpa using (points_apart (T:=1) (range 3))
  have b := interp fit (show 2 < #(range 3) by simp) ap (by norm_num)
    (show 0 ≤ K by unfold K; positivity) points y S s0 (by
      intro i hi
      have u : (i:ℝ) ≤ 2 := by exact_mod_cast (show i ≤ 2 from Nat.le_of_lt_succ (mem_range.mp hi))
      rw [abs_le]; constructor <;> linarith [Nat.cast_nonneg (α:=ℝ) i])
  unfold g K at b
  rw [abs_mul,abs_of_pos t0] at b
  unfold losses
  linarith only [b,small y yl yu,
    mul_le_mul_of_nonneg_right (abs_sub_le (F x y) (P y) (quadApprox A B D x y)) t0.le]

end A366724.Mesh

/- BoxCap -/
/-! On an enlarged rectangle the geometric quotient polynomial is bounded.
Only 33 small integer columns are needed after the second truncation. -/
namespace A366724.Mesh
open Finset

noncomputable def cover (M V : ℝ) := M+2*V*163^5
noncomputable def loadQ (M V : ℝ) := (82*2^110)*11*(1+(cover M V+81+V))^10

variable {M U V t k a b d : ℝ} {f g : ℕ → ℤ} {N : ℕ} {P R : ℝ → ℝ}

theorem extend_round (tp : 1 ≤ t) (pv : 0 ≤ V) (low : 5 ≤ N)
    (fit : Fits 5 P) (dr : Fits 5 R)
    (glob : ∀ x, 0 ≤ x → x ≤ 81*t → |P x| ≤ M*t^5)
    (near : ∀ i : ℕ, i ≤ N → |(f i:ℝ)-P i| ≤ V)
    (bd : ∀ i : ℕ, i ≤ N → |(f i:ℝ)-R i| ≤ V) :
    ∀ x, 0 ≤ x → x ≤ 81*t → |R x| ≤ cover M V*t^5 := by
  intro x xl xu
  have ap : Apart (fun i : ℕ ↦ (i:ℝ)) (range 6) 1 :=
    by simpa using (points_apart (T:=1) (range 6))
  have small (i : ℕ) (hi : i ∈ range 6) : |R i-P i| ≤ 2*V := by
    have h : i ≤ N := (Nat.le_of_lt_succ (mem_range.mp hi)).trans low
    have u := abs_sub_le (R i) (f i:ℝ) (P i)
    rw [abs_sub_comm (R i) (f i:ℝ)] at u
    linarith only [u,near i h,bd i h]
  have dist i (hi : i ∈ range 6) : |x-(i:ℝ)| ≤ 81*t*1 := by
    have a : (i:ℝ) ≤ 5 := by exact_mod_cast (show i ≤ 5 from Nat.le_of_lt_succ (mem_range.mp hi))
    rw [abs_le]; constructor <;> linarith [Nat.cast_nonneg (α:=ℝ) i]
  have y := interp (dr.sub fit) (by simp : 5 < #(range 6)) ap
    (by norm_num) (by positivity) small x (81*t) (by positivity) dist
  have z := mul_le_mul_of_nonneg_left
    (pow_le_pow_left₀ (by positivity : 0 ≤ 1+2*(81*t)) (by linarith : 1+2*(81*t) ≤ 163*t) 5)
    (by positivity : 0 ≤ 2*V)
  have r := abs_add_le (R x-P x) (P x)
  rw [sub_add_cancel] at r
  unfold cover
  linarith only [r,glob x xl xu,y,z]

theorem cap_quotient {x y : ℝ} (tp : 1 ≤ t) (dp : t^5 ≤ d)
    (ap : |a| ≤ 2^110*t^15) (bp : |b| ≤ 2^110*t^14)
    (xp : 0 ≤ x) (xh : x ≤ 81*t) (yp : 0 ≤ y) (yh : y ≤ 81*t^5)
    (h : |R x| ≤ cover M V*t^5) (vp : 0 ≤ V) (mp : 0 ≤ M) :
    |divApprox a b d x (R x+(y-V))| ≤ loadQ M V*t^10 := by
  have pt := zero_lt_one.trans_le tp
  have pd := lt_of_lt_of_le (by positivity : 0 < t^5) dp
  have sum : |a-b*x| ≤ 82*2^110*t^15 := by
    apply (abs_sub _ _).trans
    linarith only [ap,smallProduct bp (show |x| ≤ 81*t by rwa [abs_of_nonneg xp])]
  have c : 0 ≤ cover M V := by unfold cover; positivity
  let L := 1+(cover M V+81+V)
  have lp : 1 ≤ L := by unfold L; linarith
  have lim : |1-d⁻¹*(R x+(y-V))| ≤ L := by
    apply (abs_sub _ _).trans
    rw [abs_one,abs_mul,abs_inv,abs_of_pos pd]
    apply add_le_add le_rfl
    rw [inv_mul_le_iff₀ pd]
    apply le_trans _ (mul_le_mul_of_nonneg_right dp (by positivity))
    apply (abs_add_le _ _).trans
    apply (add_le_add h (abs_sub _ _)).trans
    rw [abs_of_nonneg yp,abs_of_nonneg vp]
    linarith only [yh,mul_le_mul_of_nonneg_right (one_le_pow₀ tp (n:=5)) vp]
  have series : |∑ j ∈ range 11, (1-d⁻¹*(R x+(y-V)))^j| ≤ 11*L^10 := by
    apply (abs_sum_le_sum_abs _ _).trans
    apply le_trans _ (show (∑ _j ∈ range 11, L^10) ≤ 11*L^10 by simp)
    apply sum_le_sum
    intro j hj
    rw [abs_pow]
    exact (pow_le_pow_left₀ (abs_nonneg _) lim _).trans
      (pow_le_pow_right₀ lp (Nat.le_of_lt_succ (mem_range.mp hj)))
  rw [divApprox,abs_mul, abs_inv,abs_of_pos pd,mul_inv_le_iff₀ pd]
  apply (smallProduct sum series).trans
  apply le_trans _ (mul_le_mul_of_nonneg_left dp (by unfold loadQ; positivity))
  change _ ≤ _*(11:ℝ)*L^10*t^10*t^5
  exact le_of_eq (by ring)

end A366724.Mesh

/- ThirtyThree -/
namespace A366724.Mesh

variable {N V : ℕ} {a b t d C M U δ : ℝ} {f g : ℕ → ℤ} {P : ℝ → ℝ}
def smallBox (N : ℕ) (U : ℝ) (V : ℕ) :=
  boxSize 5 N U = V

set_option maxHeartbeats 1200000 in
theorem small_columns (fit : Fits 5 P) (small : ∀ i ≤ N, |(f i:ℝ)-P i| ≤ U)
    (up : 0 ≤ U) (low : 5 ≤ N) (tp : 1 ≤ t) (nt : (N:ℝ) ≤ t)
    (box : smallBox N U V) (vt : 2*(V:ℝ) ≤ 81*t^5)
    (cp : 2*163^80 ≤ C) (mp : 0 ≤ M)
    (glob : ∀ x, 0 ≤ x → x ≤ 81*t → |P x| ≤ M*t^5)
    (dp : t^5 ≤ d) (ap : |a| ≤ 2^110*t^15) (bp : |b| ≤ 2^110*t^14)
    (close : ∀ i ≤ N, (|(g i:ℝ)-divApprox a b d i (f i)| +
      losses (loadQ M V) C N (2*V)/t) * price 10 2 (2*V) < 1)
    (prod : Straight N a b d f g) :
    ∃ F : ℝ → ℝ → ℝ, Rect 25 3 F ∧ (∀ i : ℕ, i ≤ N → F i ((f i:ℝ)-P i)=0) ∧
      ∃ z, F 0 z ≠ 0 := by
  have big : 1+U+N ≤ (V:ℝ) := by
    unfold smallBox boxSize at box
    linarith only [box,show (0:ℝ) ≤ (((5:ℕ):ℝ)+1)*((N:ℝ)+1)^5 by positivity]
  have vp : 0 ≤ (V:ℝ) := by positivity
  have v1 : 1 ≤ (V:ℝ) := by linarith [Nat.cast_nonneg (α:=ℝ) N]
  have uv : U ≤ (V:ℝ) := by linarith [Nat.cast_nonneg (α:=ℝ) N]
  have t0 := zero_lt_one.trans_le tp
  obtain ⟨R,y,dr,eq,bd⟩ := rounded fit f small
  have near (i) (hi : i ≤ N) : |(f i:ℝ)-R i| ≤ (V:ℝ) := by
    rw [← eq,← show boxSize 5 N U = V from box]; exact bd i hi
  have cap := extend_round (f:=f) tp vp low fit dr glob (fun i h ↦ (small i h).trans uv) near
  let F (x z : ℝ) := divApprox a b d x (R x+(z-V))
  have rect : Rect 51 10 F := by
    have h := div_rect a b d dr (by decide : 1+10*5 ≤ 51)
    refine ⟨fun z ↦ h.1 (z-V),?_⟩
    intro x
    have r := div_rect a b d (dr.sub ((fixed (V:ℝ)).up (by decide))) (by decide : 1+10*5 ≤ 51)
    have e : F x = (fun y ↦ divApprox a b d x (R x-V+y)) := by
      funext z
      unfold F
      rw [show R x+(z-V)=R x-V+z by ring]
    rw [e]
    exact r.2 _
  have non : 0 ≤ loadQ M V := by unfold loadQ cover; positivity
  obtain ⟨Q,dQ,err⟩ := axes tp non cp (Nat.cast_nonneg N) (by linarith) (by linarith) vt rect
    (fun x l u z el eu ↦ cap_quotient tp dp ap bp l u el eu (cap x l u) vp mp)
  let z i := y i+(V:ℤ)
  have zid i : (z i:ℝ)=(f i:ℝ)-R i+V := by unfold z; push_cast; rw [eq]
  have coord (i) (hi : i ≤ N) : 0 ≤ (z i:ℝ) ∧ (z i:ℝ) ≤ 2*V := by
    rw [zid]
    obtain ⟨l,u⟩ := abs_le.mp (near _ hi)
    constructor <;> linarith
  obtain ⟨S,s,l⟩ := recover (I:=fun i ↦ i ≤ N) (fun i ↦ i) z g Q dQ (by linarith : 1 ≤ 2*(V:ℝ))
    (by intro i hi
        have : (i:ℝ) ≤ N := by exact_mod_cast hi
        rw [Int.cast_natCast,abs_of_nonneg (by positivity : 0 ≤ (i:ℝ))]
        linarith)
    (by intro i hi; rw [abs_of_nonneg (coord _ hi).1]; exact (coord _ hi).2) (by
      intro i hi
      rw [Int.cast_natCast]
      have e := err i (by positivity) (by exact_mod_cast hi) _ (coord _ hi).1 (coord _ hi).2
      have base : F i (z i)=divApprox a b d i (f i) := by
        unfold F; rw [zid,add_sub_cancel_right,add_sub_cancel]
      rw [base] at e
      apply lt_of_le_of_lt _ (close i hi)
      exact mul_le_mul_of_nonneg_right ((abs_sub_le _ _ _).trans
        (add_le_add le_rfl ((le_div_iff₀ t0).mpr e))) (price_pos _ _ (by linarith)).le)
  let rel (x r : ℝ) := (P x+r)*S x (P x+r-R x+V)-(a-b*x)
  refine ⟨rel,⟨?_,?_⟩,?_,⟨-P 0,by simp [rel,prod.ne]⟩⟩
  · intro r
    have u := fit.add ((fixed r).up (by decide))
    have v := (u.sub dr).add ((fixed (V:ℝ)).up (by decide))
    exact (u.mul (s 1 5 arg v)).sub ((line a b).up (by decide))
  · intro x
    have u := ((fixed (P x)).up (by decide : 0 ≤ 1)).add arg
    have v := (u.sub ((fixed (R x)).up (by decide))).add ((fixed (V:ℝ)).up (by decide))
    exact (u.mul (s 0 1 (fixed x) v)).sub ((fixed _).up (by decide))
  · intro i hi
    have e := l i hi
    rw [Int.cast_natCast,zid] at e
    unfold rel
    rw [add_sub_cancel,← e,prod.val _ hi,sub_self]

end A366724.Mesh

/- StrongPatch -/
namespace A366724.Mesh

def coverNat (M V : ℕ) := M+2*V*163^5
def loadNat (M V : ℕ) := (82*2^110)*11*(1+(coverNat M V+81+V))^10
def lossNat (A C R S : ℕ) :=
  A*(C*S)^3+(A*(C*R)^11+A*(C*S)^3)*(1+2*S)^2

def smallSpace (L U R : ℕ) :=
  2*L*(1+2*(24+2))^24*(1+4*U*R)^3+L+1

def count (L H : ℕ) := 25*smallSpace L (2+12*H^2) (fee 5 0 (L+1))+L

def fund (E H L M C N V : ℕ) :=
  256*E^2+E*(128*E^2)^5+N+2*V+
  (8*H^2*E^11+lossNat (loadNat M V) C N (2*V))*(fee 10 2 (2*V)+fee 51 0 (L+1))+1

def capital (H B L N : ℕ) :=
  fund (spread H B N) H L (2^32000*(1+(2^640*81)^6)) (2^640) N
    (size 5 N (2+12*H^2)) + truncCost N

theorem gap_short (L U R : ℕ) :
    need 24 3 L U (R:ℝ)⁻¹ < (smallSpace L U R:ℝ) := by
  have h : need 24 3 L U (R:ℝ)⁻¹ =
      ((2*L*(1+2*(24+2))^24*(1+4*U*R)^3:ℕ):ℝ) := by
    unfold need
    push_cast
    rw [div_inv_eq_mul]
    ring
  rw [h]
  exact_mod_cast (show 2*L*(1+2*(24+2))^24*(1+4*U*R)^3 < smallSpace L U R by
    unfold smallSpace; omega)

theorem losses_cast (M V C N : ℕ) :
    (lossNat (loadNat M V) C N (2*V):ℝ) = losses (loadQ M V) C N (2*V) := by
  unfold lossNat loadNat coverNat losses loadQ cover
  push_cast
  norm_num

theorem pay_more {v w K W V t : ℝ} (tp : 0 < t) (kp : 0 ≤ K) (wp : 0 ≤ W)
    (vp : 0 ≤ V) (c : 0 ≤ v) (err : v*t ≤ w) (limit : (w+K)*(W+V) < t) :
    (v+K/t)*W < 1 ∧ v*V < 1 := by
  have h : (v+K/t)*t ≤ w+K := by rw [add_mul,div_mul_cancel₀ _ tp.ne']; linarith
  have h2 := pay (w:=0) (v:=v+K/t) wp vp (by
    have := mul_nonneg c tp.le
    linarith : 0 ≤ w+K) limit (by rwa [sub_zero,abs_of_nonneg (by positivity)])
  rw [sub_zero,abs_of_nonneg (by positivity : 0 ≤ v+K/t)] at h2
  exact ⟨h2.1,lt_of_le_of_lt (mul_le_mul_of_nonneg_right
    (le_add_of_nonneg_right (by positivity : 0 ≤ K/t)) vp) h2.2⟩

variable {N H B V M C L E : ℕ} {a b k t : ℝ} {f g : ℕ → ℤ}

theorem intercept (p : Patch N t H B k a b f g) (tp : 1 ≤ t) (hh : H ≤ 2^21) :
    |a| ≤ 2^110*t^15 := by
  have hi : (H:ℝ) ≤ 2^21 := by exact_mod_cast hh
  obtain ⟨l,u⟩ := p.flank 0 (Nat.zero_le _)
  have cap := p.kp.trans (mul_le_mul_of_nonneg_right hi (by positivity))
  have fd : |(f 0:ℝ)| ≤ 2^21*t^5 := by
    rw [abs_of_nonneg (le_trans (by positivity) l)]
    linarith only [u,cap,show 0 < t^5 by positivity]
  have g0 : |(g 0:ℝ)| ≤ 8*(2^21)^2*t^10 :=
    (p.qcap 0 (Nat.zero_le _)).trans (by gcongr)
  have e := p.model.val 0 (Nat.zero_le _)
  rw [Nat.cast_zero,mul_zero,sub_zero] at e
  rw [← e]
  linarith only [smallProduct fd g0,show 0 ≤ t^15 by positivity]

set_option maxHeartbeats 1500000 in
theorem compressed_patch (p : Patch N t H B k a b f g) (tp : 1 ≤ t)
    (smallH : H ≤ 2^21) (smallB : B ≤ 2^110) (low : 5 ≤ N)
    (long : 56*3 ≤ L) (len : count L H ≤ N)
    (eE : spread H B N = E) (eV : size 5 N (2+12*H^2) = V)
    (eC : C = 2^640) (eM : M = 2^32000*(1+(C*81)^6))
    (budget : (fund E H L M C N V:ℝ) ≤ t) (tr : (truncCost N:ℝ) ≤ t) : False := by
  let U := 2+12*H^2
  let W := fee 10 2 (2*V)
  let Y := fee 51 0 (L+1)
  let Z := lossNat (loadNat M V) C N (2*V)
  have wp : 0 ≤ (W:ℝ) := Nat.cast_nonneg W
  have yp : 0 ≤ (Y:ℝ) := Nat.cast_nonneg Y
  change ((256*E^2+E*(128*E^2)^5+N+2*V+(8*H^2*E^11+Z)*(W+Y)+1:ℕ):ℝ) ≤ t at budget
  push_cast at budget
  have aux : 0 ≤ (8*(H:ℝ)^2*E^11+Z)*((W:ℝ)+Y) :=
    mul_nonneg (add_nonneg (mul_nonneg (mul_nonneg (by norm_num) (sq_nonneg _))
      (pow_nonneg (Nat.cast_nonneg _) _)) (Nat.cast_nonneg Z)) (add_nonneg wp yp)
  have p1 : 0 ≤ (E:ℝ)*(128*(E:ℝ)^2)^5 := mul_nonneg (Nat.cast_nonneg _)
    (pow_nonneg (mul_nonneg (by norm_num) (sq_nonneg _)) _)
  have many : 256*(E:ℝ)^2 ≤ t ∧ (E:ℝ)*(128*(E:ℝ)^2)^5 ≤ t ∧
      (N:ℝ) ≤ t ∧ 2*(V:ℝ) ≤ t ∧
      (8*(H:ℝ)^2*E^11+Z)*((W:ℝ)+Y) < t := by
    refine ⟨?_,?_,?_,?_,?_⟩ <;> linarith only [budget,aux,p1,sq_nonneg (E:ℝ),
      Nat.cast_nonneg (α:=ℝ) V,Nat.cast_nonneg (α:=ℝ) N]
  obtain ⟨f1,f2,nt,vt,limits⟩ := many
  have cp : (2:ℝ)*163^80 ≤ C := by
    exact_mod_cast (show 2*163^80 ≤ C by rw [eC]; decide +kernel)
  have trR : (2:ℝ)^32000*((C:ℝ)*(N+1))^6 ≤ t := by
    unfold truncCost at tr
    rw [eC]; push_cast at tr ⊢; exact tr
  have h0 : (H:ℝ) ≤ 2^21 := by exact_mod_cast smallH
  have b0 : (B:ℝ) ≤ 2^110 := by exact_mod_cast smallB
  have eR : (H:ℝ)+12*(H:ℝ)^2+(B:ℝ)*N ≤ E := by
    rw [← eE]; unfold spread; push_cast; exact le_rfl
  have t0 := zero_lt_one.trans_le tp
  obtain ⟨P,fit,close,glob⟩ := shrink (M:=(2:ℝ)^32000) 5 (seq_fit k a b (f 0) 5) tp cp
    (by positivity) (global_bound p tp h0 b0)
  have val := p.with_seq tp eR f1 f2
  have uR : (U:ℝ) = 2+12*(H:ℝ)^2 := by unfold U; push_cast; rfl
  have approx (i : ℕ) (hi : i ≤ N) : |(f i:ℝ)-P i| ≤ U := by
    have le : (i:ℝ) ≤ N := by exact_mod_cast hi
    have e := close i (Nat.cast_nonneg _) (by linarith only [le,nt,t0])
    have bound : |seq k a b (f 0) 5 i - P i| ≤ 1 := by
      apply le_of_mul_le_mul_right _ t0
      rw [one_mul]
      apply e.trans
      apply le_trans _ trR
      exact mul_le_mul_of_nonneg_left (pow_le_pow_left₀
        (mul_nonneg (Nat.cast_nonneg _) (Nat.cast_nonneg _))
        (mul_le_mul_of_nonneg_left (by linarith only [le]) (Nat.cast_nonneg _)) 6)
        (pow_nonneg (by norm_num) _)
    rw [uR]
    exact (abs_sub_le _ (seq k a b (f 0) 5 i) _).trans
      (by linarith only [(val i hi).1,bound])
  have prices (i) (hi : i ≤ N) := pay_more t0 (Nat.cast_nonneg (α:=ℝ) Z)
    wp yp (abs_nonneg _) (val i hi).2 limits
  have wcast : (W:ℝ) = price 10 2 (2*V) := by unfold W; rw [fee_cast];push_cast;rfl
  have ycast : (Y:ℝ) = price 51 0 ((L:ℝ)+1) := by unfold Y;rw [fee_cast];push_cast;rfl
  have box : smallBox N U V := by unfold smallBox; rw [← size_cast]; exact_mod_cast eV
  have expanded : 2*(V:ℝ) ≤ 81*t^5 := by
    have := pow_le_pow_right₀ tp (show 1 ≤ 5 by decide)
    rw [pow_one] at this; linarith only [this,vt,t0]
  have gM : (M:ℝ) = 2^32000*(1+((C:ℝ)*81)^6:ℝ) := by rw [eM];push_cast;rfl
  obtain ⟨F,deg,zero,ne⟩ := small_columns fit approx (Nat.cast_nonneg _) low tp nt box expanded cp
    (Nat.cast_nonneg (α:=ℝ) M) (by rw [gM];exact glob) (p.flank 0 (Nat.zero_le _)).1
    (intercept p tp smallH) (p.change.trans (mul_le_mul_of_nonneg_right b0 (pow_nonneg t0.le _)))
    (by intro i hi
        rw [← wcast,← losses_cast]
        exact (prices i hi).1) p.model
  let R := fee 5 0 (L+1)
  let T := smallSpace L U R
  have rp : 0 < (R:ℝ) := by rw [show (R:ℝ)=price 5 0 (L+1) by unfold R;rw [fee_cast];push_cast;rfl];exact price_pos _ _ (by linarith only [Nat.cast_nonneg (α:=ℝ) L])
  have localC : (R:ℝ) = price 5 0 ((L:ℝ)+1) := by unfold R; rw [fee_cast]; push_cast; rfl
  have cluster := detect (L:=L) (B:=56) (T:=T) (N:=N) (fun i ↦ (f i:ℝ)-P i) F deg
    (Nat.cast_nonneg U) (inv_pos.mpr rp)
    (by unfold T smallSpace; omega) (by unfold T smallSpace; omega)
    long len (gap_short L U R) approx zero ne
  apply no_cluster p.model fit (by decide : 1+10*5 ≤ 51)
    (L:=L) (δ:=(R:ℝ)⁻¹) _ _ cluster
  · rw [← localC,inv_mul_cancel₀ rp.ne']
  · intro i hi; rw [← ycast]; exact (prices i hi).2

end A366724.Mesh

/- Trimmed -/
namespace A366724.Magnitude
open Mesh Edge Orbit Quant

def finalBill (L W : ℕ) :=
  capital ceiling drift L W + (W*stride+1)*speed + 32

theorem final_support {W L : ℕ} (low : 5 ≤ W) (long : 56*3 ≤ L)
    (len : Mesh.count L ceiling ≤ W) : Supports W (finalBill L W) := by
  refine ⟨by unfold finalBill; omega,by unfold finalBill; omega,?_⟩
  intro t v h k y side win vk kl big high slow gap hits
  have tp : 2 ≤ t := by unfold finalBill at win; omega
  obtain ⟨a,b,f,g,p⟩ := realize tp kl big vk high slow gap hits
  have bound : capital ceiling drift L W ≤ t := by unfold finalBill at win; omega
  unfold capital at bound
  have tr := (Nat.le_add_left _ _).trans bound
  have bill := (Nat.le_add_right _ _).trans bound
  exact compressed_patch p (by exact_mod_cast (show 1 ≤ t by omega))
    (by decide +kernel) (by decide +kernel) low long len rfl rfl rfl rfl
    (by exact_mod_cast bill) (by exact_mod_cast tr)

def nodes := Mesh.count 168 ceiling
theorem ready : Supports nodes (finalBill 168 nodes) := by
  have lo (a : ℕ) : 5 ≤ 25*a+168 := by omega
  exact final_support (lo _) (by decide) le_rfl

namespace Bits

theorem count_bits : Bits nodes 1130 := by
  have r := (rate (m:=5) (n:=0) (by unfold Bits; decide : Bits (168+1) 8)
    (by unfold Bits; decide : Bits ((0+1)*(5+1)) 3)).up (b:=271) (by decide)
  have l : Bits 168 8 := by unfold Bits; decide
  have a : Bits (1+2*(24+2)) 6 := by unfold Bits; decide
  have b := one.add (((show Bits 4 2 by unfold Bits; decide).mul noise5).mul r)
  have t := ((((two.mul l).mul (a.pow 24)).mul (b.pow 3)).add l).add one
  unfold nodes Mesh.count smallSpace
  exact (((show Bits 25 5 by unfold Bits; decide).mul t).add l).up (by decide +kernel)

theorem short_box {W : ℕ} (w : Bits W 1130) :
    Bits (Mesh.size 5 W (2+12*ceiling^2)) 5680 := by
  have a := (show Bits (5+1) 3 by unfold Bits; decide).mul ((w.add one).pow 5)
  unfold Mesh.size
  exact (((one.add noise5).add a).add w).up (by decide +kernel)

theorem initial_cap {C : ℕ} (c : Bits C 640) : Bits (2^32000*(1+(C*81)^6)) 36000 := by
  have d := c.mul (show Bits 81 7 by unfold Bits; decide)
  exact ((top 32000).mul (one.add (d.pow 6))).up (by decide +kernel)

theorem grow {M V : ℕ} (m : Bits M 36000) (v : Bits V 5680) :
    Bits (loadNat M V) 361000 := by
  have d := m.add ((two.mul v).mul ((show Bits 163 8 by unfold Bits; decide).pow 5))
  have a := one.add ((d.add (show Bits 81 7 by unfold Bits; decide)).add v)
  have b : Bits (82*2^110*11) 121 := by unfold Bits; decide +kernel
  unfold loadNat coverNat
  exact (b.mul (a.pow 10)).up (by decide +kernel)

theorem loss {M V N C : ℕ} (m : Bits M 36000) (v : Bits V 5680)
    (w : Bits N 1130) (c : Bits C 640) :
    Bits (lossNat (loadNat M V) C N (2*V)) 400000 := by
  have A := grow m v
  have S := two.mul v
  have L := A.mul ((c.mul S).pow 3)
  have R := A.mul ((c.mul w).pow 11)
  have T := one.add (two.mul S)
  unfold lossNat
  exact (L.add ((R.add L).mul (T.pow 2))).up (by decide +kernel)

theorem credit {W V E M C : ℕ} (w : Bits W 1130) (v : Bits V 5680)
    (e : Bits E 5300) (m : Bits M 36000) (c : Bits C 640) :
    Bits (fund E ceiling 168 M C W V) 2700000 := by
  have q := rate (m:=10) (n:=2) (two.mul v)
    (by unfold Bits; decide : Bits ((2+1)*(10+1)) 6)
  have u := rate (m:=51) (n:=0) (by unfold Bits; decide : Bits (168+1) 8)
    (by unfold Bits; decide : Bits ((0+1)*(51+1)) 6)
  have a := (show Bits 256 8 by unfold Bits; decide).mul (e.pow 2)
  have b := e.mul (((show Bits 128 7 by unfold Bits; decide).mul (e.pow 2)).pow 5)
  have d := ((show Bits 8 3 by unfold Bits; decide).mul (H.pow 2)).mul (e.pow 11)
  have l := (((a.add b).add w).add (two.mul v))
  have r := (d.add (loss m v w c)).mul (q.add u)
  unfold fund
  exact ((l.add r).add one).up (by decide +kernel)

theorem final_total {W : ℕ} (w : Bits W 1130) :
    Bits (finalBill 168 W) 2800000 := by
  have e := amount (w.up (by decide))
  have c := top 640
  have a := credit w (short_box w) e (initial_cap c) c
  have b := (top 32000).mul ((c.mul (w.add one)).pow 6)
  have s := ((w.mul strideB).add one).mul speedB
  have ok := (((a.add b).add s).add (show Bits 32 5 by unfold Bits; decide)).up
    (b:=2800000) (by decide +kernel)
  unfold finalBill capital truncCost
  exact ok

theorem last {s : ℕ} (b : Bits s 2800000) : Bits (horizonFor s) 14400000 := by
  have a := (top 96).add ((show Bits 4096 12 by unfold Bits; decide).mul (b.pow 5))
  have h := (show Bits 16 4 by unfold Bits; decide).mul a
  have hl := h.up (b:=14400000) (by decide +kernel)
  have hr := (top (100000/76)).up (b:=14400000) (by decide +kernel)
  unfold horizonFor valueBound Bits
  exact max_le hl hr

end Bits

theorem numerical : horizonFor (finalBill 168 nodes) ≤ 10^4500000 :=
  decimal_cost 900000 (Bits.last (Bits.final_total Bits.count_bits))
    (by decide +kernel) (by decide +kernel)

theorem small_cut : CommonCut (10^4500000) :=
  lift_cut (bound_common ready) numerical

theorem far_only {v x m : ℕ} {u : ℕ → ℕ} (hv : 2 ≤ v) (hm : 1 ≤ m)
    (p : Cross.path v x m u) (after : 10^4500000 ≤ u (v+1)) :
    16*v < u (v+1) ∧ 2^(v/76) ≤ u (v+1) := by
  have low := (Local.start_mono after).trans (Local.as_pos (p _ le_rfl)).2.2.1
  have h := small_cut.2 v x m u hv hm p
  exact ⟨lt_of_not_ge (fun a ↦ low.not_gt (h (Or.inl a))),
    le_of_not_gt (fun a ↦ low.not_gt (h (Or.inr a)))⟩

end A366724.Magnitude

/- TightThird -/
namespace A366724.Magnitude
open Orbit Local OMA.R_oeis_a366724_R2

theorem bounded_iff :
    H3 ↔ NearWindow (10^4500000) ∧ DistantPath := split small_cut

theorem late_falsifies {t : ℕ} (ok : safe t) (bad : ¬safe (t+1))
    (late : start (10^4500000) ≤ t) :
    ¬(type_of% @OMA.S_oeis_a366724.main) := by
  obtain ⟨k,_,_,e⟩ := late_failure small_cut.1 ok bad late
  exact early_failure e

theorem via_decimal (h1 : H1) (h2 : H2)
    (near : NearWindow (10^4500000)) (far : DistantPath) :
    type_of% @OMA.S_oeis_a366724.main :=
  OMA.R_oeis_a366724_R2.main h1 h2 (bounded_iff.mpr ⟨near,far⟩)

end A366724.Magnitude

/- Tree -/
namespace A366724.Magnitude
open Local OMA.R_oeis_a366724_R2

theorem third : H3 ↔ Merged.Near (10^1000000000000000) ∧ Merged.Far :=
  Merged.mixed decimal_cut.2

theorem tree :
    (H1 ∧ H2 ∧ H3) ↔
      (∀ a, Reflected.failure a=false) ∧ December.Guarded (10^2320) ∧
      Merged.Near (10^1000000000000000) ∧ Merged.Far :=
  and_congr Reflected.original (and_congr December.second_iff third)

theorem finish (one : ∀ n, Reflected.failure n=false) (ordinary : December.Guarded (10^2320))
    (early : Merged.Near (10^1000000000000000)) (late : Merged.Far) :
    type_of% @OMA.S_oeis_a366724.main := by
  obtain ⟨a,b,c⟩ := tree.mpr ⟨one,ordinary,early,late⟩
  exact OMA.R_oeis_a366724_R2.main a b c

theorem exact_scope :
    ((type_of% @OMA.S_oeis_a366724.main) ∧ RemainingPrefix (10^1000000000000000)) ↔
      (∀ a, Reflected.failure a=false) ∧ December.Guarded (10^2320) ∧
        Merged.Near (10^1000000000000000) ∧ Merged.Far :=
  (Merged.exact_scope decimal_cut.1).symm.trans tree

end A366724.Magnitude

/- FinalTree -/
namespace A366724.Dec18
open Local OMA.R_oeis_a366724_R2

theorem third : H3 ↔ Merged.Near (10^4500000) ∧ Merged.Far :=
  Merged.mixed Magnitude.small_cut.2

theorem tree :
    (H1 ∧ H2 ∧ H3) ↔
      (∀ a, Reflected.failure a=false) ∧ December.Guarded (10^2320) ∧
      Merged.Near (10^4500000) ∧ Merged.Far :=
  and_congr Reflected.original (and_congr December.second_iff third)

theorem finish (one : ∀ n, Reflected.failure n=false) (ordinary : December.Guarded (10^2320))
    (early : Merged.Near (10^4500000)) (late : Merged.Far) :
    type_of% @OMA.S_oeis_a366724.main := by
  obtain ⟨a,b,c⟩ := tree.mpr ⟨one,ordinary,early,late⟩
  exact OMA.R_oeis_a366724_R2.main a b c

theorem exact_scope :
    ((type_of% @OMA.S_oeis_a366724.main) ∧ RemainingPrefix (10^4500000)) ↔
      (∀ a, Reflected.failure a=false) ∧ December.Guarded (10^2320) ∧
        Merged.Near (10^4500000) ∧ Merged.Far :=
  (Merged.exact_scope Magnitude.small_cut.1).symm.trans tree

end A366724.Dec18

/- DecimalDigits -/
namespace A366724.Magnitude
open Quant Orbit
set_option maxHeartbeats 3000000 in
set_option maxRecDepth 8000 in
theorem digit_count :
    10^3645983 < horizonFor (finalBill 168 nodes) ∧
    horizonFor (finalBill 168 nodes) < 10^3645984 := by
  decide +kernel

theorem digit_cut : CommonCut (10^3645984) :=
  lift_cut (bound_common ready) digit_count.2.le

end A366724.Magnitude

/- DecimalThird -/
namespace A366724.Magnitude
open Orbit Local OMA.R_oeis_a366724_R2

theorem beyond {v x m : ℕ} {u : ℕ → ℕ} (hv : 2 ≤ v) (hm : 1 ≤ m)
    (p : Cross.path v x m u) (after : 10^3645984 ≤ u (v+1)) :
    16*v < u (v+1) ∧ 2^(v/76) ≤ u (v+1) := by
  have low := (start_mono after).trans (as_pos (p _ le_rfl)).2.2.1
  have h := digit_cut.2 v x m u hv hm p
  exact ⟨lt_of_not_ge (fun a ↦ low.not_gt (h (Or.inl a))),
    le_of_not_gt (fun a ↦ low.not_gt (h (Or.inr a)))⟩

theorem phase_iff :
    H3 ↔ NearWindow (10^3645984) ∧ DistantPath := split digit_cut

theorem first_skip_late {t : ℕ} (ok : safe t) (bad : ¬safe (t+1))
    (late : start (10^3645984) ≤ t) :
    ∃ k, 10^3645984 ≤ k ∧ SkipData k (word t) t ∧ Early k :=
  late_failure digit_cut.1 ok bad late

theorem if_excluded (h1 : H1) (h2 : H2)
    (near : NearWindow (10^3645984)) (far : DistantPath) :
    type_of% @OMA.S_oeis_a366724.main :=
  OMA.R_oeis_a366724_R2.main h1 h2 (phase_iff.mpr ⟨near,far⟩)

end A366724.Magnitude

/- Current -/
namespace A366724.Current
open Local OMA.R_oeis_a366724_R2

theorem third : H3 ↔ Merged.Near (10^3645984) ∧ Merged.Far :=
  Merged.mixed Magnitude.digit_cut.2

theorem tree :
    (H1 ∧ H2 ∧ H3) ↔
      (∀ a, Reflected.failure a=false) ∧ December.Guarded (10^2320) ∧
      Merged.Near (10^3645984) ∧ Merged.Far :=
  and_congr Reflected.original (and_congr December.second_iff third)

theorem finish (one : ∀ n, Reflected.failure n=false) (ordinary : December.Guarded (10^2320))
    (early : Merged.Near (10^3645984)) (late : Merged.Far) :
    type_of% @OMA.S_oeis_a366724.main := by
  obtain ⟨a,b,c⟩ := tree.mpr ⟨one,ordinary,early,late⟩
  exact OMA.R_oeis_a366724_R2.main a b c

theorem exact_scope :
    ((type_of% @OMA.S_oeis_a366724.main) ∧ RemainingPrefix (10^3645984)) ↔
      (∀ a, Reflected.failure a=false) ∧ December.Guarded (10^2320) ∧
        Merged.Near (10^3645984) ∧ Merged.Far :=
  (Merged.exact_scope Magnitude.digit_cut.1).symm.trans tree

end A366724.Current
#print axioms A366724.Orbit.late_failure
#print axioms A366724.Orbit.converse_after_finite
#print axioms A366724.Mesh.simultaneous
#print axioms A366724.Mesh.exact_span
#print axioms A366724.Mesh.separate
#print axioms A366724.Mesh.Fits.divstep
#print axioms A366724.Mesh.interp
#print axioms A366724.Mesh.move
#print axioms A366724.Mesh.close_or_spread
#print axioms A366724.Mesh.detect
#print axioms A366724.Mesh.recover
#print axioms A366724.Mesh.recover_line
#print axioms A366724.Mesh.rounded
#print axioms A366724.Mesh.div_close
#print axioms A366724.Mesh.div_rect
#print axioms A366724.Mesh.two_factors
#print axioms A366724.Mesh.no_cluster
#print axioms A366724.Mesh.no_product
#print axioms A366724.Mesh.seq_fit
#print axioms A366724.Mesh.step_error
#print axioms A366724.Mesh.inverse_estimate
#print axioms A366724.Mesh.Patch.approx
#print axioms A366724.Mesh.no_patch
#print axioms A366724.Mesh.value_pos
#print axioms A366724.Mesh.realize
#check @A366724.Magnitude.common
#print axioms A366724.Magnitude.supplied
#print axioms A366724.Magnitude.quantified_path
#print axioms A366724.Magnitude.quantified_crossing
#print axioms A366724.Magnitude.common
#check @A366724.Magnitude.decimal_cut
#check @A366724.Magnitude.late_end
#print axioms A366724.Magnitude.exponent
#print axioms A366724.Magnitude.decimal
#print axioms A366724.Magnitude.decimal_cut
#print axioms A366724.Magnitude.late_end
#check @A366724.Magnitude.third_equivalence
#check @A366724.Magnitude.late_disproof
#check @A366724.Magnitude.via_paths
#print axioms A366724.Magnitude.third_equivalence
#print axioms A366724.Magnitude.late_disproof
#print axioms A366724.Magnitude.via_paths
#print axioms A366724.Mesh.short_step
#print axioms A366724.Mesh.compress
#print axioms A366724.Mesh.iterate_bound
#print axioms A366724.Mesh.global_bound
#print axioms A366724.Mesh.Patch.five
#print axioms A366724.Mesh.no_long_patch
#check @A366724.Magnitude.common5
#print axioms A366724.Magnitude.enough5
#print axioms A366724.Magnitude.Bits.total_bound
#print axioms A366724.Magnitude.bound5
#print axioms A366724.Magnitude.common5
#print axioms A366724.Mesh.shrink
#print axioms A366724.Mesh.reduce_axis
#print axioms A366724.Mesh.axes
#print axioms A366724.Mesh.extend_round
#print axioms A366724.Mesh.cap_quotient
#print axioms A366724.Mesh.small_columns
#print axioms A366724.Mesh.compressed_patch
#check @A366724.Magnitude.small_cut
#check @A366724.Magnitude.far_only
#print axioms A366724.Magnitude.ready
#print axioms A366724.Magnitude.Bits.count_bits
#print axioms A366724.Magnitude.Bits.final_total
#print axioms A366724.Magnitude.numerical
#print axioms A366724.Magnitude.small_cut
#print axioms A366724.Magnitude.far_only
#check @A366724.Magnitude.bounded_iff
#check @A366724.Magnitude.late_falsifies
#check @A366724.Magnitude.via_decimal
#print axioms A366724.Magnitude.bounded_iff
#print axioms A366724.Magnitude.late_falsifies
#print axioms A366724.Magnitude.via_decimal
#check @A366724.Magnitude.third
#check @A366724.Magnitude.tree
#check @A366724.Magnitude.finish
#check @A366724.Magnitude.exact_scope
#print axioms A366724.Magnitude.third
#print axioms A366724.Magnitude.tree
#print axioms A366724.Magnitude.finish
#print axioms A366724.Magnitude.exact_scope
#check @A366724.Dec18.third
#check @A366724.Dec18.tree
#check @A366724.Dec18.finish
#check @A366724.Dec18.exact_scope
#print axioms A366724.Dec18.third
#print axioms A366724.Dec18.tree
#print axioms A366724.Dec18.finish
#print axioms A366724.Dec18.exact_scope
#check @A366724.Magnitude.digit_cut
#print axioms A366724.Magnitude.digit_count
#print axioms A366724.Magnitude.digit_cut
#check @A366724.Magnitude.beyond
#check @A366724.Magnitude.phase_iff
#check @A366724.Magnitude.first_skip_late
#check @A366724.Magnitude.if_excluded
#print axioms A366724.Magnitude.beyond
#print axioms A366724.Magnitude.phase_iff
#print axioms A366724.Magnitude.first_skip_late
#print axioms A366724.Magnitude.if_excluded
#check @A366724.Current.third
#check @A366724.Current.tree
#check @A366724.Current.finish
#check @A366724.Current.exact_scope
#print axioms A366724.Current.third
#print axioms A366724.Current.tree
#print axioms A366724.Current.finish
#print axioms A366724.Current.exact_scope
