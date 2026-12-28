import RowanBounds
import RowanMinute

/- RowanRank -/
section
namespace A366724.Rowan.MW
open Finset 
noncomputable section

open WeierstrassCurve WeierstrassCurve.Affine
open Elm
variable {P Q : Base} {x y z t m : ℚ} {R S : W.Point}
def limit : ℕ → ℤ
  | 0 => 1000000
  | k+1 => (limit k)^4/700000000000000000

theorem growth {a : ℤ} (h : 1000000 ≤ a) : a+1 ≤ a^4/700000000000000000 := by
  rw [Int.le_ediv_iff_mul_le (by decide : (0:ℤ) < 700000000000000000)]
  obtain ⟨w,r,s⟩ := exists_nonneg_add_of_le h
  rw [← s]
  apply sub_nonneg.mp
  ring_nf
  positivity

theorem growing (k : ℕ) : 1000000+(k:ℤ) ≤ limit k := by
  induction k with
  | zero => norm_num [limit]
  | succ k ih =>
    rw [limit,Nat.cast_succ,← add_assoc]
    exact (add_le_add_left ih 1).trans (growth (by omega))

theorem earlier {u v : ℤ} {k : ℕ} (a : u^4 ≤ 700000000000000000*v)
    (b : v ≤ limit (k+1)) : u ≤ limit k := by
  have h : u^4 ≤ limit k^4 := by
    rw [limit,Int.le_ediv_iff_mul_le (by decide)] at b
    linarith only [a,b]
  have t := growing k
  by_contra! z
  exact (pow_lt_pow_left₀ z (by omega) (by decide : (4:ℕ) ≠ 0)).not_ge h


theorem base_step (u : ht R ≤ 1000000) : Code R 0 := by
  by_cases q : R=0
  · rw [q];exact empty
  obtain ⟨P,e⟩ := base_of q
  rw [num_eq e] at u
  have l : norm (P.mass-9000*P.v) (-P.v) 0=P.w^2 := by
    rw [← P.eqn]
    unfold norm Base.mass F
    ring
  have t := Rowan.only P.vp P.wp P.lower u l P.square
  have a : coord R=coord A := by
    rw [← e,first_coord,Base.X,Base.num]
    apply (div_eq_iff (by exact_mod_cast P.vp.ne')).mpr
    unfold Base.mass at t
    exact_mod_cast (show P.u=10438*P.v by omega)
  rcases same a with i|i
  · rw [i];exact oneA
  rw [i];exact oneA.neg

theorem grow {T : W.Point} {k : ℕ} (c : Code T 0) (e : R=S+S+T ∨ R=S+S-T)
    (g : Code S k) : Code R (k+1) := by
  rcases e with h|h
  · rw [h];exact c.next g
  rw [h,sub_eq_add_neg];exact c.neg.next g

theorem by_level (w : Classes) (f : Hazel.Exhausted) (k : ℕ) (R : W.Point)
    (u : ht R ≤ limit k) : Code R k := by
  induction k generalizing R with
  | zero => exact base_step u
  | succ k ih =>
    obtain ⟨T,c,S,b,e⟩ := descend w f R
    exact grow c e (ih S (earlier b u))

theorem generates (w : Classes) (f : Hazel.Exhausted) (R : W.Point) :
    ∃ i j : ℤ, R=i • A+j • B := by
  have v := growing (ht R).natAbs
  obtain ⟨i,j,_,_,e⟩ := by_level w f (ht R).natAbs R (by omega)
  exact ⟨i,j,e⟩

def digits : ℕ → ℕ
  | 0 => 8
  | n+1 => 4*digits n-18

theorem digits_min (n : ℕ) : 4^n+6 ≤ digits n := by
  induction n with
  | zero => decide
  | succ n ih =>
    rw [digits,pow_succ]
    omega

theorem earlier10 {k : ℕ} (a : ht S^4 ≤ rate*ht R)
    (b : ht R ≤ 10^digits (k+1)) : ht S ≤ 10^digits k := by
  have s : ht S^4 ≤ ((10:ℤ)^digits k)^4 := by
    apply le_trans a
    apply le_trans (mul_le_mul_of_nonneg_left b (by unfold rate;decide))
    apply le_trans (mul_le_mul_of_nonneg_right
      (show rate ≤ 10^18 by unfold rate;decide) (by positivity))
    have y : 6 ≤ digits k := (Nat.le_add_left _ _).trans (digits_min k)
    rw [← pow_add,← pow_mul,show 18+digits (k+1)=digits k*4 by rw [digits];omega]
  by_contra! z
  exact (pow_lt_pow_left₀ z (by positivity) (by decide : (4:ℕ) ≠ 0)).not_ge s

theorem raised (w : Classes) (f : Hazel.Exhausted) (k : ℕ) (R : W.Point)
    (u : ht R ≤ 10^digits k) : Code R (3+k) := by
  induction k generalizing R with
  | zero =>
    exact by_level w f 3 R (u.trans (by decide +kernel))
  | succ k ih =>
    obtain ⟨T,c,S,b,e⟩ := descend w f R
    exact grow c e (ih S (earlier10 b u))

end
end A366724.Rowan.MW
#print axioms A366724.Rowan.MW.base_step
#print axioms A366724.Rowan.MW.generates
#print axioms A366724.Rowan.MW.digits_min
#print axioms A366724.Rowan.MW.raised
end

/- RowanBright -/
section
namespace A366724.Rowan.MW
open Finset 
noncomputable section

open WeierstrassCurve WeierstrassCurve.Affine
open Elm
variable {P Q : Base} {x y z t m : ℚ} {R S : W.Point}

def D := B+B

theorem low_fold (w : Classes) (f : Hazel.Exhausted) (p : 0<coord R) :
    ∃ S : W.Point, ht S^4 ≤ rate*ht R ∧ ∃ i : ℤ, |i| < 2 ∧ R=S+S+i • A := by
  have t : R≠0 := by rintro rfl;exact lt_irrefl (0:ℚ) p
  obtain ⟨x,y,g,rfl⟩ := affine t
  rcases positive w f g p with b|b
  · obtain ⟨T,d,e⟩ := plain b
    exact ⟨T,d,0,by norm_num,by simpa using e⟩
  obtain ⟨T,d,e⟩ := turn b seats_cost.1
  rcases e with e|e
  · exact ⟨T,d,1,by norm_num,by simpa using e⟩
  exact ⟨T,d,-1,by norm_num,by simpa [sub_eq_add_neg] using e⟩

theorem right (w : Classes) (f : Hazel.Exhausted) (p : 0<coord R) (k : ℕ)
    (h : ht R ≤ 10^digits (k+1)) :
    ∃ i j : ℤ, |i| < 2^(k+5) ∧ |j| < 2^(k+5) ∧ R=i • A+j • D := by
  obtain ⟨T,e,l,u,g⟩ := low_fold w f p
  obtain ⟨i,j,a,b,v⟩ := raised w f k T (earlier10 e h)
  refine ⟨i+i+l,j,?_,?_,?_⟩
  · rw [show k+5=3+k+1+1 by omega,pow_succ,abs_lt]
    rw [abs_lt] at u a
    omega
  · exact b.trans_le (pow_le_pow_right₀ (by decide) (by omega))
  rw [g,v,D,add_zsmul,add_zsmul,zsmul_add]
  abel

def light : AddSubgroup W.Point where
  carrier := {P | P=0 ∨ 0<coord P}
  zero_mem' := Or.inl rfl
  neg_mem' := by
    rintro P (rfl|p)
    · exact Or.inl neg_zero
    exact Or.inr (by rwa [coord_neg])
  add_mem' := by
    rintro R S (rfl|a) (rfl|b)
    · exact Or.inl (zero_add _)
    · exact Or.inr (by rwa [zero_add])
    · exact Or.inr (by rwa [add_zero])
    by_cases e : coord R=coord S
    · rcases same e with rfl|rfl
      · obtain ⟨x,y,p,rfl⟩ := affine (R:=R) (by intro t;rw [t] at a;exact lt_irrefl (0:ℚ) a)
        exact Or.inr (double_pos p (twice p))
      exact Or.inl (neg_add_cancel _)
    obtain ⟨x,y,p,rfl⟩ := affine (R:=R) (by intro t;rw [t] at a;exact lt_irrefl (0:ℚ) a)
    obtain ⟨z,t,q,rfl⟩ := affine (R:=S) (by intro t;rw [t] at b;exact lt_irrefl (0:ℚ) b)
    exact Or.inr (stays p q e (.inl ⟨a,b⟩))

abbrev Bright := ↥light
def leftGen : Bright := ⟨A,Or.inr (by rw [first_coord];norm_num)⟩
def rightGen : Bright := ⟨D,Or.inr (double_pos second (twice second))⟩

theorem right_pair (w : Classes) (f : Hazel.Exhausted) {R : Bright} (p : 0<coord R) (k : ℕ)
    (h : ht R ≤ 10^digits (k+1)) :
    ∃ i j : ℤ, |i| < 2^(k+5) ∧ |j| < 2^(k+5) ∧ R=i • leftGen+j • rightGen := by
  obtain ⟨i,j,a,b,v⟩ := right w f p k h
  exact ⟨i,j,a,b,Subtype.ext (by rw [AddSubgroup.coe_add,AddSubgroup.coe_zsmul,AddSubgroup.coe_zsmul];exact v)⟩

end
end A366724.Rowan.MW
#print axioms A366724.Rowan.MW.low_fold
#print axioms A366724.Rowan.MW.right
#print axioms A366724.Rowan.MW.light
#print axioms A366724.Rowan.MW.right_pair
end
