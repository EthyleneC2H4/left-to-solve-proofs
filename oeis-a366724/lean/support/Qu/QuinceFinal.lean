import QuinceCore

/- QuinceCost -/
section
namespace A366724.Quince
open Finset 
noncomputable section

variable {s t : Poly} {p : Term} {c : Term → ℤ} {e : Term → ℕ}
variable {n b w m i k : ℕ} {B d j x y u v : ℤ}

variable {a f r : Poly} {z : ℤ}
variable {l h : ℕ} {A X Y Z T L C : ℤ}

def total (s : Poly) := s.foldr (fun p j ↦ max (p.1+p.2.1) j) 0
def excess (s : Poly) :=
  s.foldr (fun p j ↦ max (p.1+(p.2.1-2)) j) 0

theorem add_term (p : Term) (s : Poly) :
    eval (p::s) d j=coeff p*(d^p.1*j^p.2.1)+eval s d j := by simp [eval]
theorem add_mass (p : Term) (s : Poly) :
    cost (p::s)=|coeff p|+cost s := by simp [cost,mass]

theorem value_bound (b : 0<j) (a : j≤d) (q : total s ≤ n) :
    |eval s d j| ≤ cost s*d^n := by
  have i : 1≤d := by omega
  induction s with
  | nil => simp [eval,cost,mass]
  | cons p s ih =>
    rw [show total (p::s)=max (p.1+p.2.1) (total s) by simp [total]] at q
    obtain ⟨y,g⟩ := max_le_iff.mp q
    have t : d^p.1*j^p.2.1 ≤ d^n :=
      calc
        _ ≤ d^p.1*d^p.2.1 := by gcongr
        _ ≤ d^n := by rw [← pow_add];exact pow_le_pow_right₀ i y
    rw [add_term,add_mass,add_mul]
    apply (abs_add_le _ _).trans
    rw [abs_mul,abs_of_nonneg (show 0≤d^p.1*j^p.2.1 by positivity)]
    exact add_le_add (mul_le_mul_of_nonneg_left t (abs_nonneg _)) (ih g)

theorem tail_bound (b : 0<j) (a : j≤d) (q : excess s ≤ n) :
    |eval s d j| ≤ cost s*(d^n*j^2) := by
  have i : 1≤d := by omega
  induction s with
  | nil => simp [eval,cost,mass]
  | cons p s ih =>
    rw [show excess (p::s)=max (p.1+(p.2.1-2)) (excess s) by simp [excess]] at q
    obtain ⟨y,g⟩ := max_le_iff.mp q
    have t : d^p.1*j^p.2.1 ≤ d^n*j^2 :=
      calc
        _ ≤ d^p.1*(j^(p.2.1-2)*j^2) := by
          rw [← pow_add]
          gcongr;omega
        _ ≤ d^p.1*(d^(p.2.1-2)*j^2) := by gcongr
        _ ≤ d^n*j^2 := by rw [← mul_assoc,← pow_add];gcongr
    rw [add_term,add_mass,add_mul]
    apply (abs_add_le _ _).trans
    rw [abs_mul,abs_of_nonneg (show 0≤d^p.1*j^p.2.1 by positivity)]
    exact add_le_add (mul_le_mul_of_nonneg_left t (abs_nonneg _)) (ih g)

end
end A366724.Quince
#print axioms A366724.Quince.value_bound
#print axioms A366724.Quince.tail_bound
end

/- QuinceFront -/
section
namespace A366724.Quince
open Finset 
noncomputable section

variable {a f r : Poly} {k q : ℕ}
variable {d j A X Y Z L C z : ℤ}

def head (k q : ℕ) (A : ℤ) (a : Poly) : Poly := (k+q+2,0,A)::a

def tail (k q : ℕ) (X Y Z : ℤ) (r : Poly) : Poly :=
  (k+q+1,1,X)::(q+2,k+1,Y)::(q+1,k+2,Z)::r

def good (k q : ℕ) (A X Y Z L C : ℤ) (a r : Poly) :=
  1≤L ∧ 0<A ∧ ((0<X ∧ 0<Y) ∨ (X<0 ∧ Y<0)) ∧
  total a≤k+q+1 ∧ excess r≤k+q ∧
  2*cost a ≤ A*L ∧ 2*cost r ≤ |X| * L ∧ 2*|Z| ≤ |Y| * L ∧
  16*|X| ≤ A*L ∧ 8*|Y| ≤ A*C

instance : Decidable (good k q A X Y Z L C a r) := by unfold good;infer_instance

theorem high (u : 0<j) (w : L*j<d) (g : good k q A X Y Z L C a r) :
    1 ≤ eval (head k q A a) d j ∧ A*d^(k+q+2) ≤ 2*eval (head k q A a) d j := by
  obtain ⟨l,p,_,t,_,f,_⟩ := g
  have b := le_mul_of_one_le_right (show 0≤L by omega) (show 1≤j by omega)
  have i : 0<d := by omega
  have h : j≤d := (le_mul_of_one_le_left u.le l).trans w.le
  have m := (value_bound u h t)
  have z : 2*cost a ≤ A*d := f.trans (mul_le_mul_of_nonneg_left (by omega : L≤d) p.le)
  have e : A*d^(k+q+2) ≤ 2*eval (head k q A a) d j := by
    rw [head,add_term,coeff,pow_zero,mul_one,pow_succ]
    linarith only [(abs_le.mp m).1,mul_le_mul_of_nonneg_right z
      (show 0≤d^(k+q+1) by positivity)]
  have : 0<A*d^(k+q+2) := by positivity
  exact ⟨by omega,e⟩

theorem two_main {x y : ℤ} (h : 0<X ∧ 0<Y ∨ X<0 ∧ Y<0) (p : 0<x) (q : 0<y) :
    0 < |X*x+Y*y| ∧ |X*x+Y*y|=|X| * x+|Y| * y := by
  rcases h with ⟨a,b⟩|⟨a,b⟩
  · rw [abs_of_pos a,abs_of_pos b,abs_of_pos (show 0<X*x+Y*y by positivity)]
    exact ⟨by positivity,rfl⟩
  have e := add_neg (mul_neg_of_neg_of_pos a p) (mul_neg_of_neg_of_pos b q)
  rw [abs_of_neg a,abs_of_neg b,abs_of_neg e]
  exact ⟨neg_pos.mpr e,by ring⟩

end
end A366724.Quince
#print axioms A366724.Quince.high
#print axioms A366724.Quince.two_main
end

/- QuinceCompare -/
section
namespace A366724.Quince
open Finset 
noncomputable section

variable {a f r : Poly} {k q : ℕ}
variable {d j A X Y Z L C z : ℤ}

theorem stable {x y u v : ℤ} (i : 0 < |x+y|) (l : 2*|u|+2*|v| ≤ |x+y|) :
    x+y+(u+v)≠0 ∧ |x+y+(u+v)| ≤ 2*|x+y| := by
  have h := abs_add_le u v
  constructor
  · intro s
    have z := congrArg abs (show x+y= -(u+v) by omega)
    rw [abs_neg] at z
    omega
  have := abs_add_le (x+y) (u+v)
  omega

theorem boundR (u : 0<j) (w : L*j<d) (b : 1≤L) (q₀ : excess r≤k+q)
    (f : 2*cost r ≤ |X| * L) : 2*|eval r d j| ≤ |X| * (d^(k+q+1)*j) := by
  have i : j≤d := (le_mul_of_one_le_left u.le b).trans w.le
  have d₀ := u.trans_le i
  have s := tail_bound u i q₀
  have h : 2*cost r*j ≤ |X| * d :=
    (mul_le_mul_of_nonneg_right f u.le).trans
      (by rw [mul_assoc];exact mul_le_mul_of_nonneg_left w.le (abs_nonneg _))
  rw [pow_succ]
  linarith only [s,mul_le_mul_of_nonneg_right h (show 0≤d^(k+q)*j by positivity)]

theorem boundZ (k q : ℕ) (u : 0<j) (w : L*j<d) (b : 1≤L)
    (f : 2*|Z| ≤ |Y| * L) :
    2*|Z*(d^(q+1)*j^(k+2))| ≤ |Y| * (d^(q+2)*j^(k+1)) := by
  have i : j≤d := (le_mul_of_one_le_left u.le b).trans w.le
  have d₀ := u.trans_le i
  have h : 2*|Z| * j ≤ |Y| * d :=
    (mul_le_mul_of_nonneg_right f u.le).trans
      (by rw [mul_assoc];exact mul_le_mul_of_nonneg_left w.le (abs_nonneg _))
  rw [abs_mul,abs_of_pos (show 0<d^(q+1)*j^(k+2) by positivity),
    pow_succ d (q+1),pow_succ j (k+1)]
  linarith only [mul_le_mul_of_nonneg_right h (show 0≤d^(q+1)*j^(k+1) by positivity)]

theorem bounded (u : 0<j) (w : L*j<d) (g : good k q A X Y Z L C a r) :
    eval (tail k q X Y Z r) d j≠0 ∧ |eval (tail k q X Y Z r) d j| ≤
      2*(|X| * (d^(k+q+1)*j)+|Y| * (d^(q+2)*j^(k+1))) := by
  obtain ⟨l,_,s,_,t,_,f,h,_⟩ := g
  have i : j≤d := (le_mul_of_one_le_left u.le l).trans w.le
  have d₀ := u.trans_le i
  obtain ⟨x,z⟩ := two_main s (show 0<d^(k+q+1)*j by positivity)
    (show 0<d^(q+2)*j^(k+1) by positivity)
  have y := add_le_add (boundZ k q u w l h) (boundR u w l t f)
  rw [tail,add_term,add_term,add_term,coeff,coeff,coeff,pow_one,
    ← add_assoc (X*_) (Y*_)]
  rw [← z]
  exact stable x (y.trans_eq ((add_comm _ _).trans z.symm))

end
end A366724.Quince
#print axioms A366724.Quince.stable
#print axioms A366724.Quince.boundR
#print axioms A366724.Quince.boundZ
#print axioms A366724.Quince.bounded
end

/- QuinceStep -/
section
namespace A366724.Quince
open Finset 
noncomputable section

variable {a f r : Poly} {k q : ℕ}
variable {d j A X Y Z L C z : ℤ}

theorem step {B : ℤ} {n : ℕ}
    (g : good k q A X Y Z L C a r)
    (h : exactAt (head k q A a) f (tail k q X Y Z r) B n)
    (p : 0<j) (v : eval curve d j= -729*z^2) (w : L*j<d) :
    d^k ≤ C*j^(k+1) := by
  obtain ⟨a₀,a₁⟩ := high p w g
  obtain ⟨r₀,r₁⟩ := bounded p w g
  have e := certified h v
  have y := Sable.square_sep' (y:=eval f d j*z) a₀
    (fun t ↦ r₀ (by rw [← e, t, sub_self]))
  rw [e] at y
  obtain ⟨l,i,_,_,_,_,_,_,u,t⟩ := g
  have x : 0<d := lt_trans (by positivity : 0<L*j) w
  have b : 16*|X| * j ≤ A*d :=
    (mul_le_mul_of_nonneg_right u p.le).trans
      (by rw [mul_assoc];exact mul_le_mul_of_nonneg_left w.le i.le)
  have f₀ := mul_le_mul_of_nonneg_right b (show 0≤d^(k+q+1) by positivity)
  have g₀ := mul_le_mul_of_nonneg_right t (show 0≤d^(q+2)*j^(k+1) by positivity)
  apply le_of_mul_le_mul_left _ (show 0<A*d^(q+2) by positivity)
  rw [pow_succ d (k+q+1)] at a₁
  rw [show d^(k+q+1)=d^(k+q)*d by rw [pow_succ],pow_add] at a₁ r₁ f₀
  rw [pow_add d q 2] at g₀ r₁ ⊢
  linarith only [y,r₁,a₁,f₀,g₀,show 0 < A*d^k*d^q*d^2 by positivity]

def forced (k : ℕ) (L C : ℤ) : Prop :=
  ∀ d j z : ℤ, 0<j → eval curve d j= -729*z^2 → L*j<d → d^k ≤ C*j^(k+1)

theorem get {B : ℤ} {n : ℕ} (g : good k q A X Y Z L C a r)
    (h : exactAt (head k q A a) f (tail k q X Y Z r) B n) :
    forced k L C := fun _ _ _ p v w ↦ step g h p v w

end
end A366724.Quince
#print axioms A366724.Quince.step
#print axioms A366724.Quince.get
end
