import IlexVanish

/- IlexStrip -/
section
namespace A366724.Ilex
open Finset Polynomial
noncomputable section

variable {p m a n i j k q u v b : ℕ} [hp : Fact p.Prime]
variable {c : ℕ → ZMod p} {d : ZMod p}

def part (m q : ℕ) (c : ℕ → ZMod p) (j : ℕ) : (ZMod p)[X] :=
  if j ≤ q then C (c (q-j+p*j)) * gen (ZMod p) (3*m+1) (q-j) else 0

def cut (q : ℕ) (d : ZMod p) : (ZMod p)[X] :=
  if q=2 then C d*(X-1)^2 else 0

def Flat (m : ℕ) (c : ℕ → ZMod p) (d : ZMod p) : Prop :=
  ∀ q : ℕ, columns (part m q c) m (3*m) 0 + cut q d=0 ∧
    upper (part m q c) m (3*m) 0=0

theorem eqn_zero {K : Type} [CommRing K] (a b : K) : Equation a b 0 := by
  simp [Equation,Y]

theorem eqn_const {K : Type} [CommRing K] {a b : K} {f : K[X]}
    (u : Equation a b f) (c : K) : Equation a b (C c*f) := by
  have e : Y b (C c*f)=C c*(Y b f) := by
    rw [Y,Y,derivative_mul,derivative_C]
    ring
  rw [Equation,e,derivative_mul,derivative_C,derivative_mul,derivative_C]
  unfold Equation at u
  linear_combination C c*u

theorem prime_size (e : p=4*m+1) : 1 ≤ m := by
  have := hp.out.two_le
  omega

theorem regular (e : p=4*m+1) (c : ℕ → ZMod p)
    (l : q < p → ∀ j < m, (X-1)^(2*m+2) ∣ part m q c j) :
    Rows p m q (part m q c) := by
  refine ⟨?_,?_,?_,l⟩
  · intro j _
    unfold part;split
    · rename_i v
      have h := satisfies (K:=ZMod p) (3*m+1) (q-j)
      rw [Nat.cast_sub v] at h
      exact eqn_const h _
    exact eqn_zero _ _
  · intro j _
    unfold part;split
    · exact (natDegree_C_mul_le _ _).trans (size _ _)
    simp
  intro j t
  unfold part;split
  · exact dvd_mul_of_dvd_right
      ((pow_dvd_pow _ (show q+1-p ≤ (q-j)-(3*m+1) by omega)).trans (initial _ _)) _
  exact dvd_zero _

theorem vanish (e : p=4*m+1) (h : Flat m c d) (k : 2 < q)
    (l : q < p → ∀ j < m, (X-1)^(2*m+2) ∣ part m q c j) :
    ∀ j < m, part m q c j=0 := by
  obtain ⟨a,b⟩ := h q
  rw [cut,if_neg (by omega : q≠2),add_zero] at a
  exact independent e (regular e c l) a b

theorem eliminate (e : p=4*m+1) (h : Flat m c d)
    (z : 1 ≤ j) (v : j < m) (k : i ≤ 2*m+1) :
    c (i+p*j)=0 := by
  have u := prime_size e
  let q := (p+i)+(j-1)
  have a : p ≤ q := by unfold q;omega
  have t := vanish e h (show 2 < q by omega) (by intro f;omega) (j-1) (by omega)
  rw [part,if_pos (by omega : j-1 ≤ q),show q-(j-1)=p+i by unfold q;omega,
    show p+i+p*(j-1)=i+p*j by rw [Nat.mul_sub, Nat.mul_one];have := Nat.le_mul_of_pos_right p z;omega] at t
  have g := gen_ne (show 3*m+1 < p by omega) (show p+i ≤ 2*(3*m+1) by omega)
  exact C_eq_zero.mp ((mul_eq_zero.mp t).resolve_right g)

end
end A366724.Ilex
#print axioms A366724.Ilex.eqn_const
#print axioms A366724.Ilex.prime_size
#print axioms A366724.Ilex.regular
#print axioms A366724.Ilex.vanish
#print axioms A366724.Ilex.eliminate
end

/- IlexSeparation -/
section
namespace A366724.Ilex
open Finset Polynomial
noncomputable section

variable {p m a n i j k q u v b : ℕ} [hp : Fact p.Prime]
variable {c : ℕ → ZMod p} {d : ZMod p}

theorem special (e : p=4*m+1) : eval 1 (gen (ZMod p) (3*m+1) 2)≠0 := by
  have u := prime_size e
  rw [at_one]
  intro t
  have f := choose_step (K:=ZMod p) (2*(3*m+1)) 1
  rw [Nat.choose_one_right,show 1+1=2 by decide,t,zero_mul] at f
  have i : ((2*(3*m+1):ℕ):ZMod p)=((2*m+1:ℕ):ZMod p) := by
    rw [show 2*(3*m+1)=p+(2*m+1) by omega,Nat.cast_add,CharP.cast_eq_zero _ p,zero_add]
  rw [i,show ((2*m+1:ℕ):ZMod p)-↑(1:ℕ)=((2*m:ℕ):ZMod p) by push_cast;ring] at f
  exact mul_ne_zero (cast_ne (by omega) (show 2*m+1 < p by omega))
    (cast_ne (by omega) (show 2*m < p by omega)) f.symm

theorem bottom (e : p=4*m+1) (h : Flat m c d) (a : q ≤ 2*m+1) :
    C (c q)*gen (ZMod p) (3*m+1) q+cut q d=0 := by
  have u := prime_size e
  have t := (h q).1
  unfold columns at t
  rw [Finset.sum_eq_single_of_mem 0 (mem_range.mpr u)] at t
  · have l : gen (ZMod p) (3*m) 0=1 := by simp [gen,term]
    simpa only [part,if_pos (Nat.zero_le _),Nat.sub_zero,mul_zero,add_zero,diff_zero,l,mul_one] using t
  intro j r y
  rw [part]
  split
  · rw [eliminate e h (by omega : 1 ≤ j) (mem_range.mp r) (show q-j ≤ 2*m+1 by omega),
      map_zero,zero_mul,zero_mul]
  rw [zero_mul]

theorem dist_zero (e : p=4*m+1) (h : Flat m c d) : d=0 := by
  have u := prime_size e
  have t := bottom e h (show 2 ≤ 2*m+1 by omega)
  rw [cut,if_pos rfl] at t
  have z := congrArg (eval (1:ZMod p)) t
  simp at z
  have i : c 2=0 := z.resolve_right (special e)
  rw [i,map_zero,zero_mul,zero_add] at t
  exact C_eq_zero.mp ((mul_eq_zero.mp t).resolve_right (pow_ne_zero 2 disc_ne))

theorem thick (e : p=4*m+1) (h : Flat m c d) (a : 2*m+2 ≤ q) :
    ∀ j < m, part m q c j=0 := by
  have u := prime_size e
  apply vanish e h (by omega)
  intro y j b
  unfold part;split
  · by_cases w : q-j ≤ 2*m+1
    · rw [eliminate e h (by omega : 1 ≤ j) b w,map_zero,zero_mul]
      exact dvd_zero _
    exact dvd_mul_of_dvd_right (big_zero e (by omega) (by omega)) _
  exact dvd_zero _

theorem line_zero (e : p=4*m+1) (h : Flat m c d)
    (l : i < p) (v : j < m) : c (i+p*j)=0 := by
  have u := prime_size e
  have g := gen_ne (show 3*m+1 < p by omega) (show i ≤ 2*(3*m+1) by omega)
  by_cases b : i+j ≤ 2*m+1
  · by_cases z : j=0
    · subst j
      have t := bottom e h (show i ≤ 2*m+1 by omega)
      rw [cut,dist_zero e h,map_zero,zero_mul,ite_self,add_zero] at t
      rw [mul_zero,add_zero]
      exact C_eq_zero.mp ((mul_eq_zero.mp t).resolve_right g)
    exact eliminate e h (by omega) v (by omega)
  have r := thick e h (show 2*m+2 ≤ i+j by omega) j v
  rw [part,if_pos (by omega : j ≤ i+j),Nat.add_sub_cancel] at r
  exact C_eq_zero.mp ((mul_eq_zero.mp r).resolve_right g)

theorem separate (e : p=4*m+1) (h : Flat m c d) :
    d=0 ∧ ∀ i < p*m, c i=0 := by
  refine ⟨dist_zero e h,?_⟩
  intro i g
  have t := line_zero e h (Nat.mod_lt i hp.out.pos) ((Nat.div_lt_iff_lt_mul hp.out.pos).mpr (by rw [Nat.mul_comm];exact g : i < m*p))
  rwa [Nat.mod_add_div] at t

end
end A366724.Ilex
#print axioms A366724.Ilex.special
#print axioms A366724.Ilex.bottom
#print axioms A366724.Ilex.dist_zero
#print axioms A366724.Ilex.thick
#print axioms A366724.Ilex.line_zero
#print axioms A366724.Ilex.separate
end
