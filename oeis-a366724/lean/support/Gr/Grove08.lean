import Grove06
import Grove07

/- YardLowerBound -/
section
/- YardRect -/
section
namespace A366724.GroveYard
open Finset Polynomial Orchid GroveRind Filter
open scoped Topology
noncomputable section

def c (p : Poly) (i j : ℕ) : ℂ := GroveMyrtle.embed ((p.coeff j).coeff i)

def form (p : Poly) (d e : ℕ) (A B C D : ℂ) :=
  ∑ j ∈ range (e+1), ∑ i ∈ range (d+1),
    c p i j * (A^i*B^(d-i)*(C^j*D^(e-j)))

def lift (p : Poly) (d e : ℕ) (A B C D : ℂ → ℂ) (t : ℂ) :=
  form p d e (A t) (B t) (C t) (D t)

variable {d e : ℕ} {p : Poly}

theorem value (a : dx p ≤ d) (b : dy p ≤ e) (x y : ℂ) :
    aevalAeval x y p=∑ j ∈ range (e+1), ∑ i ∈ range (d+1), c p i j*(x^i*y^j) := by
  have h (j : ℕ) : aeval x (p.coeff j)=∑ i ∈ range (d+1), c p i j*x^i := by
    conv_lhs => rw [as_sum_range_C_mul_X_pow' _ (Nat.lt_succ_of_le ((coeff_size p j).trans a))]
    simp only [map_sum,map_mul,aeval_C,map_pow,aeval_X,c,GroveMyrtle.embed]
  conv_lhs => rw [as_sum_range_C_mul_X_pow' _ (Nat.lt_succ_of_le b)]
  simp only [map_sum,map_mul,aevalAeval_C,map_pow,aevalAeval_Y,h,sum_mul,mul_assoc]

theorem identity (a : dx p ≤ d) (b : dy p ≤ e) (x y u v : ℂ) :
    form p d e (u*x) u (v*y) v = aevalAeval x y p * (u^d*v^e) := by
  rw [form,value a b,sum_mul]
  apply sum_congr rfl
  intro j yj
  rw [sum_mul]
  apply sum_congr rfl
  intro i xi
  have l : u^i*u^(d-i)=u^d := by
    rw [← pow_add,Nat.add_sub_of_le (Nat.le_of_lt_succ (mem_range.mp xi))]
  have r : v^j*v^(e-j)=v^e := by
    rw [← pow_add,Nat.add_sub_of_le (Nat.le_of_lt_succ (mem_range.mp yj))]
  rw [mul_pow,mul_pow,← l,← r]
  ring

theorem agree (a : dx p ≤ d) (b : dy p ≤ e) {A B C D x y : ℂ → ℂ} {z : ℂ}
    (h : A =ᶠ[𝓝 z] B*x) (k : C =ᶠ[𝓝 z] D*y) :
    lift p d e A B C D =ᶠ[𝓝 z] line p x y*(B^d*D^e) := by
  filter_upwards [h,k] with t f g
  simp only [lift,line,f,g,Pi.mul_apply,Pi.pow_apply,identity a b]

end
end A366724.GroveYard
#print axioms A366724.GroveYard.value
#print axioms A366724.GroveYard.identity
#print axioms A366724.GroveYard.agree
end

/- YardBounds -/
section
namespace A366724.GroveYard
open Finset Polynomial Orchid GroveRind Filter
open scoped Topology
noncomputable section

variable {d e : ℕ} {p : Poly} {A B C D : ℂ → ℂ} {u : ℂ}

theorem regular_lift (p : Poly) (d e : ℕ)
    (a : AnalyticAt ℂ A u) (b : AnalyticAt ℂ B u) (h : AnalyticAt ℂ C u)
    (k : AnalyticAt ℂ D u) : AnalyticAt ℂ (lift p d e A B C D) u := by
  unfold lift form
  apply Finset.analyticAt_fun_sum
  intro j _
  apply Finset.analyticAt_fun_sum
  intro i _
  exact analyticAt_const.mul (((a.pow _).mul (b.pow _)).mul ((h.pow _).mul (k.pow _)))

theorem homogeneous {x y : ℂ} {H : ℝ} (u : ‖x‖ ≤ H) (v : ‖y‖ ≤ H)
    {i d : ℕ} (l : i ≤ d) : ‖x^i*y^(d-i)‖ ≤ H^d := by
  rw [norm_mul,norm_pow,norm_pow]
  have h := mul_le_mul (pow_le_pow_left₀ (norm_nonneg x) u i)
    (pow_le_pow_left₀ (norm_nonneg y) v (d-i)) (by positivity)
    (pow_nonneg ((norm_nonneg x).trans u) i)
  rwa [← pow_add,Nat.add_sub_of_le l] at h

def totalBound (d e : ℕ) (H U V : ℝ) := (e+1:ℝ)*((d+1:ℝ)*(H*(U^d*V^e)))

theorem norm_form {A B C D : ℂ} {U V H : ℝ} (d e : ℕ) (p₁ : GroveMyrtle.box p H)
    (a : ‖A‖ ≤ U) (b : ‖B‖ ≤ U) (g : ‖C‖ ≤ V) (k : ‖D‖ ≤ V) :
    ‖form p d e A B C D‖ ≤ totalBound d e H U V := by
  have h := (norm_nonneg _).trans (p₁ 0 0)
  have s := (norm_nonneg _).trans a
  have t := (norm_nonneg _).trans g
  have n (j : ℕ) (hj : j ∈ range (e+1)) (i : ℕ) (hi : i ∈ range (d+1)) :
      ‖c p i j * (A^i*B^(d-i)*(C^j*D^(e-j)))‖ ≤ H*(U^d*V^e) := by
    rw [norm_mul,norm_mul]
    exact mul_le_mul (p₁ i j) (mul_le_mul (homogeneous a b
      (Nat.le_of_lt_succ (mem_range.mp hi))) (homogeneous g k
      (Nat.le_of_lt_succ (mem_range.mp hj))) (norm_nonneg _) (by positivity))
      (by positivity) h
  unfold form totalBound
  apply (norm_sum_le _ _).trans
  apply le_trans (b:=∑ _j ∈ range (e+1), ∑ _i ∈ range (d+1), H*(U^d*V^e))
  · exact sum_le_sum fun j hj ↦ (norm_sum_le _ _).trans (sum_le_sum (n j hj))
  simp [nsmul_eq_mul]

end
end A366724.GroveYard
#print axioms A366724.GroveYard.regular_lift
#print axioms A366724.GroveYard.homogeneous
#print axioms A366724.GroveYard.norm_form
end

/- YardLead -/
section
namespace A366724.GroveYard
open Finset Polynomial Orchid GroveRind Filter
open scoped Topology
noncomputable section

variable {p : Poly} {x y g A B C D : ℂ → ℂ} {d e n : ℕ}

theorem first_term (m : AnalyticAt ℂ x 0) (l : AnalyticAt ℂ g 0)
    (z : ∀ i < n, iteratedDeriv i x 0=0) :
    iteratedDeriv n (x*g) 0=iteratedDeriv n x 0*g 0 := by
  rw [iteratedDeriv_mul m.contDiffAt l.contDiffAt,sum_eq_single n]
  · simp
  · intro i r v
    rw [z i ((Nat.le_of_lt_succ (mem_range.mp r)).lt_of_ne v),mul_zero,zero_mul]
  simp

theorem lead (a : dx p ≤ d) (b : dy p ≤ e) (r : AnalyticAt ℂ x 0)
    (s : AnalyticAt ℂ y 0) (l : AnalyticAt ℂ B 0) (m : AnalyticAt ℂ D 0)
    (h : A =ᶠ[𝓝 0] B*x) (k : C =ᶠ[𝓝 0] D*y)
    (z : ∀ i < n, iteratedDeriv i (line p x y) 0=0) :
    iteratedDeriv n (lift p d e A B C D) 0=
      iteratedDeriv n (line p x y) 0*(B 0^d*D 0^e) := by
  rw [(agree a b h k).iteratedDeriv_eq n,
    first_term (regular p r s) ((l.pow d).mul (m.pow e)) z]
  simp

theorem order (a : dx p ≤ d) (b : dy p ≤ e) (r : AnalyticAt ℂ x 0)
    (s : AnalyticAt ℂ y 0) (l : AnalyticAt ℂ B 0) (m : AnalyticAt ℂ D 0)
    (h : A =ᶠ[𝓝 0] B*x) (k : C =ᶠ[𝓝 0] D*y) :
    analyticOrderAt (line p x y) 0 ≤ analyticOrderAt (lift p d e A B C D) 0 := by
  rw [analyticOrderAt_congr (agree a b h k),analyticOrderAt_mul
    (regular p r s) ((l.pow d).mul (m.pow e))]
  exact le_self_add

end
end A366724.GroveYard
#print axioms A366724.GroveYard.first_term
#print axioms A366724.GroveYard.lead
#print axioms A366724.GroveYard.order
end

/- YardJet -/
section
namespace A366724.GroveYard
open Finset Polynomial Orchid GroveRind Filter
open scoped Topology
noncomputable section

variable {z : GroveRind.Basis} {L H U V : ℝ} {N : ℕ} {p : Poly} {A B C D : ℂ → ℂ}

theorem int_coeff (h : GroveMyrtle.integral p) (l : GroveMyrtle.box p H) (i j : ℕ) :
    Stamp z (c p i j) H := by
  obtain ⟨v,q⟩ := h i j
  have u := l i j
  rw [q,map_intCast,Complex.norm_intCast] at u
  rw [c,q,map_intCast]
  exact (Stamp.int z v).mono u

theorem pow_pair (a : Jet z GroveRind.den N L U A) (b : Jet z GroveRind.den N L U B)
    {i d : ℕ} (g : i ≤ d) :
    Jet z GroveRind.den N L (((N:ℝ)+1)*(((N:ℝ)+1)*U)^d) (A^i*B^(d-i)) := by
  have h := (a.power i).mul (b.power (d-i))
  rwa [← pow_add,Nat.add_sub_of_le g] at h

theorem jet_sum {ι : Type} [DecidableEq ι] (S : Finset ι) (F : ι → ℂ → ℂ)
    (l : 0 ≤ L) (u : ∀ j ∈ S, Jet z GroveRind.den N L H (F j)) :
    Jet z GroveRind.den N L (S.card*H) (fun t ↦ ∑ i ∈ S, F i t) := by
  induction S using Finset.induction_on with
  | empty => simpa using Jet.const GroveRind.den N l (stamp_zero z)
  | @insert a s g ih =>
    have h := (u a (mem_insert_self _ _)).add (ih fun i h ↦ u i (mem_insert_of_mem h))
    rw [card_insert_of_notMem g,Nat.cast_add,Nat.cast_one,add_mul,one_mul,add_comm]
    simp only [sum_insert g]
    exact h

def loadB (N d e : ℕ) (H U V : ℝ) :=
  (e+1:ℝ)*((d+1:ℝ)*(H*((N+1:ℝ)*(((N+1:ℝ)*((N+1:ℝ)*U)^d)*
    ((N+1:ℝ)*((N+1:ℝ)*V)^e)))))

theorem jet (d e : ℕ) (h : GroveMyrtle.integral p) (l : GroveMyrtle.box p H)
    (a : Jet z GroveRind.den N L U A) (b : Jet z GroveRind.den N L U B)
    (g : Jet z GroveRind.den N L V C) (k : Jet z GroveRind.den N L V D) :
    Jet z GroveRind.den N L (loadB N d e H U V) (lift p d e A B C D) := by
  let f := fun j i : ℕ ↦ fun t ↦ c p i j * ((A^i*B^(d-i))*(C^j*D^(e-j))) t
  have one (j : ℕ) (u : j ∈ range (e+1)) (i : ℕ) (v : i ∈ range (d+1)) :=
    ((pow_pair a b (Nat.le_of_lt_succ (mem_range.mp v))).mul
      (pow_pair g k (Nat.le_of_lt_succ (mem_range.mp u)))).smul (int_coeff h l i j)
  have m := jet_sum (z:=z) (range (e+1)) (fun j t ↦ ∑ i ∈ range (d+1),f j i t)
    a.scale (fun j u ↦ jet_sum (range (d+1)) (f j) a.scale (one j u))
  simp only [card_range,Nat.cast_add,Nat.cast_one] at m
  exact m

end
end A366724.GroveYard
#print axioms A366724.GroveYard.int_coeff
#print axioms A366724.GroveYard.jet_sum
#print axioms A366724.GroveYard.jet
end

/- YardArithmetic -/
section
namespace A366724.GroveYard
open Finset Polynomial Orchid GroveRind Filter
open scoped Topology
noncomputable section

open GroveSeam
variable {z : GroveRind.Basis} {L H U V W : ℝ} {N d e n : ℕ} {p : Poly} {x y : ℂ → ℂ}

theorem arithmetic (z₀ : z 0=1) (cx : Cover z N L U x) (cy : Cover z N L V y)
    (b : GroveMyrtle.integral p) (h : GroveMyrtle.box p H) (dx₀ : dx p ≤ d) (dy₀ : dy p ≤ e)
    (m : n ≤ N) (zero : ∀ i < n, iteratedDeriv i (line p x y) 0=0)
    (nonzero : iteratedDeriv n (line p x y) 0 ≠ 0)
    (w : 1 ≤ W) (k : quota (loadB N d e H U V) L n ≤ W) :
    1 ≤ ‖iteratedDeriv n (line p x y) 0‖ * ((den:ℝ)^n * (U^d*V^e)*(2^25*W^6)) := by
  obtain ⟨A,B,a,f,l,i,r⟩ := norm_cover cx z₀
  obtain ⟨C,D,c,g,q,j,t⟩ := norm_cover cy z₀
  have s := ((jet d e b h a f c g).coef n m).mono k
  rw [term,lead dx₀ dy₀ cx.reg cy.reg f.reg g.reg r t zero] at s
  have den₀ : (den:ℂ) ≠ 0 := by exact_mod_cast (show den ≠ 0 by have := den_bounds.1;omega)
  have v := s.lower z₀ w (mul_ne_zero (pow_ne_zero _ den₀)
    (mul_ne_zero nonzero (mul_ne_zero (pow_ne_zero _ l) (pow_ne_zero _ q))))
  rw [norm_mul,norm_pow,Complex.norm_natCast,norm_mul,norm_mul,norm_pow,norm_pow] at v
  have hu := f.cap
  have hv := g.cap
  refine v.trans (le_trans (b:= (den:ℝ)^n *
    (‖iteratedDeriv n (line p x y) 0‖*(U^d*V^e))*(2^25*W^6)) ?_ (le_of_eq (by ring)))
  have hw := zero_le_one.trans w
  gcongr

theorem reduced {T : ℝ} (w : 1 ≤ W) (t : 1 ≤ T) (v : (den:ℝ)^n * (U^d*V^e) ≤ T)
    (j : 2^25 ≤ W)
    (l : 1 ≤ ‖iteratedDeriv n (line p x y) 0‖ * ((den:ℝ)^n * (U^d*V^e)*(2^25*W^6))) :
    1 ≤ ‖iteratedDeriv n (line p x y) 0‖ * (T*W^7) := by
  have w₀ := zero_le_one.trans w
  have t₀ := zero_le_one.trans t
  apply l.trans
  apply mul_le_mul_of_nonneg_left _ (norm_nonneg _)
  rw [show W^7=W*W^6 by ring]
  exact mul_le_mul v (mul_le_mul_of_nonneg_right j (by positivity)) (by positivity) t₀

end
end A366724.GroveYard
#print axioms A366724.GroveYard.arithmetic
#print axioms A366724.GroveYard.reduced
end

/- YardBill -/
section
namespace A366724.GroveYard
open Finset Polynomial Orchid GroveRind Filter
open scoped Topology
noncomputable section

open GroveKite

structure Bill (Z M q d e N a b : ℕ) : Prop where
  supply : Supply Z M q d e
  cheap : 10000*(d+e+N+1000) ≤ q
  xy : 8*(a*d+b*e) ≤ q

def heightBits (Z A : ℕ) := 1073741824*A^2*(Z^3)^2

variable {Z T M q d e A B N a b : ℕ}

theorem big_slot (s : 1048576 ≤ Z) (m : Z^14 ≤ d) : 1099511627776 ≤ d := by
  have r : 1099511627776 ≤ Z^2 :=
    le_trans (by decide +kernel : 1099511627776 ≤ (1048576:ℕ)^2) (Nat.pow_le_pow_left s 2)
  exact r.trans ((Nat.pow_le_pow_right (by omega) (by decide : 2 ≤ 14)).trans m)

theorem discount (s : Supply Z M q d e) (t : Z^3*N=16*d*e) :
    10000*(d+e+N+1000) ≤ q := by
  have h := s.z
  have r := big_slot h s.big
  have l := big_slot h s.wide
  have u := Nat.mul_le_mul_left d l
  have v := Nat.mul_le_mul_right e r
  have k : 1152921504606846976 ≤ Z^3 :=
    le_trans (by decide +kernel : 1152921504606846976 ≤ (1048576:ℕ)^3) (Nat.pow_le_pow_left h 3)
  have g := Nat.mul_le_mul_right N k
  rw [t,mul_assoc] at g
  have p := s.core
  linarith only [u,v,g,p,r,l,Nat.zero_le d,Nat.zero_le e,Nat.zero_le N]

theorem bill (h : Bands Z T M) (p : 0 < A) (m : 0 < B) (w : T*A*B ≤ 4*M) :
    Bill Z M (chip Z A B) (side Z B) (side Z A) (jets Z A B)
      (heightBits Z A) (heightBits Z B) := by
  have s := h.supply p m w
  refine ⟨s,discount s ?_,?_⟩
  · rw [mul_assoc 16 (side _ _),GroveKite.product,jets]
    ring
  have l : (2:ℕ)^55 ≤ Z^8 := by
    apply le_trans _ (Nat.pow_le_pow_right h.one.le (by decide : 3 ≤ 8))
    exact le_trans (by decide +kernel) (Nat.pow_le_pow_left h.big 3)
  apply Nat.le_of_mul_le_mul_left _ (by decide : 0 < 2097152)
  rw [← s.core,GroveKite.product]
  have t := Nat.mul_le_mul_right (Z^20*(A*B)^2) l
  unfold side heightBits
  linarith only [t]

end
end A366724.GroveYard
#print axioms A366724.GroveYard.discount
#print axioms A366724.GroveYard.bill
end

/- YardPowers -/
section
namespace A366724.GroveYard
open Finset Polynomial Orchid GroveRind Filter
open scoped Topology
noncomputable section

structure Cut (Z : ℕ) (x : ℝ) (k : ℕ) : Prop where
  lo : 0 ≤ x
  hi : x ≤ (Z:ℝ)^k

variable {Z k l : ℕ} {x y : ℝ}

theorem Cut.bump (a : Cut Z x k) (p : 1 ≤ (Z:ℝ)) (s : k ≤ l) : Cut Z x l :=
  ⟨a.lo,a.hi.trans (pow_le_pow_right₀ p s)⟩

theorem Cut.product (a : Cut Z x k) (b : Cut Z y l) : Cut Z (x*y) (k+l) :=
  ⟨mul_nonneg a.lo b.lo,by
    rw [pow_add]
    exact mul_le_mul a.hi b.hi b.lo (a.lo.trans a.hi)⟩

theorem Cut.power (a : Cut Z x k) (n : ℕ) : Cut Z (x^n) (k*n) :=
  ⟨pow_nonneg a.lo n,by rw [pow_mul];exact pow_le_pow_left₀ a.lo a.hi _⟩

theorem Cut.two_base (s : 1048576 ≤ Z) : Cut Z 2 1 :=
  ⟨by norm_num,by rw [pow_one];exact_mod_cast (show 2 ≤ Z by omega)⟩

variable {M q d e N a b : ℕ}

namespace Bill

theorem room (h : Bill Z M q d e N a b) : N ≤ 32*q := by have := h.cheap;omega

theorem index (h : Bill Z M q d e N a b) {i : ℕ} (v : i ≤ 32*q) :
    Cut Z ((i:ℝ)+1) 135 :=
  ⟨by positivity,by exact_mod_cast (Nat.add_le_add_right v 1).trans h.supply.space⟩

theorem num (h : Bill Z M q d e N a b) : Cut Z den 4 := by
  have k : den ≤ Z^4 := le_trans den_bounds.2
    (le_trans (by decide +kernel : 2^64 ≤ (1048576:ℕ)^4)
      (Nat.pow_le_pow_left h.supply.z 4))
  exact ⟨by positivity,by exact_mod_cast k⟩

theorem rate (h : Bill Z M q d e N a b) : Cut Z (GroveRind.rate N (4*M)) 500 :=
  ⟨rate_pos _ (by positivity),
    (rate_step (by positivity) h.room).trans h.supply.cap_rate⟩

theorem table (h : Bill Z M q d e N a b) (j : ℕ) :
    Cut Z (GroveSeam.quota2 N (2^j)) (2*j+300) := by
  have f := Cut.two_base h.supply.z
  have c₀ : Cut Z 8 1 := ⟨by norm_num,by
    rw [pow_one]
    exact_mod_cast (show 8 ≤ Z by have := h.supply.z;omega)⟩
  have c₁ : Cut Z 16 1 := ⟨by norm_num,by
    rw [pow_one]
    exact_mod_cast (show 16 ≤ Z by have := h.supply.z;omega)⟩
  exact ((c₀.product ((c₁.product (h.num.power 2)).product
    ((f.power j).power 2))).product ((h.index h.room).power 2)).bump
      h.supply.real_base (by omega)

theorem fac (h : Bill Z M q d e N a b) {i : ℕ} (l : i ≤ N) :
    Cut Z i.factorial (135*i) := by
  have u := h.index (l.trans h.room)
  have z : Cut Z i 135 := ⟨by positivity,(le_add_of_nonneg_right zero_le_one).trans u.hi⟩
  exact ⟨by positivity,le_trans (b:= (i:ℝ)^i)
    (by exact_mod_cast Nat.factorial_le_pow i) (z.power _).hi⟩

end Bill

end
end A366724.GroveYard
#print axioms A366724.GroveYard.Cut.product
#print axioms A366724.GroveYard.Bill.index
#print axioms A366724.GroveYard.Bill.num
#print axioms A366724.GroveYard.Bill.rate
#print axioms A366724.GroveYard.Bill.table
#print axioms A366724.GroveYard.Bill.fac
end

/- YardLedger -/
section
namespace A366724.GroveYard
open Finset Polynomial Orchid GroveRind Filter
open scoped Topology
noncomputable section

open GroveKite
variable {Z M q d e N a b n : ℕ}

namespace Bill
theorem sum_budget (h : Bill Z M q d e N a b) (l : n ≤ N) :
    135+(135+(2*q+(135+((135+(135+(2*a+300))*d)+(135+(135+(2*b+300))*e)))))+
      500*n+135*n ≤ 3*q := by
  linarith only [h.xy,h.cheap,l,Nat.zero_le d,Nat.zero_le e,Nat.zero_le N]

theorem second_budget (h : Bill Z M q d e N a b) (l : n ≤ N) :
    4*n+((2*a+300)*d+(2*b+300)*e) ≤ q := by
  linarith only [h.xy,h.cheap,l,Nat.zero_le d,Nat.zero_le e,Nat.zero_le N]

theorem lifted (h : Bill Z M q d e N a b) (l : n ≤ N) :
    quota (loadB N d e ((Z:ℝ)^(2*q)) (GroveSeam.quota2 N (2^a)) (GroveSeam.quota2 N (2^b)))
      (GroveRind.rate N (4*M)) n ≤ (Z:ℝ)^(3*q) := by
  have c := h.cheap
  have x := h.index (i:=e) (by omega)
  have y := h.index (i:=d) (by omega)
  have k := h.index h.room
  have z : Cut Z ((Z:ℝ)^(2*q)) (2*q) := ⟨by positivity,le_rfl⟩
  have t := x.product (y.product (z.product (k.product
    ((k.product ((k.product (h.table a)).power d)).product
      (k.product ((k.product (h.table b)).power e))))))
  exact (((t.product (h.rate.power n)).product (h.fac l)).bump
    h.supply.real_base (h.sum_budget l)).hi

theorem factor (h : Bill Z M q d e N a b) (l : n ≤ N) :
    (den:ℝ)^n*((GroveSeam.quota2 N (2^a))^d*(GroveSeam.quota2 N (2^b))^e) ≤ (Z:ℝ)^q :=
  (((h.num.power n).product (((h.table a).power d).product ((h.table b).power e))).bump
    h.supply.real_base (h.second_budget l)).hi

theorem gap (h : Bill Z M q d e N a b) (l : n ≤ N) {x y : ℂ → ℂ} {z : GroveRind.Basis}
    {p : Poly} (g : z 0=1)
    (ux : GroveSeam.Cover z N (GroveRind.rate N (4*M)) (GroveSeam.quota2 N (2^a)) x)
    (uy : GroveSeam.Cover z N (GroveRind.rate N (4*M)) (GroveSeam.quota2 N (2^b)) y)
    (f : GroveMyrtle.integral p) (t : GroveMyrtle.box p ((Z:ℝ)^(2*q))) (u : dx p ≤ d) (v : dy p ≤ e)
    (m : ∀ i < n, iteratedDeriv i (line p x y) 0=0) (k : iteratedDeriv n (line p x y) 0 ≠ 0) :
    1 ≤ ‖iteratedDeriv n (line p x y) 0‖ * (Z:ℝ)^(22*q) := by
  have b₀ := h.supply.real_base
  have w := one_le_pow₀ (n:=3*q) b₀
  have e₀ := arithmetic g ux uy f t u v l m k w (h.lifted l)
  have p₀ : (2:ℝ)^25 ≤ (Z:ℝ)^(3*q) :=
    ((Cut.two_base h.supply.z).power 25 |>.bump b₀ (by have := h.cheap;omega)).hi
  have r := reduced w (one_le_pow₀ b₀) (h.factor l) p₀ e₀
  rwa [← pow_mul,← pow_add,show q+3*q*7=22*q by omega] at r

end Bill

end
end A366724.GroveYard
#print axioms A366724.GroveYard.Bill.lifted
#print axioms A366724.GroveYard.Bill.factor
#print axioms A366724.GroveYard.Bill.gap
end

/- YardLower -/
section
namespace A366724.GroveYard
open Finset Polynomial Orchid GroveRind Filter
open scoped Topology
noncomputable section

open GroveWisp GroveSeam GroveKite
variable {Z T m n : ℕ} {ι : Type} {w₀ u v : ι → ℤ}
    {a b c : ℚ} {M A B i j : ℤ} {r σ ρ : ℝ} {p : Poly}
    {x w : ℂ → ℂ} {z : GroveRind.Basis}

def Small (z : GroveRind.Basis) (A : ℕ) (x w : ℂ → ℂ) (s : ℝ) :=
  Height z (2^(536870912*A^2)) (x s) (w s)

theorem from_sample (g : Ready w₀ u v i j M A B Z T) (model : GroveRind.Model a b c)
    (h : RealCurve a b c x w r) (zero : z 0=1)
    (s : Sample x p i j σ ρ Z A.toNat B.toNat m n)
    (f : Small z A.toNat x w σ) (e : Small z B.toNat x w ρ) :
    1 ≤ ‖iteratedDeriv n (ray x p i j (m*σ) (m*ρ)) 0‖ *
      (Z:ℝ)^(22*chip Z A.toNat B.toNat) := by
  obtain ⟨a₀,b₀,l,mi,mj⟩ := g.control
  have h₁ := resample h.flow h.parameters model a₀ s.height f
  have h₂ := resample h.flow h.parameters model b₀ s.height e
  have ni : |((-i:ℤ):ℝ)| ≤ 4*(M.toNat:ℝ) := by rw [Int.cast_neg,abs_neg];exact mi
  exact (bill g.bands a₀ b₀ l).gap s.index.le zero
    (cover h.flow model mj h₁ _) (cover h.flow model ni h₂ _)
    s.whole s.box s.px s.py s.prior s.above

def total {ι : Type} [Fintype ι] (u : ι → ℤ) (f : ι → ℝ) :=
  ∑ i, u i*f i

theorem total_small [Fintype ι] (card : Fintype.card ι ≤ 5)
    (g : Sprig.Peak u A) (pos : 0 < A)
    (model : GroveRind.Model a b c) (h : RealCurve a b c x w r)
    {f : ι → ℝ} (b : ∀ i, Height z (2^65536) (x (f i)) (w (f i))) :
    Small z A.toNat x w (total u f) := by
  have e (i : ι) : (u i).natAbs ≤ A.toNat := by
    have k := g.bound i
    rw [Int.abs_eq_natAbs] at k
    omega
  exact combine_five h.flow h.parameters model card (by omega : 0 < A.toNat) e _ b

end
end A366724.GroveYard
#print axioms A366724.GroveYard.from_sample
#print axioms A366724.GroveYard.total_small
end
end
