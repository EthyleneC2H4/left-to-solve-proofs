import PlumbFinal
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.Data.Nat.Factorization.Basic
import Mathlib.Data.Nat.Factorization.Defs
import Mathlib.Tactic.NormNum.LegendreSymbol
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.IntervalCases
import Mathlib.Tactic.Positivity
import Mathlib.Data.Int.ModEq

/- HelixEven -/
section
namespace A366724.Helix
open Finset 
noncomputable section

variable {p n m : ℕ} {q X Y W : ℤ}

theorem split (a : p.Prime) (s : jacobiSym q p= -1)
    (e : (p:ℤ) ∣ X^2-q*Y^2) : (p:ℤ) ∣ X ∧ (p:ℤ) ∣ Y := by
  let : Fact p.Prime := ⟨a⟩
  have h := (ZMod.intCast_zmod_eq_zero_iff_dvd _ p).mpr e
  push_cast at h
  have v : (Y:ZMod p)=0 := by
    by_contra k
    apply ZMod.nonsquare_of_jacobiSym_eq_neg_one s
    refine ⟨(X:ZMod p)/Y,?_⟩
    rw [← sq,div_pow,eq_div_iff (pow_ne_zero 2 k)]
    exact (sub_eq_zero.mp h).symm
  rw [v,zero_pow (by decide : (2:ℕ)≠0),mul_zero,sub_zero] at h
  exact ⟨(ZMod.intCast_zmod_eq_zero_iff_dvd _ p).mp (eq_zero_of_pow_eq_zero h),
    (ZMod.intCast_zmod_eq_zero_iff_dvd _ p).mp v⟩

def SmallShared (q : ℤ) (n : ℕ) (W : ℤ) : Prop :=
  ∀ p : ℕ, p.Prime → jacobiSym q p= -1 → p ∣ n → (p:ℤ) ∣ W → p^2 ∣ n ∧ ¬p^3 ∣ n

theorem SmallShared.reduce (h : SmallShared q n W) (hp : p.Prime) (e : n=p^2*m) :
    SmallShared q m W := by
  intro r hr jr rm t
  have w : r ∣ n := e.symm ▸ (dvd_mul_of_dvd_right rm (p^2))
  obtain ⟨a,b⟩ := h r hr jr w t
  have c : r ≠ p := by
    rintro rfl
    apply b
    rw [e,pow_succ]
    exact mul_dvd_mul_left _ rm
  have z := (Nat.coprime_primes hr hp).mpr c
  rw [e] at a
  exact ⟨((z.pow 2 2).dvd_of_dvd_mul_left a),
    fun f ↦ b (e.symm ▸ dvd_mul_of_dvd_right f (p^2))⟩

end
end A366724.Helix
#print axioms A366724.Helix.split
#print axioms A366724.Helix.SmallShared.reduce
end

/- HelixDescent -/
section
namespace A366724.Helix
open Finset 
noncomputable section

variable {p n m : ℕ} {q X Y W : ℤ}

theorem forced (w : SmallShared q n W) (a : p.Prime) (d : p ∣ n)
    (s : jacobiSym q p= -1) (e : X^2-q*Y^2=n*W) : p^2 ∣ n := by
  have h : (p:ℤ) ∣ X^2-q*Y^2 := by
    rw [e]
    exact dvd_mul_of_dvd_left (by exact_mod_cast d) _
  obtain ⟨⟨r,u⟩,⟨t,v⟩⟩ := split a s h
  have l : (p:ℤ)^2 ∣ n*W := by
    refine ⟨r^2-q*t^2,?_⟩
    rw [← e,u,v]
    ring
  by_cases k : (p:ℤ) ∣ W
  · exact (w p a s d k).1
  have f : p^2 ∣ n*W.natAbs := by
    have z := Int.natAbs_dvd_natAbs.mpr l
    simpa only [Int.natAbs_mul,Int.natAbs_pow,Int.natAbs_natCast] using z
  have z : ¬p ∣ W.natAbs := by
    intro b
    apply k
    exact Int.natAbs_dvd_natAbs.mp (by simpa only [Int.natAbs_natCast])
  exact ((a.coprime_iff_not_dvd.mpr z).pow_left _).dvd_of_dvd_mul_right f

theorem reciprocity (w : SmallShared q n W) (e : X^2-q*Y^2=n*W)
    (s : jacobiSym q n= -1) : False := by
  induction n using Nat.strong_induction_on generalizing X Y with
  | h n ih =>
    obtain ⟨p,a,d,b⟩ := jacobiSym.eq_neg_one_at_prime_divisor_of_eq_neg_one s
    obtain ⟨m,rfl⟩ := forced w a d b e
    have mp : 0 < m := Nat.pos_of_ne_zero (by
      rintro rfl
      rw [mul_zero,jacobiSym.zero_right] at s
      contradiction)
    have pp : 0 < p := a.pos
    have lt : m < p^2*m := lt_mul_of_one_lt_left mp
      (one_lt_pow₀ a.one_lt (by decide : (2:ℕ) ≠ 0))
    rw [jacobiSym.mul_right' _ (pow_ne_zero _ pp.ne') mp.ne',sq,
      jacobiSym.mul_right' _ pp.ne' pp.ne',b] at s
    norm_num at s
    have h : (p:ℤ) ∣ X^2-q*Y^2 := by
      rw [e]
      exact dvd_mul_of_dvd_left (by exact_mod_cast d) _
    obtain ⟨⟨r,u⟩,⟨t,v⟩⟩ := split a b h
    apply ih m lt (X:=r) (Y:=t) (w.reduce a rfl) _ s
    apply mul_left_cancel₀ (by positivity : (p:ℤ)^2 ≠ 0)
    rw [u,v] at e
    push_cast at e
    linear_combination e

end
end A366724.Helix
#print axioms A366724.Helix.forced
#print axioms A366724.Helix.reciprocity
end

/- HelixSymbol -/
section
namespace A366724.Helix
open Finset 
noncomputable section

variable {p n m : ℕ} {q X Y W : ℤ}

theorem symbol (v : n%8=5) (w : (n:ZMod 17) ≠ 0) (c : IsSquare (n:ZMod 17)) :
    jacobiSym (-34) n= -1 := by
  let : Fact (Nat.Prime 17) := ⟨by decide⟩
  have o : Odd n := Nat.odd_iff.mpr (by omega)
  have a : jacobiSym (-2) n= -1 := by
    rw [jacobiSym.mod_right _ o,show 4*Int.natAbs (-2)=8 by decide,v]
    norm_num
  have b : jacobiSym (17:ℕ) n=1 := by
    rw [jacobiSym.quadratic_reciprocity_one_mod_four (by decide) o,
        ← jacobiSym.legendreSym.to_jacobiSym]
    apply (legendreSym.eq_one_iff _ (by simpa only [Int.cast_natCast])).mpr
    simpa only [Int.cast_natCast]
  rw [show (-34:ℤ)=(-2)*(17:ℕ) by decide,jacobiSym.mul_left,a,b,mul_one]

variable {U V Z : ℤ}

def D (x y : ℤ) := x^2+17696*x*y+375542848*y^2
def Q (x y : ℤ) := x^2-40048*x*y-786602816*y^2
def W' (x y : ℤ) := x^2-78208*x*y+1039160512*y^2
def P (x y : ℤ) := y*(x^3+5*x^2*y-3777839552*x*y^2-11667416867520*y^3)

theorem norm (h : Z^2=P U V) :
    Q U V^2-(-34)*(24*Z)^2=D U V*W' U V := by
  unfold D Q W'
  unfold P at h
  linear_combination 19584*h

theorem residue {U V : ℤ} (h : Odd V) (g : ∃ m : ℤ, Odd m ∧ U=16*m) :
    D U V % 512=320 := by
  obtain ⟨m,⟨k,rfl⟩,rfl⟩ := g
  obtain ⟨l,rfl⟩ := h
  have e : (2*l+1)^2%8=1 := by
    rcases Int.even_or_odd l with ⟨r,h⟩|⟨r,h⟩ <;> rw [h] <;> ring_nf <;> omega
  unfold D
  ring_nf at e ⊢
  omega

end
end A366724.Helix
#print axioms A366724.Helix.symbol
#print axioms A366724.Helix.norm
#print axioms A366724.Helix.residue
end

/- HelixPrime -/
section
namespace A366724.Helix
open Finset 
noncomputable section

variable {p n m : ℕ} {q X Y W : ℤ}
variable {U V Z : ℤ}

def Reduced (U V : ℤ) := Nat.Coprime U.natAbs V.natAbs

theorem Reduced.bar (h : Reduced U V) (p : ℕ) (f : p.Prime)
    (x : (U:ZMod p)=0) (y : (V:ZMod p)=0) : False := by
  have l : p ∣ U.natAbs := by
    simpa only [Int.natAbs_natCast] using Int.natAbs_dvd_natAbs.mpr
      ((ZMod.intCast_zmod_eq_zero_iff_dvd _ p).mp x)
  have r : p ∣ V.natAbs := by
    simpa only [Int.natAbs_natCast] using Int.natAbs_dvd_natAbs.mpr
      ((ZMod.intCast_zmod_eq_zero_iff_dvd _ p).mp y)
  exact f.ne_one ((h.of_dvd_left l).eq_one_of_dvd r)

theorem cast_D (U V : ℤ) (p : ℕ) :
    (D U V:ZMod p)=(U:ZMod p)^2+17696*U*V+375542848*V^2 := by
  unfold D
  push_cast
  rfl

theorem at17 (h : Reduced U V) (w : Z^2=P U V) (e : D U V=64*n) :
    (n:ZMod 17) ≠ 0 ∧ IsSquare (n:ZMod 17) := by
  let : Fact (Nat.Prime 17) := ⟨by decide⟩
  have l : ((U:ZMod 17)-9*V)^2=64*n := by
    have t := congrArg (Int.cast : ℤ → ZMod 17) e
    rw [cast_D] at t
    push_cast at t
    rw [← t,show (17696:ZMod 17)= -18 by decide,show (375542848:ZMod 17)=81 by decide]
    ring
  refine ⟨?_,⟨((U:ZMod 17)-9*V)/(8:ZMod 17),?_⟩⟩
  · intro r
    rw [r,mul_zero] at l
    have u := sub_eq_zero.mp (eq_zero_of_pow_eq_zero l)
    have g : (V:ZMod 17) ≠ 0 := fun t ↦ h.bar 17 (by decide) (by rw [u,t,mul_zero]) t
    have f := congrArg (Int.cast : ℤ → ZMod 17) w
    unfold P at f
    push_cast at f
    rw [u] at f
    have v : (Z:ZMod 17)^2=14*(V:ZMod 17)^4 := by
      rw [f,show (3777839552:ZMod 17)=0 by decide,
        show (11667416867520:ZMod 17)=15 by decide]
      have z : (9:ZMod 17)^3+5*9^2-0*9-15=14 := by decide
      linear_combination (V:ZMod 17)^4*z
    have m := ZMod.nonsquare_of_jacobiSym_eq_neg_one (by norm_num : jacobiSym 14 17= -1)
    apply m
    refine ⟨(Z:ZMod 17)/(V:ZMod 17)^2,?_⟩
    rw [← sq,div_pow,← pow_mul,v,mul_div_cancel_right₀ _ (pow_ne_zero 4 g)]
    norm_num
  rw [← sq,div_pow,l,mul_comm,show (8:ZMod 17)^2=64 by decide,mul_div_cancel_right₀ _ (by decide)]

end
end A366724.Helix
#print axioms A366724.Helix.Reduced.bar
#print axioms A366724.Helix.cast_D
#print axioms A366724.Helix.at17
end

/- HelixThree -/
section
namespace A366724.Helix
open Finset 
noncomputable section

variable {p n m : ℕ} {q X Y W : ℤ}
variable {U V Z : ℤ}

theorem three_dvd {x : ℤ} (v : 3 ∣ x^2) : 3 ∣ x := by
  exact (show Prime (3:ℤ) by norm_num).dvd_of_dvd_pow v

set_option maxHeartbeats 650000 in
theorem at3 (h : Reduced U V) (w : Z^2=P U V) (e : D U V=64*n) (t : 3 ∣ n) :
    3^2 ∣ n ∧ ¬3^3 ∣ n := by
  have l : 3 ∣ (U+V)^2 := by
    have a : (3:ℤ) ∣ D U V := by rw [e];exact dvd_mul_of_dvd_right (by exact_mod_cast t) _
    obtain ⟨k,y⟩ := a
    exact ⟨k-5898*U*V-125180949*V^2,by unfold D at y;linear_combination y⟩
  obtain ⟨r,v⟩ := three_dvd l
  have g : 64*(n:ℤ)=9*(r^2+5898*(r*V)+41725017*V^2) := by
    rw [← e,show U=3*r-V by omega]
    unfold D
    ring
  refine ⟨by norm_num;omega,?_⟩
  intro b
  have q : 3 ∣ r^2 := by
    obtain ⟨s,k⟩ := b
    rw [k] at g
    push_cast at g
    refine ⟨64*s-1966*r*V-13908339*V^2,?_⟩
    apply mul_left_cancel₀ (by decide : (9:ℤ) ≠ 0)
    linear_combination -g
  obtain ⟨k,f⟩ := three_dvd q
  have x : U=9*k-V := by omega
  have y : Z^2=9*(81*k^3*V+18*k^2*V^2-3777839559*k*V^3-1295959891996*V^4) := by
    rw [w,x]
    unfold P
    ring
  have c : 3 ∣ Z^2 := by omega
  obtain ⟨z,a⟩ := three_dvd c
  have j : z^2+V^4=3*(27*k^3*V+6*k^2*V^2-1259279853*k*V^3-431986630665*V^4) := by
    rw [a] at y
    apply mul_left_cancel₀ (by decide : (9:ℤ) ≠ 0)
    linear_combination y
  have d := congrArg (Int.cast : ℤ → ZMod 3) j
  push_cast at d
  rw [show (3:ZMod 3)=0 by decide,zero_mul] at d
  have bad : (V:ZMod 3)=0 := by
    have ok : ∀ u v : ZMod 3, u^2+v^4=0 → v=0 := by decide +kernel
    exact ok _ _ d
  apply h.bar 3 (by decide) _ bad
  rw [x]
  push_cast
  rw [bad,show (9:ZMod 3)=0 by decide,zero_mul,sub_zero]

end
end A366724.Helix
#print axioms A366724.Helix.three_dvd
#print axioms A366724.Helix.at3
end

/- HelixCommon -/
section
namespace A366724.Helix
open Finset 
noncomputable section

variable {p n m : ℕ} {q X Y W : ℤ}
variable {U V Z : ℤ}

theorem common (h : Reduced U V) (hp : p.Prime)
    (a : (p:ℤ) ∣ D U V) (b : (p:ℤ) ∣ W' U V) (c : (p:ℤ) ∣ Q U V) :
    p=2 ∨ p=3 := by
  have z : (p:ℤ) ∣ 497664*V^3 := by
    have k : (p:ℤ) ∣ 149774356150272*V^3 := by
      rw [show 149774356150272*V^3=(95904*V)*(D U V-Q U V)-(57744*V)*(D U V-W' U V) by
        unfold D Q W';ring]
      exact dvd_sub (dvd_mul_of_dvd_right (dvd_sub a c) _) (dvd_mul_of_dvd_right (dvd_sub a b) _)
    have l : (p:ℤ) ∣ 5020709687549706240*V^3 := by
      rw [show 5020709687549706240*V^3=95904^2*V*D U V-
        (95904*U+(17696*95904+663617664)*V)*(D U V-W' U V) by unfold D W';ring]
      exact dvd_sub (dvd_mul_of_dvd_right a _) (dvd_mul_of_dvd_right (dvd_sub a b) _)
    rw [show 497664*V^3=3873497745317*(149774356150272*V^3)-
      115551519*(5020709687549706240*V^3) by ring]
    exact dvd_sub (dvd_mul_of_dvd_right k _) (dvd_mul_of_dvd_right l _)
  have prime : Prime (p:ℤ) := Nat.prime_iff_prime_int.mp hp
  rcases prime.dvd_or_dvd z with f|f
  · have t : p ∣ 2^11*3^5 := by
      rw [show 2^11*3^5=(497664:ℕ) by decide]
      exact_mod_cast f
    rcases hp.dvd_or_dvd t with v|v
    · exact Or.inl ((Nat.prime_dvd_prime_iff_eq hp (by decide)).mp (hp.dvd_of_dvd_pow v))
    exact Or.inr ((Nat.prime_dvd_prime_iff_eq hp (by decide)).mp (hp.dvd_of_dvd_pow v))
  have v := prime.dvd_of_dvd_pow f
  have u : (p:ℤ) ∣ U^2 := by
    rw [show U^2=D U V-(17696*U+375542848*V)*V by unfold D;ring]
    exact dvd_sub a (dvd_mul_of_dvd_right v _)
  exact (h.bar p hp ((ZMod.intCast_zmod_eq_zero_iff_dvd _ p).mpr
    (prime.dvd_of_dvd_pow u)) ((ZMod.intCast_zmod_eq_zero_iff_dvd _ p).mpr v)).elim

end
end A366724.Helix
#print axioms A366724.Helix.common
end

/- HelixStop -/
section
namespace A366724.Helix
open Finset 
noncomputable section

variable {p n m : ℕ} {q X Y W : ℤ}
variable {U V Z : ℤ}

theorem positive (v : Odd V) : 0 < D U V := by
  have r : V ≠ 0 := by obtain ⟨k,r⟩ := v;omega
  unfold D
  linarith only [sq_nonneg (U+8848*V),sq_pos_of_ne_zero r]

theorem ready (h : Reduced U V) (w : Z^2=P U V) (e : D U V=64*n) (t : n%8=5) :
    SmallShared (-34) n (64*W' U V) := by
  intro p hp s b c
  have odd : p ≠ 2 := by rintro rfl;omega
  have nd : ¬(p:ℤ) ∣ 64 := by
    intro m
    have d : p ∣ 2^6 := by rw [show 2^6=(64:ℕ) by decide];exact_mod_cast m
    exact odd ((Nat.prime_dvd_prime_iff_eq hp (by decide)).mp (hp.dvd_of_dvd_pow d))
  have g := ((Nat.prime_iff_prime_int.mp hp).dvd_or_dvd c).resolve_left nd
  have a : (p:ℤ) ∣ D U V := by
    rw [e];exact dvd_mul_of_dvd_right (by exact_mod_cast b) _
  have q := (split (X:=Q U V) (Y:=24*Z) hp s
    (by rw [norm w];exact dvd_mul_of_dvd_left a _)).1
  have r := (common h hp a g q).resolve_left odd
  subst p
  exact at3 h w e b

theorem forbidden (h : Reduced U V) (w : Z^2=P U V) (p : Odd V)
    (k : ∃ m : ℤ, Odd m ∧ U=16*m) : False := by
  have s := residue p k
  have r := positive (U:=U) p
  let n := (D U V/64).toNat
  have t : n%8=5 := by unfold n;omega
  have e : D U V=64*n := by unfold n;omega
  obtain ⟨b,c⟩ := at17 h w e
  apply reciprocity (X:=Q U V) (Y:=24*Z) (ready h w e t) _ (symbol t b c)
  rw [norm w,e]
  ring

end
end A366724.Helix
#print axioms A366724.Helix.positive
#print axioms A366724.Helix.ready
#print axioms A366724.Helix.forbidden
end

/- HelixRational -/
section
namespace A366724.Helix
open Finset 
noncomputable section

variable {p n m : ℕ} {q X Y W : ℤ}
variable {U V Z : ℤ}

def E (x : ℚ) := x^3+5*x^2-3777839552*x-11667416867520

def Sixteen (x : ℚ) := ∃ r s : ℤ, Odd r ∧ Odd s ∧ x*s=16*r

theorem odd_mult {x y z : ℤ} (e : x*y=16*z) (o : Odd y) (p : Odd z) :
    ∃ m : ℤ, Odd m ∧ x=16*m := by
  have m : x%32=16 := by
    have f : (x:ZMod 32)*y=16 := by
      obtain ⟨k,t⟩ := p
      have v := congrArg (Int.cast : ℤ → ZMod 32) e
      rw [t] at v
      push_cast at v
      rw [v,mul_add,← mul_assoc,show (16:ZMod 32)*2=0 by decide]
      ring
    have l : (x:ZMod 32)=16 := by
      have s : ∀ r t : ZMod 32, r*(2*t+1)=16 → r=16 := by decide +kernel
      obtain ⟨k,rfl⟩ := o
      push_cast at f
      exact s _ _ f
    have v : (x:ZMod 32)=((16:ℤ):ZMod 32) := by simpa using l
    have u := (ZMod.intCast_eq_intCast_iff _ _ _).mp v
    change x%32=16%32 at u
    omega
  exact ⟨x/16,Int.odd_iff.mpr (by omega),by omega⟩

theorem closed (x y : ℚ) (e : y^2=E x) (z : Sixteen x) : False := by
  have h : Reduced x.num x.den := by
    unfold Reduced
    rw [Int.natAbs_natCast]
    exact x.reduced
  have k : IsSquare (P x.num x.den) := by
    apply Rat.isSquare_intCast_iff.mp
    refine ⟨y*x.den^2,?_⟩
    rw [← sq,mul_pow,e]
    unfold E P
    push_cast
    rw [← Rat.mul_den_eq_num]
    ring
  obtain ⟨r,t⟩ := k
  obtain ⟨i,j,b,c,d⟩ := z
  have f : x.num*j=16*(i*(x.den:ℤ)) := by
    apply Int.cast_injective (α:=ℚ)
    push_cast
    rw [← Rat.mul_den_eq_num]
    linear_combination (x.den:ℚ)*d
  have u : (x.num:ZMod 2)=0 := by
    obtain ⟨l,rfl⟩ := c
    have a := congrArg (Int.cast : ℤ → ZMod 2) f
    push_cast at a
    rwa [show (16:ZMod 2)=0 by decide,show (2:ZMod 2)=0 by decide,zero_mul,zero_add,
      mul_one,zero_mul] at a
  have v : Odd (x.den:ℤ) := by
    apply Int.odd_iff.mpr
    have j : ¬ (2:ℤ) ∣ x.den := fun a ↦ h.bar 2 (by decide) u
      ((ZMod.intCast_zmod_eq_zero_iff_dvd _ 2).mpr a)
    omega
  exact forbidden h (Z:=r) (by rw [sq,t]) v (odd_mult f c (b.mul v))

end
end A366724.Helix
#print axioms A366724.Helix.odd_mult
#print axioms A366724.Helix.closed
end
