import QuinceCore
import LyricRangeCore

/- BraceDigit -/
section
namespace A366724.Brace
open Finset 
noncomputable section

open Quince
variable {P Q : Poly} {e : Term → ℕ} {c : Term → ℤ} {F : Term → ℝ}
variable {B N : ℤ} {n d r a i j : ℕ} {u z x y t : ℝ}

def total (P : Poly) (c : Term → ℤ) (F : Term → ℝ) :=
  (P.map fun p ↦ (c p:ℝ)*F p).sum

theorem remove (P : Poly) (v : ∀ p, c p≠0 → e p=0 → F p=x) :
    total P c F=lower P c e*x+total P (cut c e) F := by
  induction P with
  | nil => simp [total,lower]
  | cons p P ih =>
    simp only [total,lower,List.map_cons,List.sum_cons] at ih ⊢
    rw [ih,cut]
    by_cases h : e p=0
    · rw [if_pos h,if_pos h]
      by_cases k : c p=0
      · rw [k];push_cast;ring
      rw [v p k h];push_cast;ring
    rw [if_neg h,if_neg h]
    push_cast;ring

theorem under (s : mass P c < B)
    (h : B^(n+1) ∣ evaluate P c e (fun i ↦ B^i)) :
    lower P c e=0 ∧ B^n ∣ evaluate P (cut c e) (shift e) (fun i ↦ B^i) := by
  rw [pow_succ',first_digit] at h
  have a := mass_bound P c e
  have m := nonneg P (cut c e)
  have l : 0<B := (nonneg P c).trans_lt s
  have u := (dvd_add_left (dvd_mul_right B _)).mp ((dvd_mul_right B _).trans h)
  have i : lower P c e=0 := by
    by_contra f
    have t := Int.le_of_dvd (abs_pos.mpr f) (show B ∣ |lower P c e| by rw [dvd_abs];exact u)
    linarith only [t,a,s,m]
  rw [i,zero_add] at h
  obtain ⟨q,t⟩ := h
  rw [mul_assoc] at t
  exact ⟨i,q,mul_left_cancel₀ l.ne' t⟩

theorem peel (s : mass P c < B)
    (h : B^n ∣ evaluate P c e (fun i ↦ B^i))
    (q : ∀ i < n, ∃ x, ∀ p, c p≠0 → e p=i → F p=x) :
    ∃ g, total P c F=total P g F ∧ mass P g ≤ mass P c ∧ ∀ p, c p=0 ∨ e p < n → g p=0 := by
  induction n generalizing e c with
  | zero => exact ⟨c,rfl,le_rfl,by simp⟩
  | succ n ih =>
    obtain ⟨m,v⟩ := under s h
    obtain ⟨x,y⟩ := q 0 (by omega)
    have l : mass P (cut c e) ≤ mass P c := by
      have z := mass_bound P c e
      rwa [m,abs_zero,zero_add] at z
    obtain ⟨g,k,j,t⟩ := ih (l.trans_lt s) v (by
      intro i b
      obtain ⟨w,f⟩ := q (i+1) (by omega)
      refine ⟨w,?_⟩
      intro p r s₁
      unfold cut at r
      split at r
      · contradiction
      unfold shift at s₁
      exact f p r (by omega))
    refine ⟨g,?_,j.trans l,?_⟩
    · rw [remove P y,m,Int.cast_zero,zero_mul,zero_add,k]
    intro p h
    apply t
    unfold shift cut
    split <;> omega

end
end A366724.Brace
#print axioms A366724.Brace.remove
#print axioms A366724.Brace.under
#print axioms A366724.Brace.peel
end

/- BraceWeighted -/
section
namespace A366724.Brace
open Finset 
noncomputable section

open Quince
variable {P Q : Poly} {e : Term → ℕ} {c : Term → ℤ} {F : Term → ℝ}
variable {B N : ℤ} {n d r a i j : ℕ} {u z x y t : ℝ}

theorem price (h : ∀ p, c p≠0 → |F p|≤x) (P : Poly) :
    |total P c F| ≤ (mass P c:ℝ)*x := by
  induction P with
  | nil => simp [total,mass]
  | cons p P ih =>
    simp only [total,mass,List.map_cons,List.sum_cons] at ih ⊢
    rw [Int.cast_add,Int.cast_abs,add_mul]
    apply (abs_add_le _ _).trans
    apply add_le_add _ ih
    by_cases a : c p=0
    · simp [a]
    rw [abs_mul]
    exact mul_le_mul_of_nonneg_left (h p a) (abs_nonneg _)

def slot (d r : ℕ) (p : Term) := p.1+(d+1)*(r*p.1+p.2.1)
def limit (d r a : ℕ) := (d+1)*(r*d+a+1)
def point (u z : ℝ) (p : Term) := u^p.1*z^p.2.1
def value (P : Poly) (u z : ℝ) := total P coeff (point u z)

theorem decode (h : a < r) (l : i < limit d r a) :
    ∃ x : ℝ, ∀ p, c p≠0 → slot d r p=i → point u z p=x := by
  let w := i%(d+1)
  refine ⟨u^w*z^(i/(d+1)-r*w),?_⟩
  intro p _ e
  have t : p.1 < d+1 := by
    by_contra! a₀
    have b := Nat.mul_le_mul_left r a₀
    have k : r*d+a+1 ≤ r*p.1+p.2.1 := by rw [Nat.mul_succ] at b;omega
    have f := Nat.mul_le_mul_left (d+1) k
    unfold limit at l
    unfold slot at e
    omega
  unfold w
  rw [← e,slot,Nat.add_mul_mod_self_left,Nat.mod_eq_of_lt t,
    Nat.add_mul_div_left _ _ (by omega : 0 < d+1),Nat.div_eq_of_lt t,zero_add,Nat.add_sub_cancel_left]
  rfl

theorem high (k : a < r) (h : limit d r a ≤ slot d r (i,j,N)) :
    r*d+a+1 ≤ r*i+j := by
  simp only [limit,slot] at h
  by_cases s : i ≤ d
  · by_contra! b
    have t := Nat.mul_le_mul_left (d+1) (show r*i+j+1 ≤ r*d+a+1 from b)
    rw [Nat.mul_succ] at t
    omega
  have q := Nat.mul_le_mul_left r (by omega : d+1 ≤ i)
  rw [Nat.mul_succ] at q
  omega

end
end A366724.Brace
#print axioms A366724.Brace.price
#print axioms A366724.Brace.decode
#print axioms A366724.Brace.high
end

/- BraceRemainder -/
section
namespace A366724.Brace
open Finset 
noncomputable section

open Quince
variable {P Q : Poly} {e : Term → ℕ} {c : Term → ℤ} {F : Term → ℝ}
variable {B N : ℤ} {n d r a i j : ℕ} {u z x y t : ℝ}

theorem powers (zu : 0 ≤ z) (z₁ : z ≤ 1) (p : z^r ≤ u) (q : u ≤ z^(a+1))
    (k : r*d+a+1 ≤ r*i+j) : u^i*z^j ≤ u^d*z^(a+1) := by
  have t : 0 ≤ u := (pow_nonneg zu _).trans p
  have b : u ≤ 1 := q.trans (pow_le_one₀ zu z₁)
  rcases le_or_gt i d with m|m
  · have h : r*(d-i)+(a+1) ≤ j := by
      have e := Nat.mul_le_mul_left r m
      rw [Nat.mul_sub];omega
    calc
      _ ≤ u^i*z^(r*(d-i)+(a+1)) := mul_le_mul_of_nonneg_left
        (pow_le_pow_of_le_one zu z₁ h) (by positivity)
      _ = u^i*(z^r)^(d-i)*z^(a+1) := by rw [pow_add,pow_mul,mul_assoc]
      _ ≤ u^i*u^(d-i)*z^(a+1) := by gcongr
      _ = _ := by rw [← pow_add,Nat.add_sub_of_le m]
  calc
    _ ≤ u^i*1 := by gcongr;exact pow_le_one₀ zu z₁
    _ ≤ u^(d+1) := by rw [mul_one];exact pow_le_pow_of_le_one t b m
    _ ≤ _ := by rw [pow_succ];gcongr

theorem rearrange (B : ℤ) (P : Poly) (d r : ℕ) :
    eval P (B^(1+(d+1)*r)) (B^(d+1))=evaluate P coeff (slot d r) (fun i ↦ B^i) := by
  simp only [eval,evaluate,slot,← pow_mul,← pow_add]
  congr 1
  apply List.map_congr_left
  intro p _
  rw [show (1+(d+1)*r)*p.1+(d+1)*p.2.1=p.1+(d+1)*(r*p.1+p.2.1) by ring]

theorem estimate (h : a < r) (zu : 0 ≤ z) (z₁ : z ≤ 1) (p : z^r ≤ u) (q : u ≤ z^(a+1))
    (c : cost P<B) (s : B^(limit d r a) ∣ eval P (B^(1+(d+1)*r)) (B^(d+1))) :
    |value P u z| ≤ (cost P:ℝ)*(u^d*z^(a+1)) := by
  rw [rearrange] at s
  obtain ⟨g,y,l,k⟩ := peel c s (fun _ t ↦ decode h t (u:=u) (z:=z))
  have u₀ := (pow_nonneg zu r).trans p
  rw [value,y]
  refine le_trans (price ?_ P) (mul_le_mul_of_nonneg_right (by exact_mod_cast l) (by positivity))
  rintro ⟨i,j,t⟩ m
  have a₀ : limit d r a ≤ slot d r (i,j,t) := le_of_not_gt
    (fun e ↦ m (k _ (.inr e)))
  change |u^i*z^j| ≤ _
  rw [abs_of_nonneg (by positivity : 0≤u^i*z^j)]
  exact powers zu z₁ p q (high h a₀)

end
end A366724.Brace
#print axioms A366724.Brace.powers
#print axioms A366724.Brace.rearrange
#print axioms A366724.Brace.estimate
end

/- BraceToken -/
section
namespace A366724.Brace
open Finset 
noncomputable section

open Quince
variable {P Q : Poly} {e : Term → ℕ} {c : Term → ℤ} {F : Term → ℝ}
variable {B N : ℤ} {n d r a i j : ℕ} {u z x y t : ℝ}

theorem value_add (P Q : Poly) : value (P++Q) u z=value P u z+value Q u z := by
  simp [value,total]

theorem compose_val (t : Term) (P : Poly) :
    value (P.map (compose t)) u z=(coeff t:ℝ)*point u z t*value P u z := by
  induction P with
  | nil => simp [value,total]
  | cons p P ih =>
    simp only [value,total,List.map_cons,List.sum_cons] at ih ⊢
    rw [ih]
    simp only [compose,coeff,point,pow_add,Int.cast_mul]
    ring

theorem value_prod (P Q : Poly) :
    value (Quince.prod P Q) u z=value P u z*value Q u z := by
  induction P with
  | nil => simp [Quince.prod,value,total]
  | cons p P ih =>
    rw [show Quince.prod (p::P) Q=Q.map (compose p)++Quince.prod P Q by simp [Quince.prod],
      value_add,compose_val,ih,show value (p::P) u z=(coeff p:ℝ)*point u z p+value P u z by simp [value,total]]
    ring

structure Token where
  v : ℤ
  w : ℤ

instance : Add Token := ⟨fun x y ↦ ⟨x.v+y.v,x.w+y.w⟩⟩
instance : Mul Token := ⟨fun x y ↦ ⟨x.v*y.v,x.w*y.w⟩⟩

def lit (c : ℤ) : Token := ⟨c,|c|⟩
def unit (U : ℤ) : Token := ⟨U,1⟩
def read (P : Poly) (U V : ℤ) : Token := ⟨eval P U V,cost P⟩

structure Model where
  u : ℝ
  z : ℝ
  U : ℤ
  V : ℤ

def Model.holds (k : Model) (x : ℝ) (a : Token) :=
  ∃ P : Poly, value P k.u k.z=x ∧ eval P k.U k.V=a.v ∧ cost P=a.w

variable {k : Model} {a b : Token}

theorem sum (h : k.holds x a) (q : k.holds y b) : k.holds (x+y) (a+b) := by
  obtain ⟨P,f,g,j⟩ := h
  obtain ⟨Q,r,s,t⟩ := q
  exact ⟨P++Q,by rw [value_add,f,r],by rw [sum_ev,g,s];rfl,by rw [sum_cost,j,t];rfl⟩

theorem product (h : k.holds x a) (q : k.holds y b) : k.holds (x*y) (a*b) := by
  obtain ⟨P,f,g,j⟩ := h
  obtain ⟨Q,r,s,t⟩ := q
  exact ⟨Quince.prod P Q,by rw [value_prod,f,r],by rw [prod_ev,g,s];rfl,
    by rw [prod_cost,j,t];rfl⟩

theorem scalar (k : Model) (a : ℤ) : k.holds a (lit a) := by
  refine ⟨[(0,0,a)],?_⟩
  simp [value,total,point,coeff,eval,cost,mass,lit]

theorem vertical (k : Model) : k.holds k.u (unit k.U) := by
  refine ⟨[(1,0,1)],?_⟩
  simp [value,total,point,coeff,eval,cost,mass,unit]

theorem horizontal (k : Model) : k.holds k.z (unit k.V) := by
  refine ⟨[(0,1,1)],?_⟩
  simp [value,total,point,coeff,eval,cost,mass,unit]

end
end A366724.Brace
#print axioms A366724.Brace.value_prod
#print axioms A366724.Brace.sum
#print axioms A366724.Brace.product
#print axioms A366724.Brace.scalar
#print axioms A366724.Brace.vertical
#print axioms A366724.Brace.horizontal
end

/- BraceAlgebra -/
section
namespace A366724.Brace
open Finset 
noncomputable section

open Quince
variable {B c : ℤ} {d r a i n : ℕ} {u z x y t : ℝ} {X Y : Token} {k : Model}

def pow (x : Token) : ℕ → Token
  | 0 => lit 1
  | n+1 => pow x n*x

theorem raised (h : k.holds x X) (n : ℕ) : k.holds (x^n) (pow X n) := by
  induction n with
  | zero => simpa [pow] using scalar k 1
  | succ n ih => rw [pow_succ,pow];exact product ih h

theorem test_poly (P : Poly) (k : Model) : k.holds (value P k.u k.z) (read P k.U k.V) :=
  ⟨P,rfl,rfl,rfl⟩

def U (B : ℤ) (d r : ℕ) := B^(1+(d+1)*r)
def V (B : ℤ) (d : ℕ) := B^(d+1)
def atPair (B : ℤ) (d r : ℕ) (u z : ℝ) : Model := ⟨u,z,U B d r,V B d⟩

def checked (B : ℤ) (d r a : ℕ) (t : Token) := t.w<B ∧ B^(limit d r a) ∣ t.v

instance : Decidable (checked B d r a X) := by unfold checked;infer_instance

theorem assess (h : a < r) (s : 0 ≤ z) (l : z ≤ 1) (p : z^r ≤ u) (q : u ≤ z^(a+1))
    (g : (atPair B d r u z).holds x X) (j : checked B d r a X) :
    |x| ≤ (B:ℝ)*(u^d*z^(a+1)) := by
  obtain ⟨P,e,y,m⟩ := g
  have a₀ : cost P<B := m.trans_lt j.1
  have v : B^(limit d r a) ∣ eval P (U B d r) (V B d) := y.symm ▸ j.2
  change value P u z=x at e
  rw [← e]
  have u₀ := (pow_nonneg s r).trans p
  exact (estimate h s l p q a₀ v).trans (mul_le_mul_of_nonneg_right
    (by exact_mod_cast a₀.le) (by positivity))

def light (P : Poly) := P.all (fun t ↦ 1≤t.1+t.2.1)
def anchor (P : Poly) := (0,0,1)::P

theorem quick (P : Poly) (h : light P=true) (t : 0≤u) (e : u≤z) (l : z≤1) :
    |value P u z| ≤ (cost P:ℝ)*z := by
  have z₀ := t.trans e
  induction P with
  | nil => simp [cost,mass,value,total]
  | cons p P ih =>
    have g : 1 ≤ p.1+p.2.1 ∧ light P=true := by simpa [light] using h
    have k : point u z p ≤ z := calc
      _ ≤ z^p.1*z^p.2.1 := by unfold point;gcongr
      _ ≤ z := by rw [← pow_add];simpa only [pow_one] using pow_le_pow_of_le_one z₀ l g.1
    have m := ih g.2
    simp only [value,total,cost,mass,List.map_cons,List.sum_cons] at m ⊢
    rw [Int.cast_add,add_mul,Int.cast_abs]
    apply (abs_add_le _ _).trans
    rw [abs_mul,abs_of_nonneg (show 0≤point u z p by unfold point;positivity)]
    exact add_le_add (mul_le_mul_of_nonneg_left k (abs_nonneg _)) m

end
end A366724.Brace
#print axioms A366724.Brace.raised
#print axioms A366724.Brace.test_poly
#print axioms A366724.Brace.assess
#print axioms A366724.Brace.quick
end

/- BraceResidual -/
section
namespace A366724.Brace
open Finset 
noncomputable section

open Quince
variable {B i s : ℤ} {d r a : ℕ} {u z x y t : ℝ} {X : Token} {P : Poly}

def alpha (s : ℤ) := 6144+1536*s
def beta (s : ℤ) := -(17520+9216*s)
def delta (i : ℤ) := -(8*i)
def equation (i s : ℤ) (u z x : ℝ) :=
  x^4-232*u^2*x^2+alpha s*u^3*x+beta s*u^4-1-8*i*z

def token (i s : ℤ) (u z x : Token) : Token :=
  pow x 4+lit (-232)*pow u 2*pow x 2+lit (alpha s)*pow u 3*x+
      lit (beta s)*pow u 4+lit (-1)+lit (delta i)*z

theorem transfer (k : Model) (i s : ℤ) (h : k.holds x X) :
    k.holds (equation i s k.u k.z x) (token i s (unit k.U) (unit k.V) X) := by
  have u := vertical k
  have t := product (product (scalar k (-232)) (raised u 2)) (raised h 2)
  have y := product (product (scalar k (alpha s)) (raised u 3)) h
  have b := product (scalar k (beta s)) (raised u 4)
  have w := product (scalar k (delta i)) (horizontal k)
  convert sum (sum (sum (sum (sum (raised h 4) t) y) b) (scalar k (-1))) w using 1
  unfold equation delta
  push_cast
  ring
  rfl

def model (B : ℤ) (d r : ℕ) (P : Poly) := read (anchor P) (U B d r) (V B d)

def valid (B : ℤ) (d r : ℕ) (i s : ℤ) (P : Poly) := light P=true ∧ cost P < B ∧
  checked B d r 2 (token i s (unit (U B d r)) (unit (V B d)) (model B d r P))

instance : Decidable (valid B d r i s P) := by unfold valid;infer_instance

structure Zone (B : ℤ) (d r : ℕ) (u z : ℝ) : Prop where
  prime : 1 ≤ B
  slope : 3 ≤ r
  width : 1 ≤ d
  pos : 0 < z
  small : 1000000*4^d*(B:ℝ)^2*z ≤ 1
  high : z^r ≤ u
  low : u ≤ z^3

theorem Zone.bound (p : Zone B d r u z) :
    0<u ∧ u≤z ∧ z ≤ 1 ∧ 1000000*z ≤ 1 ∧ (B:ℝ)*z ≤ 1/100 := by
  have b : (1:ℝ)≤B := by exact_mod_cast p.prime
  have c : (B:ℝ)≤B^2 := le_self_pow₀ b (by decide)
  have i := p.pos
  have t : (1:ℝ)≤4^d := one_le_pow₀ (by norm_num)
  have l : 1000000*(B:ℝ)*z ≤ 1 := by
    linarith only [p.small,mul_le_mul_of_nonneg_right c i.le,
      mul_le_mul_of_nonneg_right t (show 0≤(B:ℝ)^2*z by positivity)]
  have k : 1000000*z≤1 := by linarith only [l,mul_le_mul_of_nonneg_right b i.le]
  have z₀ : z≤1 := by linarith only [k]
  exact ⟨lt_of_lt_of_le (by positivity) p.high,p.low.trans (by
    simpa using pow_le_pow_of_le_one i.le z₀ (by decide : 1≤3)),z₀,k,by linarith only [l]⟩

theorem bounded (p : Zone B d r u z) (g : valid B d r i s P) :
    1/2≤value (anchor P) u z ∧ value (anchor P) u z≤3/2 ∧
    |equation i s u z (value (anchor P) u z)| ≤ (B:ℝ)*(u^d*z^3) := by
  obtain ⟨t,h,k,_,b⟩ := p.bound
  have y := quick P g.1 t.le h k
  have f := mul_le_mul_of_nonneg_right (by exact_mod_cast g.2.1.le : (cost P:ℝ)≤B) p.pos.le
  have w : value (anchor P) u z=1+value P u z := by simp [value,anchor,total,point,coeff]
  rw [abs_le] at y
  refine ⟨by rw [w];linarith,by rw [w];linarith,?_⟩
  exact assess p.slope p.pos.le k p.high p.low
    (transfer (atPair B d r u z) i s (test_poly _ _)) g.2.2

end
end A366724.Brace
#print axioms A366724.Brace.transfer
#print axioms A366724.Brace.Zone.bound
#print axioms A366724.Brace.bounded
end

/- BraceApprox -/
section
namespace A366724.Brace
open Finset 
noncomputable section

open Quince
variable {B i s : ℤ} {d r a : ℕ} {u z x y t : ℝ} {X : Token} {P : Poly}

theorem slope (p : Zone B d r u z) (a : 0≤s) (b : 1/2 ≤ y) (h : 0≤x) :
    1/16 ≤ (y+x)*(y^2+x^2-232*u^2)+(alpha s:ℝ)*u^3 := by
  obtain ⟨k,l,_,m,_⟩ := p.bound
  have a₀ : 0 ≤ (alpha s:ℝ) := by unfold alpha;push_cast;positivity
  have i : 1/8 ≤ y^2+x^2-232*u^2 := by
    nlinarith only [pow_le_pow_left₀ (by norm_num) b 2,
      pow_le_pow_left₀ k.le (show u≤1/1000000 by linarith only [l,m]) 2,sq_nonneg x]
  linarith only [mul_le_mul (show 1/2 ≤ y+x by linarith only [b,h]) i
    (by norm_num) (show 0 ≤ y+x by linarith only [b,h]),
    show 0≤(alpha s:ℝ)*u^3 by positivity]

theorem near (p : Zone B d r u z) (g : valid B d r i s P)
    (a : 0≤s) (b : 0≤x) (e : equation i s u z x=0) :
    |value (anchor P) u z-x| ≤ 16*B*(u^d*z^3) := by
  obtain ⟨l,_,h⟩ := bounded p g
  let y := value (anchor P) u z
  have o : equation i s u z y=(y-x)*((y+x)*(y^2+x^2-232*u^2)+(alpha s:ℝ)*u^3) := by
    unfold equation at e ⊢
    linear_combination e
  have k := slope p a l b
  have q := mul_le_mul_of_nonneg_left k (abs_nonneg (y-x))
  rw [o,abs_mul,abs_of_nonneg (by linarith only [k] :
    0 ≤ (y+x)*(y^2+x^2-232*u^2)+(alpha s:ℝ)*u^3)] at h
  change |y-x| ≤ _
  linarith only [q,h]

theorem accuracy (p : Zone B d r u z) (g : valid B d r i s P)
    (a : 0≤s) (b : 0≤x) (e : equation i s u z x=0) :
    |value (anchor P) u z|≤2 ∧ |x|≤2 ∧ |value (anchor P) u z-x| ≤ 16*B*(u^d*z^3) := by
  obtain ⟨l,w,_⟩ := bounded p g
  have h := near p g a b e
  refine ⟨abs_le.mpr (by constructor <;> linarith only [l,w]),?_,h⟩
  obtain ⟨k,t,j,_,v⟩ := p.bound
  have c : u^d*z^3 ≤ z := calc
    _ ≤ 1*z^1 := by
      apply mul_le_mul (pow_le_one₀ k.le (t.trans j)) (pow_le_pow_of_le_one p.pos.le j
        (by decide : 1 ≤ 3)) (by have := p.pos;positivity) (by norm_num)
    _ = _ := by simp
  rw [abs_of_nonneg b]
  rw [abs_le] at h
  linarith only [v,w,h.1,mul_le_mul_of_nonneg_left c (show (0:ℝ)≤B by exact_mod_cast
    (show 0≤B by have := p.prime;omega))]

end
end A366724.Brace
#print axioms A366724.Brace.slope
#print axioms A366724.Brace.near
#print axioms A366724.Brace.accuracy
end

/- BraceWords -/
section
namespace A366724.Brace
open Finset 
noncomputable section

open Quince
abbrev Word := List (Fin 5)
abbrev Sum := List (ℤ × Word)

def mon {R : Type} [Mul R] (one : R) (f : Fin 5 → R) : Word → R
  | [] => one
  | i::w => f i*mon one f w

def trace {R : Type} [Mul R] [Add R] (lit : ℤ → R) (f : Fin 5 → R) : Sum → R
  | [] => lit 0
  | (c,w)::s => lit c*mon (lit 1) f w+trace lit f s

def norm : Sum → ℤ
  | [] => 0
  | (c,_)::s => |c|+norm s

def homogeneous (d : ℕ) : Sum → Bool
  | [] => true
  | (_,w)::s => decide (w.length=d) && homogeneous d s
variable {W : Word} {L : Sum} {f g : Fin 5 → ℝ} {D : Fin 5 → Token} {k : Model}
variable {B c : ℤ} {d r a : ℕ} {u z x y t : ℝ}

theorem mon_token (t : ∀ i, k.holds (f i) (D i)) (w : Word) :
    k.holds (mon (1:ℝ) f w) (mon (lit 1) D w) := by
  induction w with
  | nil => simpa [mon] using scalar k 1
  | cons i w ih => exact product (t i) ih

theorem trace_token (t : ∀ i, k.holds (f i) (D i)) (s : Sum) :
    k.holds (trace (fun c ↦ (c:ℝ)) f s) (trace lit D s) := by
  induction s with
  | nil => exact scalar k 0
  | cons a s ih =>
    obtain ⟨c,w⟩ := a
    rw [trace,trace,Int.cast_one]
    exact sum (product (scalar k c) (mon_token t w)) ih

theorem scale_mon (u : ℝ) (X : Fin 5 → ℤ) (w : Word) :
    mon (1:ℝ) (fun i ↦ u*(X i:ℝ)) w=u^w.length*(mon 1 X w:ℤ) := by
  induction w with
  | nil => simp [mon]
  | cons i w ih =>
    rw [mon,mon,ih,List.length_cons,pow_succ,Int.cast_mul];ring

theorem scale_sum (u : ℝ) (X : Fin 5 → ℤ) (h : homogeneous d L=true) :
    trace (fun c ↦ (c:ℝ)) (fun i ↦ u*(X i:ℝ)) L=u^d*(trace id X L:ℤ) := by
  induction L with
  | nil => simp [trace]
  | cons a s ih =>
    obtain ⟨c,w⟩ := a
    rw [homogeneous,Bool.and_eq_true,decide_eq_true_eq] at h
    rw [trace,trace,Int.cast_one,scale_mon,h.1,ih h.2]
    simp only [id,Int.cast_add,Int.cast_mul]
    ring

theorem mon_bound (a : ∀ i, |f i|≤2) (w : Word) : |mon 1 f w|≤2^w.length := by
  induction w with
  | nil => simp [mon]
  | cons i w ih =>
    rw [mon,abs_mul,List.length_cons,pow_succ']
    exact mul_le_mul (a i) ih (abs_nonneg _) (by norm_num)

end
end A366724.Brace
#print axioms A366724.Brace.mon_token
#print axioms A366724.Brace.trace_token
#print axioms A366724.Brace.scale_mon
#print axioms A366724.Brace.scale_sum
#print axioms A366724.Brace.mon_bound
end

/- BraceChange -/
section
namespace A366724.Brace
open Finset 
noncomputable section

variable {W : Word} {L : Sum} {f g : Fin 5 → ℝ} {D : Fin 5 → Token} {k : Model}
variable {B c : ℤ} {d r a : ℕ} {u z x y t : ℝ}

theorem mon_change (a : ∀ i, |f i|≤2) (b : ∀ i, |g i|≤2)
    (s : 0≤t) (h : ∀ i, |f i-g i|≤t) (w : Word) :
    |mon 1 f w-mon 1 g w|≤4^w.length*t := by
  induction w with
  | nil => simpa [mon] using s
  | cons i w ih =>
    rw [mon,mon,List.length_cons]
    have k : |mon 1 g w|≤4^w.length :=
      (mon_bound b w).trans (pow_le_pow_left₀ (by norm_num) (by norm_num) _)
    rw [show f i*mon 1 f w-g i*mon 1 g w=
      f i*(mon 1 f w-mon 1 g w)+(f i-g i)*mon 1 g w by ring,pow_succ]
    apply (abs_add_le _ _).trans
    rw [abs_mul,abs_mul]
    linarith only [mul_le_mul (a i) ih (abs_nonneg _) (by norm_num),
      mul_le_mul (h i) k (abs_nonneg _) s,show 0≤4^w.length*t by positivity]

theorem trace_change (a : ∀ i, |f i|≤2) (b : ∀ i, |g i|≤2)
    (s : 0≤t) (h : ∀ i, |f i-g i|≤t) (p : homogeneous d L=true) :
    |trace (fun c ↦ (c:ℝ)) f L-trace (fun c ↦ (c:ℝ)) g L| ≤ (norm L:ℝ)*(4^d*t) := by
  induction L with
  | nil => simp [trace,norm]
  | cons q l ih =>
    obtain ⟨c,w⟩ := q
    rw [homogeneous,Bool.and_eq_true,decide_eq_true_eq] at p
    rw [trace,trace,Int.cast_one,norm,Int.cast_add,Int.cast_abs,add_mul]
    have r := mon_change a b s h w
    rw [p.1] at r
    rw [show (|c|:ℝ)=(c.natAbs:ℝ) by rw [← Int.cast_natCast,Int.natCast_natAbs,Int.cast_abs]]
    exact Lyric.add_error r (ih p.2)

theorem row_limit (p : Zone B d r u z) (_l : 1 ≤ a) (t : a ≤ 2)
    (w : homogeneous d L=true) (n : norm L ≤ B) (q : ∀ i, |f i|≤2)
    (b : ∀ i, |g i|≤2) (h : ∀ i, |f i-g i|≤16*B*(u^d*z^3)) :
    |trace (fun c ↦ (c:ℝ)) f L-trace (fun c ↦ (c:ℝ)) g L| ≤
      16*4^d*(B:ℝ)^2*(u^d*z^(a+1)) := by
  have y := p.pos
  have z₀ := p.bound.2.2.1
  have x := p.bound.1
  have B₀ : (1:ℝ) ≤ B := by exact_mod_cast p.prime
  apply (trace_change q b (by positivity) h w).trans
  have T : z^3 ≤ z^(a+1) := pow_le_pow_of_le_one y.le z₀ (by omega)
  calc
    _ ≤ (B:ℝ)*(4^d*(16*B*(u^d*z^(a+1)))) := by
      gcongr
    _ = _ := by ring

end
end A366724.Brace
#print axioms A366724.Brace.mon_change
#print axioms A366724.Brace.trace_change
#print axioms A366724.Brace.row_limit
end

/- BraceConflict -/
section
namespace A366724.Brace
open Finset 
noncomputable section

variable {W : Word} {L : Sum} {f g : Fin 5 → ℝ} {D : Fin 5 → Token} {k : Model}
variable {B c : ℤ} {d r a : ℕ} {u z x y t : ℝ}

theorem gap (p : Zone B d r u z) (i : 1≤a) (q : 1≤c) (h : c≤B) {I : ℤ}
    (v : |(2*u)^d*(I:ℝ)-(c:ℝ)*u^d*z^a| ≤
          17*4^d*(B:ℝ)^2*(u^d*z^(a+1))) : False := by
  have z₀ := p.pos
  obtain ⟨u₀,_,z₁,_,s⟩ := p.bound
  have b : (1:ℝ)≤c := by exact_mod_cast q
  have m : (c:ℝ)≤B := by exact_mod_cast h
  have w : z^a ≤ z := by simpa using pow_le_pow_of_le_one z₀.le z₁ i
  have t : (c:ℝ)*z^a ≤ 1/100 :=
    (mul_le_mul m w (by positivity) (by linarith only [b,m])).trans s
  have e : 17*4^d*(B:ℝ)^2*(u^d*z^(a+1)) ≤ (u^d*z^a)/2 := by
    rw [pow_succ z a]
    linarith only [mul_le_mul_of_nonneg_right p.small (show 0≤u^d*z^a by positivity),
      show 0≤u^d*z^a by positivity]
  rw [abs_le] at v
  have l : 0<(2*u)^d*(I:ℝ) := by
    linarith only [v.1,e,mul_le_mul_of_nonneg_right b (show 0≤u^d*z^a by positivity),
      show 0<u^d*z^a by positivity]
  have g : (2*u)^d*(I:ℝ)<u^d := by
    linarith only [v.2,e,mul_le_mul_of_nonneg_right t (show 0≤u^d by positivity),
      mul_le_mul_of_nonneg_left (w.trans z₁) (show 0≤u^d by positivity),
      show 0<u^d by positivity]
  have k : 0<I := by exact_mod_cast (pos_of_mul_pos_right l (by positivity))
  have x : (1:ℝ)≤I := by exact_mod_cast (show 1≤I by omega)
  exact (not_lt.mpr ((pow_le_pow_left₀ u₀.le (by linarith only [u₀] : u ≤ 2*u) d).trans
    (le_mul_of_one_le_right (by positivity) x))) g

def equationToken (B : ℤ) (d r a : ℕ) (D : Fin 5 → Token) (c : ℤ) (s : Sum) :=
    trace lit D s+lit (-c)*pow (unit (U B d r)) d*pow (unit (V B d)) a

def Proof (B : ℤ) (d r a : ℕ) (D : Fin 5 → Token) (c : ℤ) (s : Sum) :=
    1≤a ∧ a≤2 ∧ homogeneous d s=true ∧ 1≤c ∧ c≤B ∧ norm s ≤ B ∧
      checked B d r a (equationToken B d r a D c s)

instance : Decidable (Proof B d r a D c L) := by unfold Proof;infer_instance

theorem predicted (p : Zone B d r u z) (g : Proof B d r a D c L)
    (h : ∀ i, (atPair B d r u z).holds (f i) (D i)) :
    |trace (fun c ↦ (c:ℝ)) f L-(c:ℝ)*u^d*z^a|≤(B:ℝ)*(u^d*z^(a+1)) := by
  let k := atPair B d r u z
  have e := sum (trace_token h L) (product
    (product (scalar k (-c)) (raised (vertical k) d)) (raised (horizontal k) a))
  have i : a<r := by have := g.2.1;have := p.slope;omega
  have t : u ≤ z^(a+1) :=
    p.low.trans (pow_le_pow_of_le_one p.pos.le p.bound.2.2.1 (by have := g.2.1;omega))
  have y := assess i p.pos.le p.bound.2.2.1 p.high t e g.2.2.2.2.2.2
  simpa only [k,atPair,Int.cast_neg,neg_mul,sub_eq_add_neg] using y

end
end A366724.Brace
#print axioms A366724.Brace.gap
#print axioms A366724.Brace.predicted
end

/- BraceForbid -/
section
namespace A366724.Brace
open Finset 
noncomputable section

variable {W : Word} {L : Sum} {f g : Fin 5 → ℝ} {D : Fin 5 → Token} {k : Model}
variable {B c : ℤ} {d r a : ℕ} {u z x y t : ℝ}

theorem forbid (p : Zone B d r u z) (h : Proof B d r a D c L)
    (i : ∀ j, (atPair B d r u z).holds (f j) (D j))
    (X : Fin 5 → ℤ)
    (g : ∀ j, |f j|≤2 ∧ |2*u*(X j:ℝ)|≤2 ∧ |f j-2*u*(X j:ℝ)|≤16*B*(u^d*z^3)) :
    False := by
  have b : (1:ℝ)≤B := by exact_mod_cast p.prime
  have q := predicted p h i
  obtain ⟨a₁,a₂,l,m,k,t,_⟩ := h
  have w := row_limit (L:=L) (f:=f) (g:=fun j ↦ 2*u*(X j:ℝ)) p a₁ a₂ l t
    (fun j ↦ (g j).1) (fun j ↦ (g j).2.1) (fun j ↦ (g j).2.2)
  rw [scale_sum (2*u) X l,abs_le] at w
  have e : (B:ℝ)≤4^d*(B:ℝ)^2 :=
    (le_self_pow₀ b (by decide : 2 ≠ 0)).trans
      (le_mul_of_one_le_left (sq_nonneg _) (one_le_pow₀ (by norm_num)))
  have u₀ := p.bound.1
  have z₀ := p.pos
  have y := mul_le_mul_of_nonneg_right e (show 0≤u^d*z^(a+1) by positivity)
  apply gap (I:=trace id X L) p a₁ m k
  rw [abs_le] at q ⊢
  constructor <;> linarith only [q,w,y]

end
end A366724.Brace
#print axioms A366724.Brace.forbid
end
