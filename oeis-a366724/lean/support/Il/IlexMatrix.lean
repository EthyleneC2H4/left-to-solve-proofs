import IlexSteps

/- IlexGrid -/
section
namespace A366724.Ilex
open Finset Polynomial
noncomputable section

variable {K R : Type} [CommRing K] [CommRing R] {a n i j k p m r : ℕ}
variable {c : ℕ → K} {d x y : K} {w : Bool}

def price (w : Bool) (a n i : ℕ) :=
  if w then (n-i)*term a n i else term a n i

def form (w : Bool) (a n : ℕ) (x y : K) :=
  ∑ i ∈ range (n+1), (price w a n i:K)*(x^i*y^(n-i))

def extra (w : Bool) (x y : K) :=
  if w then -(2:K)*(y*(x-y)) else (x-y)^2

def grid (p m : ℕ) (w : Bool) (c : ℕ → K) (d x y : K) :=
  (∑ j ∈ range m, ∑ i ∈ range (p*m-p*j),
    c (i+p*j)*(form w (3*m+1) i x y*form false (3*m) j x y)) + d*extra w x y

theorem form_map (h : K →+* R) :
    h (form w a n x y)=form w a n (h x) (h y) := by
  simp only [form,map_sum,map_mul,map_natCast,map_pow]

theorem grid_map (h : K →+* R) :
    h (grid p m w c d x y)=grid p m w (h ∘ c) (h d) (h x) (h y) := by
  cases w <;> simp only [grid,map_sum,map_mul,map_add,map_sub,map_pow,map_neg,
    form_map,Function.comp_apply,extra,Bool.false_eq_true,if_false,if_true,map_ofNat]

theorem price_zero (u : a < i ∨ a < n-i) (w : Bool) : price w a n i=0 := by
  rcases u with v|v <;> simp [price,term,Nat.choose_eq_zero_of_lt v]

abbrev Plane (R : Type) [CommRing R] := MvPolynomial Bool R
def bivar (a n : ℕ) (w : Bool) : Plane K :=
  form w a n (MvPolynomial.X true) (MvPolynomial.X false)

def fieldGrid (p m : ℕ) (w : Bool) (c : ℕ → K) (d : K) : Plane K :=
  grid p m w (MvPolynomial.C ∘ c) (MvPolynomial.C d) (MvPolynomial.X true) (MvPolynomial.X false)

theorem form_deg [Nontrivial K] (a n : ℕ) (w v : Bool) :
    MvPolynomial.degreeOf v (bivar (K:=K) a n w) ≤ min a n := by
  apply (MvPolynomial.degreeOf_sum_le v _ _).trans
  apply Finset.sup_le
  intro i s
  have l := mem_range.mp s
  by_cases t : a < i ∨ a < n-i
  · simp only [price_zero t,Nat.cast_zero,zero_mul,MvPolynomial.degreeOf_zero,Nat.zero_le]
  rw [show (price w a n i:Plane K)=MvPolynomial.C (price w a n i:K) by simp]
  apply (MvPolynomial.degreeOf_C_mul_le _ _ _).trans
  apply (MvPolynomial.degreeOf_mul_le _ _ _).trans
  apply (Nat.add_le_add (MvPolynomial.degreeOf_pow_le _ _ _)
    (MvPolynomial.degreeOf_pow_le _ _ _)).trans
  cases v <;> simp only [MvPolynomial.degreeOf_X,Bool.true_eq_false,Bool.false_eq_true,
    if_false,if_true,mul_one,mul_zero] <;> omega

end
end A366724.Ilex
#print axioms A366724.Ilex.form_map
#print axioms A366724.Ilex.grid_map
#print axioms A366724.Ilex.price_zero
#print axioms A366724.Ilex.form_deg
end

/- IlexExtend -/
section
namespace A366724.Ilex
open Finset Polynomial
noncomputable section

variable {K R : Type} [CommRing K] [CommRing R] {a n i j k p m r : ℕ}
variable {c : ℕ → K} {d x y : K} {w : Bool}

theorem extra_deg [Nontrivial K] (w v : Bool) :
    MvPolynomial.degreeOf v
      (extra w (MvPolynomial.X true : Plane K) (MvPolynomial.X false)) ≤ 2 := by
  have x : MvPolynomial.degreeOf v (MvPolynomial.X true : Plane K) ≤ 1 := by
    rw [MvPolynomial.degreeOf_X];split <;> decide
  have y : MvPolynomial.degreeOf v (MvPolynomial.X false : Plane K) ≤ 1 := by
    rw [MvPolynomial.degreeOf_X];split <;> decide
  have l := (MvPolynomial.degreeOf_sub_le _ _ _).trans (max_le x y)
  cases w
  · exact (MvPolynomial.degreeOf_pow_le v _ 2).trans (by omega)
  change MvPolynomial.degreeOf v (-(2:Plane K)*_) ≤ 2
  rw [show -(2:Plane K)=MvPolynomial.C (-2:K) by rw [map_neg,map_ofNat]]
  exact (MvPolynomial.degreeOf_C_mul_le _ _ _).trans
    ((MvPolynomial.degreeOf_mul_le _ _ _).trans (Nat.add_le_add y l))

theorem grid_deg [Nontrivial K] (v : Bool) (l : 1 ≤ m) :
    MvPolynomial.degreeOf v (fieldGrid p m w c d) ≤ 4*m := by
  apply (MvPolynomial.degreeOf_add_le _ _ _).trans
  apply max_le
  · apply (MvPolynomial.degreeOf_sum_le v _ _).trans
    apply Finset.sup_le
    intro j s
    apply (MvPolynomial.degreeOf_sum_le v _ _).trans
    apply Finset.sup_le
    intro i _
    apply (MvPolynomial.degreeOf_C_mul_le _ _ _).trans
    apply (MvPolynomial.degreeOf_mul_le _ _ _).trans
    exact (Nat.add_le_add (form_deg (3*m+1) i w v) (form_deg (3*m) j false v)).trans
      (by have := mem_range.mp s;omega)
  exact (MvPolynomial.degreeOf_C_mul_le _ _ _).trans ((extra_deg w v).trans (by omega))

def subs (x y : K) : Bool → K := fun b ↦ if b then x else y

theorem push_grid (ρ : K →+* R) (x y : R) :
    MvPolynomial.eval₂Hom ρ (subs x y) (fieldGrid p m w c d)=
    grid p m w (ρ ∘ c) (ρ d) x y := by
  rw [fieldGrid,grid_map]
  simp [Function.comp_def,subs]

theorem extend [Fact p.Prime] (e : p=4*m+1) {c : ℕ → ZMod p} {d : ZMod p}
    (t : ∀ x y, grid p m w c d x y=0) (ρ : ZMod p →+* R) (x y : R) :
    grid p m w (ρ ∘ c) (ρ d) x y=0 := by
  have h : fieldGrid p m w c d=0 := by
    apply MvPolynomial.eq_zero_of_eval_eq_zero
    · intro v
      rw [fieldGrid,grid_map]
      simpa [Function.comp_def] using t (v true) (v false)
    rw [ZMod.card,MvPolynomial.mem_restrictDegree]
    intro s l v
    exact (MvPolynomial.degreeOf_le_iff.mp (grid_deg (p:=p) (c:=c) (d:=d) (w:=w)
      v (prime_size e)) s l).trans (by omega)
  rw [← push_grid,h,map_zero]

end
end A366724.Ilex
#print axioms A366724.Ilex.extra_deg
#print axioms A366724.Ilex.grid_deg
#print axioms A366724.Ilex.push_grid
#print axioms A366724.Ilex.extend
end

/- IlexHomo -/
section
namespace A366724.Ilex
open Finset Polynomial
noncomputable section

variable {K R : Type} [CommRing K] [CommRing R] {a n i j k p m r : ℕ}
variable {c : ℕ → K} {d x y : K} {w : Bool}

def base (K : Type) [CommRing K] (w : Bool) (a n : ℕ) : K[X] :=
  if w then Y (n:K) (gen K a n) else gen K a n

def plusTerm (w : Bool) (d : K) : K[X] :=
  if w then Y (2:K) (C d*(X-1)^2) else C d*(X-1)^2

theorem base_sum (n a : ℕ) (w : Bool) :
    base K w a n=∑ i ∈ range (n+1), C (price w a n i:K)*X^i := by
  cases w
  · rfl
  rw [base,if_pos rfl]
  ext i
  rw [y_coeff,gen_coeff,finsetSum_coeff]
  simp only [coeff_C_mul_X_pow,Finset.sum_ite_eq,mem_range,Nat.lt_succ_iff]
  by_cases h : i ≤ n
  · simp [price,h,Nat.cast_sub h]
  simp [h]

theorem form_front (n a : ℕ) (w : Bool) :
    form w a n (C (X:K[X])*X) X=C (base K w a n)*X^n := by
  rw [form,base_sum,map_sum,Finset.sum_mul]
  apply Finset.sum_congr rfl
  intro i h
  have i₀ : i≤n := Nat.le_of_lt_succ (mem_range.mp h)
  rw [map_mul,map_pow,map_natCast,mul_pow,mul_assoc,← pow_add,
    Nat.add_sub_of_le i₀,map_natCast,mul_assoc]

theorem extra_front (w : Bool) (d : K) :
    (C (C d))*extra w (C (X:K[X])*X) X=C (plusTerm w d)*X^2 := by
  cases w <;> simp only [plusTerm,extra,if_true,Bool.false_eq_true,if_false,Y,
    derivative_mul,derivative_C,derivative_pow,derivative_X,
    derivative_one,map_mul,map_add,map_zero,map_ofNat,map_pow,map_sub,map_one,
    Nat.cast_ofNat,show 2-1=1 by decide] <;> ring

end
end A366724.Ilex
#print axioms A366724.Ilex.base_sum
#print axioms A366724.Ilex.form_front
#print axioms A366724.Ilex.extra_front
end

/- IlexExtract -/
section
namespace A366724.Ilex
open Finset Polynomial
noncomputable section

variable {p m a n i j k q u v b : ℕ} [hp : Fact p.Prime]
variable {c : ℕ → ZMod p} {d : ZMod p}
variable {w : Bool}

def flag {K : Type} [CommRing K] (w : Bool) (r : K) (f : K[X]) := if w then Y r f else f

theorem through (a : ZMod p) :
    flag w a (C d*gen (ZMod p) m i)=
      C d*flag w a (gen (ZMod p) m i) := by
  cases w
  · rfl
  simp only [flag,if_true,Y,derivative_mul,derivative_C]
  ring

def matrixTerm (m i j : ℕ) (w : Bool) (c : ℕ → ZMod p) : (ZMod p)[X][X] :=
  C (C (c (i+p*j)))*
    (form w (3*m+1) i (C (X:(ZMod p)[X])*X) X*form false (3*m) j (C (X:(ZMod p)[X])*X) X)

theorem extractTerm (m i j q : ℕ) (w : Bool) (c : ℕ → ZMod p) :
    (matrixTerm m i j w c).coeff q=if q=i+j then
      (C (c (i+p*j))*base (ZMod p) w (3*m+1) i)*gen (ZMod p) (3*m) j else 0 := by
  rw [matrixTerm,form_front,form_front]
  conv_lhs =>
    arg 1
    rw [mul_mul_mul_comm,← pow_add,← mul_assoc,← map_mul,← map_mul]
  rw [coeff_C_mul_X_pow]
  simp only [base,Bool.false_eq_true,if_false,mul_assoc]

theorem extractSum (t : ∀ l, p*m ≤ l → c l=0) (j q : ℕ) (w : Bool) :
    (∑ i ∈ range (p*m-p*j), matrixTerm m i j w c).coeff q=
    flag w ((q:ZMod p)-j) (part m q c j)*gen (ZMod p) (3*m) j := by
  rw [finsetSum_coeff]
  by_cases l : j ≤ q
  · rw [Finset.sum_eq_single (q-j)]
    · rw [extractTerm,if_pos (by omega : q=q-j+j),part,if_pos l,through]
      rw [show base (ZMod p) w (3*m+1) (q-j)=
        flag w ((q:ZMod p)-j) (gen (ZMod p) (3*m+1) (q-j)) by
          unfold base flag;rw [Nat.cast_sub l]]
    · intro i _ s
      rw [extractTerm,if_neg (by omega : q≠i+j)]
    intro s
    rw [mem_range] at s
    rw [extractTerm,t (q-j+p*j) (by omega),map_zero,zero_mul,zero_mul,ite_self]
  rw [part,if_neg l,show flag w ((q:ZMod p)-j) 0=0 by cases w <;> simp [flag,Y],zero_mul]
  exact Finset.sum_eq_zero (fun i _ ↦ by rw [extractTerm,if_neg (by omega : q≠i+j)])

theorem extra_coeff (w : Bool) (d : ZMod p) (q : ℕ) :
    (C (C d)*extra w (C (X:(ZMod p)[X])*X) X).coeff q=flag w (q:ZMod p) (cut q d) := by
  rw [extra_front,coeff_C_mul_X_pow,cut]
  by_cases h : q=2
  · subst q
    simp [plusTerm,flag]
  cases w <;> simp [flag,h,Y]

end
end A366724.Ilex
#print axioms A366724.Ilex.through
#print axioms A366724.Ilex.extractTerm
#print axioms A366724.Ilex.extractSum
#print axioms A366724.Ilex.extra_coeff
end

/- IlexDiagonal -/
section
namespace A366724.Ilex
open Finset Polynomial
noncomputable section

variable {p m a n i j k q u v b : ℕ} [hp : Fact p.Prime]
variable {c : ℕ → ZMod p} {d : ZMod p}
variable {w : Bool}

theorem grid_coefficient (e : p=4*m+1) (t : ∀ i, p*m ≤ i → c i=0)
    (u : ∀ x y, grid p m w c d x y=0) (q : ℕ) :
    (∑ j ∈ range m, flag w ((q:ZMod p)-j) (part m q c j)*gen (ZMod p) (3*m) j) +
       flag w (q:ZMod p) (cut q d) = 0 := by
  let ρ : ZMod p →+* (ZMod p)[X][X] := C.comp C
  have h := extend e u ρ (C X*X) X
  change (∑ j ∈ range m, ∑ i ∈ range (p*m-p*j), matrixTerm m i j w c) +
    C (C d)*extra w (C (X:(ZMod p)[X])*X) X=0 at h
  have i := congrArg (fun z : (ZMod p)[X][X] ↦ z.coeff q) h
  simp only [finsetSum_coeff (range m),coeff_add,extra_coeff,coeff_zero,extractSum t] at i
  exact i

theorem flat (e : p=4*m+1) (t : ∀ i, p*m ≤ i → c i=0)
    (u : ∀ w x y, grid p m w c d x y=0) : Flat m c d := by
  intro q
  have z : columns (part m q c) m (3*m) 0+cut q d=0 := grid_coefficient e t (u false) q
  have a : lower (part m q c) m (3*m) (q:ZMod p) 0+Y (q:ZMod p) (cut q d)=0 :=
    grid_coefficient e t (u true) q
  refine ⟨z,?_⟩
  have i := partition (part m q c) m (3*m) 0 (q:ZMod p)
  rw [Nat.cast_zero,sub_zero,eq_neg_of_add_eq_zero_left z] at i
  have l (x : ZMod p) (g : (ZMod p)[X]) : Y x (-g)= -Y x g := by
    unfold Y;rw [map_neg];ring
  rw [l] at i
  linear_combination -i-a

theorem grid_free (e : p=4*m+1) (t : ∀ i, p*m ≤ i → c i=0)
    (u : ∀ w x y, grid p m w c d x y=0) :
    d=0 ∧ ∀ i < p*m, c i=0 := separate e (flat e t u)

end
end A366724.Ilex
#print axioms A366724.Ilex.grid_coefficient
#print axioms A366724.Ilex.flat
#print axioms A366724.Ilex.grid_free
end
