import SableCore

/- QuinceDigit -/
section
namespace A366724.Quince
open Finset 
noncomputable section

abbrev Term := ℕ × ℕ × ℤ
abbrev Poly := List Term
variable {s t : Poly} {p : Term} {c : Term → ℤ} {e : Term → ℕ}
variable {n b w m i k : ℕ} {B d j x y u v : ℤ}

def evaluate (s : Poly) (c : Term → ℤ) (e : Term → ℕ) (f : ℕ → ℤ) :=
  (s.map (fun p ↦ c p*f (e p))).sum

def mass (s : Poly) (c : Term → ℤ) := (s.map fun p ↦ |c p|).sum

def lower (s : Poly) (c : Term → ℤ) (e : Term → ℕ) :=
  (s.map fun p ↦ if e p=0 then c p else 0).sum

def cut (c : Term → ℤ) (e : Term → ℕ) (p : Term) :=
  if e p=0 then 0 else c p

def shift (e : Term → ℕ) (p : Term) := e p-1

@[simp] theorem evaluate_cons (f : ℕ → ℤ) :
    evaluate (p::s) c e f=c p*f (e p)+evaluate s c e f := by simp [evaluate]

theorem mass_bound (s : Poly) (c : Term → ℤ) (e : Term → ℕ) :
    |lower s c e|+mass s (cut c e) ≤ mass s c := by
  induction s with
  | nil => simp [lower,mass]
  | cons p s ih =>
    simp only [lower,mass,List.map_cons,List.sum_cons,cut] at ih ⊢
    by_cases h : e p=0
    · simp only [h,if_true,abs_zero,zero_add]
      exact (add_le_add_left (abs_add_le _ _) _).trans (by linarith only [ih])
    simp only [if_neg h,zero_add]
    linarith only [ih]

theorem nonneg (s : Poly) (c : Term → ℤ) : 0≤mass s c := by
  induction s with
  | nil => simp [mass]
  | cons p s ih =>
    simp only [mass,List.map_cons,List.sum_cons] at ih ⊢
    exact add_nonneg (abs_nonneg _) ih

theorem split_eval (s : Poly) (c : Term → ℤ) (e : Term → ℕ) (f : ℕ → ℤ) :
    evaluate s c e f=lower s c e*f 0+evaluate s (cut c e) (shift e) (fun i ↦ f (i+1)) := by
  induction s with
  | nil => simp [evaluate,lower]
  | cons p s ih =>
    rw [evaluate_cons,evaluate_cons,ih]
    rw [show lower (p::s) c e=(if e p=0 then c p else 0)+lower s c e by simp [lower]]
    rw [cut,shift]
    by_cases h : e p=0
    · rw [if_pos h,if_pos h,h];ring
    rw [if_neg h,if_neg h,Nat.sub_add_cancel (by omega)]
    ring

theorem first_digit (s : Poly) (c : Term → ℤ) (e : Term → ℕ) (B : ℤ) :
    evaluate s c e (fun i ↦ B^i)=lower s c e+
      B*evaluate s (cut c e) (shift e) (fun i ↦ B^i) := by
  induction s with
  | nil => simp [evaluate,lower]
  | cons p s ih =>
    rw [evaluate_cons,evaluate_cons,ih]
    rw [show lower (p::s) c e=(if e p=0 then c p else 0)+lower s c e by simp [lower]]
    rw [cut,shift]
    by_cases h : e p=0
    · rw [if_pos h,if_pos h,h,pow_zero];ring
    rw [if_neg h,if_neg h,show B^(e p)=B^(e p-1)*B by rw [← pow_succ,Nat.sub_add_cancel (by omega)]]
    ring

end
end A366724.Quince
#print axioms A366724.Quince.mass_bound
#print axioms A366724.Quince.split_eval
#print axioms A366724.Quince.first_digit
end

/- QuinceRead -/
section
namespace A366724.Quince
open Finset 
noncomputable section

variable {s t : Poly} {p : Term} {c : Term → ℤ} {e : Term → ℕ}
variable {n b w m i k : ℕ} {B d j x y u v : ℤ}


theorem lowest (h : mass s c < B) (q : evaluate s c e (fun i ↦ B^i)=0) :
    lower s c e=0 ∧ evaluate s (cut c e) (shift e) (fun i ↦ B^i)=0 := by
  rw [first_digit] at q
  have a := mass_bound s c e
  have u := nonneg s (cut c e)
  have b : 0<B := (nonneg s c).trans_lt h
  have m : lower s c e=0 := by
    by_contra k
    have g : B ∣ lower s c e :=
      ⟨-evaluate s (cut c e) (shift e) (fun i ↦ B^i),by linear_combination q⟩
    have := Int.le_of_dvd (abs_pos.mpr k) (show B∣|lower s c e| by rw [dvd_abs];exact g)
    linarith only [this,a,h,u]
  rw [m,zero_add] at q
  exact ⟨m,(mul_eq_zero.mp q).resolve_left b.ne'⟩

theorem read_at (h : mass s c < B) (q : evaluate s c e (fun i ↦ B^i)=0)
    (z : ∀ p ∈ s, e p≤n) (f : ℕ → ℤ) : evaluate s c e f=0 := by
  induction n generalizing c e f with
  | zero =>
    have t := (lowest h q).1
    rw [split_eval,t,zero_mul,zero_add]
    unfold evaluate
    apply List.sum_eq_zero
    intro j r
    obtain ⟨p,i,rfl⟩ := List.mem_map.mp r
    rw [cut,if_pos (show e p=0 by have := z p i;omega),zero_mul]
  | succ n ih =>
    obtain ⟨t,u⟩ := lowest h q
    rw [split_eval,t,zero_mul,zero_add]
    have a := mass_bound s c e
    apply ih _ u
    · intro p k;have := z p k;unfold shift;omega
    linarith only [a,h,abs_nonneg (lower s c e)]

theorem finite (s : Poly) (e : Term → ℕ) : ∃ n : ℕ, ∀ p ∈ s, e p≤n := by
  induction s with
  | nil => exact ⟨0,by simp⟩
  | cons p s ih =>
    obtain ⟨n,k⟩ := ih
    refine ⟨max (e p) n,?_⟩
    intro q t
    rcases List.mem_cons.mp t with rfl|r
    · exact le_max_left _ _
    exact (k q r).trans (le_max_right _ _)

def code (w : ℕ) (p : Term) := p.1+w*p.2.1
def coeff (p : Term) := p.2.2
def eval (s : Poly) (d j : ℤ) := (s.map (fun p ↦ coeff p*(d^p.1*j^p.2.1))).sum
def Wide (s : Poly) (w : ℕ) := ∀ p ∈ s, p.1≤w

theorem sound (h : mass s coeff<B) (a : Wide s w)
    (y : eval s B (B^(w+1))=0) (d j : ℤ) : eval s d j=0 := by
  have i : evaluate s coeff (code (w+1)) (fun i ↦ B^i)=0 := by
    simp only [eval,← pow_mul,← pow_add] at y
    exact y
  obtain ⟨n,t⟩ := finite s (code (w+1))
  have l := read_at h i t (fun z ↦ d^(z%(w+1))*j^(z/(w+1)))
  convert l using 1
  unfold eval evaluate
  congr 1
  apply List.map_congr_left
  intro p q
  have u : p.1<w+1 := by have := a p q;omega
  simp only [code,Nat.add_mul_mod_self_left,Nat.mod_eq_of_lt u,
    Nat.add_mul_div_left _ _ (Nat.succ_pos w),Nat.div_eq_of_lt u,zero_add]

end
end A366724.Quince
#print axioms A366724.Quince.lowest
#print axioms A366724.Quince.read_at
#print axioms A366724.Quince.sound
end

/- QuinceTimes -/
section
namespace A366724.Quince
open Finset 
noncomputable section

variable {s t : Poly} {p : Term} {c : Term → ℤ} {e : Term → ℕ}
variable {n b w m i k : ℕ} {B d j x y u v : ℤ}


def compose (p q : Term) : Term := (p.1+q.1,p.2.1+q.2.1,coeff p*coeff q)
def prod (s t : Poly) := s.flatMap fun p ↦ t.map (compose p)
def cost (s : Poly) := mass s coeff

theorem sum_ev (s t : Poly) :
    eval (s++t) d j=eval s d j+eval t d j := by simp [eval]

theorem sum_cost (s t : Poly) : cost (s++t)=cost s+cost t := by simp [cost,mass]

theorem compose_ev (p : Term) (t : Poly) :
    eval (t.map (compose p)) d j=coeff p*(d^p.1*j^p.2.1)*eval t d j := by
  induction t with
  | nil => simp [eval]
  | cons q t ih =>
    simp only [eval,List.map_cons,List.sum_cons] at ih ⊢
    rw [ih]
    simp only [compose,coeff,pow_add]
    ring

theorem compose_cost (p : Term) (t : Poly) :
    cost (t.map (compose p))=|coeff p| * cost t := by
  induction t with
  | nil => simp [cost,mass]
  | cons q t ih =>
    simp only [cost,mass,List.map_cons,List.sum_cons] at ih ⊢
    rw [ih];simp only [coeff,compose,abs_mul,mul_add]

theorem prod_ev (s t : Poly) : eval (prod s t) d j=eval s d j*eval t d j := by
  induction s with
  | nil => simp [prod,eval]
  | cons p s ih =>
    rw [show prod (p::s) t=t.map (compose p)++prod s t by simp [prod],
      sum_ev,compose_ev,ih,show eval (p::s) d j=coeff p*(d^p.1*j^p.2.1)+eval s d j by simp [eval]]
    ring

theorem prod_cost (s t : Poly) : cost (prod s t)=cost s*cost t := by
  induction s with
  | nil => simp [prod,cost,mass]
  | cons p s ih =>
    rw [show prod (p::s) t=t.map (compose p)++prod s t by simp [prod],
      sum_cost,compose_cost,ih,show cost (p::s)=|coeff p|+cost s by simp [cost,mass]]
    ring

theorem Wide.prod (a : Wide s n) (b : Wide t m) : Wide (Quince.prod s t) (n+m) := by
  intro r j
  obtain ⟨p,g,q⟩ := List.mem_flatMap.mp j
  obtain ⟨l,i,rfl⟩ := List.mem_map.mp q
  exact Nat.add_le_add (a p g) (b l i)

theorem Wide.add (a : Wide s n) (b : Wide t m) : Wide (s++t) (max n m) := by
  intro p i
  rcases List.mem_append.mp i with h|h
  · exact (a p h).trans (le_max_left _ _)
  exact (b p h).trans (le_max_right _ _)

def width (s : Poly) := s.foldr (fun p j ↦ max p.1 j) 0

theorem width_ok (s : Poly) : Wide s (width s) := by
  induction s with
  | nil => simp [Wide]
  | cons p s ih =>
    intro q i
    rw [show width (p::s)=max p.1 (width s) by simp [width]]
    rcases List.mem_cons.mp i with rfl|h
    · exact le_max_left _ _
    exact (ih q h).trans (le_max_right _ _)

end
end A366724.Quince
#print axioms A366724.Quince.compose_ev
#print axioms A366724.Quince.prod_ev
#print axioms A366724.Quince.prod_cost
#print axioms A366724.Quince.Wide.prod
#print axioms A366724.Quince.width_ok
end

/- QuinceCheck -/
section
namespace A366724.Quince
open Finset 
noncomputable section

variable {s t : Poly} {p : Term} {c : Term → ℤ} {e : Term → ℕ}
variable {n b w m i k : ℕ} {B d j x y u v : ℤ}

variable {a f r : Poly} {z : ℤ}

def K : Poly := [(0,0,729)]
def curve : Poly := [(6,0,-784),(4,1,30),(4,0,43848),(2,2,24),(2,1,-783),(2,0,-613089),
  (1,1,-139968),(0,3,1),(0,2,-783)]

theorem curve_sign {h w : ℤ} (p : 0<d) (v : Sable.base d h w=0) (l : j=Sable.index d w)
    (s : Sable.S d h w=d*z) : eval curve d j= -729*z^2 := by
  apply mul_left_cancel₀ (show d^2≠0 by positivity)
  have t := Sable.square v
  rw [s] at t
  rw [l]
  unfold Sable.B Sable.C Sable.index at t
  simp only [curve,eval,List.map_cons,List.map_nil,List.sum_cons,List.sum_nil,coeff,Sable.index]
  linear_combination 729*t

def equation (a f r : Poly) := prod K (prod a a++r)++prod curve (prod f f)

theorem evaluate_eq (a f r : Poly) (d j : ℤ) :
    eval (equation a f r) d j =
      729*(eval a d j^2+eval r d j)+eval curve d j*eval f d j^2 := by
  rw [equation,sum_ev,prod_ev,prod_ev,sum_ev,prod_ev,prod_ev,
    show eval K d j=729 by simp [K,eval,coeff]]
  ring

def shape (a f r : Poly) := max (max (width a+width a) (width r)) (6+(width f+width f))
def budget (a f r : Poly) := 729*(cost a*cost a+cost r)+cost curve*(cost f*cost f)

theorem dims (a f r : Poly) :
    Wide (equation a f r) (shape a f r) ∧ cost (equation a f r)=budget a f r := by
  have g := ((width_ok a).prod (width_ok a)).add (width_ok r)
  constructor
  · have c : Wide curve 6 := width_ok curve
    have y : Wide K 0 := width_ok K
    have h := (y.prod g).add (c.prod ((width_ok f).prod (width_ok f)))
    rw [Nat.zero_add] at h
    exact h
  rw [equation,sum_cost,prod_cost,prod_cost,sum_cost,prod_cost,prod_cost,budget]
  rfl

def exactAt (a f r : Poly) (B : ℤ) (n : ℕ) :=
    shape a f r=n ∧ budget a f r<B ∧
    let t := B^(n+1)
    729*(eval a B t^2+eval r B t)+eval curve B t*eval f B t^2=0

instance : Decidable (exactAt a f r B n) := by unfold exactAt;infer_instance

theorem certified (h : exactAt a f r B n) (v : eval curve d j= -729*z^2) :
    (eval f d j*z)^2-eval a d j^2=eval r d j := by
  obtain ⟨i,g,l⟩ := h
  obtain ⟨t,w⟩ := dims a f r
  rw [i] at t
  have u : mass (equation a f r) coeff<B := w.trans_lt g
  have k : eval (equation a f r) B (B^(n+1))=0 := by rw [evaluate_eq];exact l
  have e := sound u t k d j
  rw [evaluate_eq,v] at e
  linarith only [e]

end
end A366724.Quince
#print axioms A366724.Quince.curve_sign
#print axioms A366724.Quince.evaluate_eq
#print axioms A366724.Quince.dims
#print axioms A366724.Quince.certified
end
