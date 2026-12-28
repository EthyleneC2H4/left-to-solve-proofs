import HelixObstruction
import KeelModel

/- WeldBasis -/
section
namespace A366724.Weld
open Finset 
noncomputable section

open Helix
variable {p n : ℕ} {U V Z c s e j : ℤ}

structure Frame where
  d : ℤ
  e : ℤ
  f : ℤ
  g : ℤ
  h : ℤ
  k : ℤ

namespace Frame
variable (r : Frame)
def D (x y : ℤ) := x^2+r.d*x*y+r.e*y^2
def W (x y : ℤ) := r.f*x*y+r.g*y^2
def Q (x y : ℤ) := r.h*x*y+r.k*y^2
def pair := r.f*r.k-r.g*r.h
def res := r.g^2-r.d*r.f*r.g+r.e*r.f^2

theorem divide (h : Reduced U V) (hp : p.Prime) (f : (p:ℤ) ∣ r.D U V)
    (g : (p:ℤ) ∣ r.W U V) (k : (p:ℤ) ∣ r.Q U V) (i j : ℤ) :
    (p:ℤ) ∣ i*r.pair+j*r.res := by
  have t : (p:ℤ) ∣ r.pair*V^3 := by
    rw [show r.pair*V^3=(r.f*V)*r.Q U V-(r.h*V)*r.W U V by unfold pair W Q;ring]
    exact dvd_sub (dvd_mul_of_dvd_right k _) (dvd_mul_of_dvd_right g _)
  have l : (p:ℤ) ∣ r.res*V^3 := by
    rw [show r.res*V^3=r.f^2*V*r.D U V-
      (r.f*U+(r.d*r.f-r.g)*V)*r.W U V by unfold D res W;ring]
    exact dvd_sub (dvd_mul_of_dvd_right f _) (dvd_mul_of_dvd_right g _)
  have z : (p:ℤ) ∣ (i*r.pair+j*r.res)*V^3 := by
    rw [add_mul,mul_assoc,mul_assoc j]
    exact dvd_add (dvd_mul_of_dvd_right t _) (dvd_mul_of_dvd_right l _)
  have a := Nat.prime_iff_prime_int.mp hp
  rcases a.dvd_or_dvd z with v|v
  · exact v
  have b := a.dvd_of_dvd_pow v
  have w : (p:ℤ) ∣ U^2 := by
    rw [show U^2=r.D U V-(r.d*U+r.e*V)*V by unfold D;ring]
    exact dvd_sub f (dvd_mul_of_dvd_right b _)
  exact (h.bar p hp ((ZMod.intCast_zmod_eq_zero_iff_dvd _ p).mpr
    (a.dvd_of_dvd_pow w)) ((ZMod.intCast_zmod_eq_zero_iff_dvd _ p).mpr b)).elim

end Frame

end
end A366724.Weld
#print axioms A366724.Weld.Frame.divide
end

/- WeldBarrier -/
section
namespace A366724.Weld
open Finset 
noncomputable section

open Helix
variable {p n : ℕ} {U V Z c s e j : ℤ}

variable {q : ℤ} {r : Frame}

theorem except_three (l : q%3=1) (s : jacobiSym q p= -1) : p ≠ 3 := by
  intro h
  subst p
  rw [jacobiSym.mod_left] at s
  rw [show q%((3:ℕ):ℤ)=1 from l] at s
  norm_num at s

def Sparse (r : Frame) := ∃ i j : ℤ, ∃ l k : ℕ, i*r.pair+j*r.res=2^l*3^k

theorem incompatible (h : Reduced U V) (a : Sparse r)
    (w : r.Q U V^2-q*Z^2=r.D U V*r.W U V)
    (s : c=64 ∨ c= -64) (t : r.D U V=c*n)
    (l : q%3=1) (b : Odd n) (j : jacobiSym q n= -1) : False := by
  apply reciprocity (X:=r.Q U V) (Y:=Z) (W:=c*r.W U V) _ _ j
  · intro p hp g y k
    have f := except_three l g
    have e : p ≠ 2 := by rintro rfl;rw [Nat.odd_iff] at b;omega
    have c₀ : ¬ (p:ℤ) ∣ c := by
      intro d
      have x : p ∣ 2^6 := by
        rw [show 2^6=(64:ℕ) by decide]
        rcases s with rfl|rfl
        · exact_mod_cast d
        rw [dvd_neg] at d
        exact_mod_cast d
      exact e ((Nat.prime_dvd_prime_iff_eq hp (by decide)).mp (hp.dvd_of_dvd_pow x))
    have h₀ := ((Nat.prime_iff_prime_int.mp hp).dvd_or_dvd k).resolve_left c₀
    have h₁ : (p:ℤ) ∣ r.D U V := by rw [t];exact dvd_mul_of_dvd_right (by exact_mod_cast y) _
    have h₂ := (split (X:=r.Q U V) (Y:=Z) hp g
      (by rw [w];exact dvd_mul_of_dvd_left h₁ _)).1
    obtain ⟨i,k,l,u,v⟩ := a
    have z := r.divide h hp h₁ h₀ h₂ i k
    rw [v] at z
    have y : p ∣ 2^l*3^u := by exact_mod_cast z
    rcases hp.dvd_or_dvd y with m|m
    · exact (e ((Nat.prime_dvd_prime_iff_eq hp (by decide)).mp (hp.dvd_of_dvd_pow m))).elim
    exact (f ((Nat.prime_dvd_prime_iff_eq hp (by decide)).mp (hp.dvd_of_dvd_pow m))).elim
  rw [w,t]
  ring

end
end A366724.Weld
#print axioms A366724.Weld.except_three
#print axioms A366724.Weld.incompatible
end

/- WeldPairing -/
section
namespace A366724.Weld
open Finset 
noncomputable section

open Helix
variable {p n : ℕ} {U V W Z c s e j : ℤ}

theorem reciprocity (hp : p.Prime) (f : p%4=1) (b : Odd n)
    (k : c=64 ∨ c= -64) (u : W=c*n) (e : (W:ZMod p) ≠ 0)
    (v : IsSquare (W:ZMod p)) : jacobiSym (p:ℤ) n=1 := by
  let : Fact p.Prime := ⟨hp⟩
  have a : IsSquare (c:ZMod p) := by
    have m : IsSquare (64:ZMod p) := ⟨8,by ring⟩
    rcases k with rfl|rfl
    · simpa
    rw [show ((-64:ℤ):ZMod p)=(-1)*64 by push_cast;ring]
    exact (ZMod.exists_sq_eq_neg_one_iff.mpr (by omega)).mul m
  rw [u,Int.cast_mul] at e v
  have z : IsSquare ((n:ℤ):ZMod p) := by
    have t := a.inv.mul v
    rwa [← mul_assoc,inv_mul_cancel₀ (left_ne_zero_of_mul e),one_mul] at t
  rw [jacobiSym.quadratic_reciprocity_one_mod_four f b,← jacobiSym.legendreSym.to_jacobiSym]
  exact (legendreSym.eq_one_iff _ (right_ne_zero_of_mul e)).mpr z

variable {q : ℤ} {r : Frame}

theorem reject (h : Reduced U V) (a : Sparse r)
    (w : r.Q U V^2-q*Z^2=r.D U V*r.W U V)
    (l : q%3=1) (d : r.D U V%512=320) (hp : p.Prime) (f : p%4=1)
    (e : (r.D U V:ZMod p) ≠ 0) (v : IsSquare (r.D U V:ZMod p))
    (g : q=2*(p:ℤ) ∨ q=(-2)*(p:ℤ) ∧ 0 < r.D U V) : False := by
  let n := (r.D U V/64).natAbs
  obtain ⟨c,r₁,j,k⟩ : ∃ c : ℤ, (c=64 ∨ c= -64) ∧ r.D U V=c*n ∧
      (n%8=5 ∨ n%8=3 ∧ r.D U V < 0) := by
    by_cases m : 0 ≤ r.D U V
    · exact ⟨64,Or.inl rfl,by unfold n;omega,Or.inl (by unfold n;omega)⟩
    exact ⟨-64,Or.inr rfl,by unfold n;omega,Or.inr ⟨by unfold n;omega,by omega⟩⟩
  have b : Odd n := Nat.odd_iff.mpr (by omega)
  have y := reciprocity hp f b r₁ j e v
  apply incompatible h a w r₁ j l b
  rcases g with g|⟨g,z⟩
  · rw [g,jacobiSym.mul_left,y,mul_one,jacobiSym.mod_right _ b,
      show 4*Int.natAbs 2=8 by decide]
    rcases k with t|⟨t,_⟩ <;> rw [t] <;> norm_num
  rw [g,jacobiSym.mul_left,y,mul_one,jacobiSym.mod_right _ b,
      show 4*Int.natAbs (-2)=8 by decide,show n%8=5 by omega]
  norm_num

end
end A366724.Weld
#print axioms A366724.Weld.reciprocity
#print axioms A366724.Weld.reject
end

/- WeldTrial -/
section
namespace A366724.Weld
open Finset 
noncomputable section

open Helix
variable {p n : ℕ} {U V W Z c s e j : ℤ}

def quart (a b c x y : ℤ) := y*(x^3+a*x^2*y+b*x*y^2+c*y^3)
def eqn (a b c : ℤ) (x : ℚ) := x^3+a*x^2+b*x+c

structure Trial (r : Frame) (a b c q m k : ℤ) (p : ℕ) : Prop where
  prime : p.Prime
  mod4 : p%4=1
  mod3 : q%3=1
  direction : q=2*(p:ℤ) ∨ q=(-2)*(p:ℤ) ∧ r.d^2<4*r.e
  linear : 16 ∣ r.d
  residue : (24^2+r.d*24+r.e)%512=320
  left : (p:ℤ) ∣ r.d-2*k
  right : (p:ℤ) ∣ r.e-k^2
  away : jacobiSym (quart a b c (-k) 1) p= -1
  cut : Sparse r
  identity : ∀ x y, r.Q x y^2-q*m^2*quart a b c x y=r.D x y*r.W x y

variable {r : Frame} {a b q m k : ℤ}

theorem positive (v : V ≠ 0) (h : r.d^2 < 4*r.e) : 0 < r.D U V := by
  unfold Frame.D
  linarith only [mul_lt_mul_of_pos_right h (sq_pos_of_ne_zero v),sq_nonneg (2*U+r.d*V)]

theorem Trial.at_prime (h : Trial r a b c q m k p) (u : Reduced U V)
    (w : Z^2=quart a b c U V) :
    (r.D U V:ZMod p) ≠ 0 ∧ IsSquare (r.D U V:ZMod p) := by
  let : Fact p.Prime := ⟨h.prime⟩
  have f := (ZMod.intCast_zmod_eq_zero_iff_dvd _ p).mpr h.left
  have g := (ZMod.intCast_zmod_eq_zero_iff_dvd _ p).mpr h.right
  push_cast at f g
  have l : (r.D U V:ZMod p)=(U+k*(V:ZMod p))^2 := by
    unfold Frame.D
    push_cast
    rw [sub_eq_zero.mp f,sub_eq_zero.mp g]
    ring
  rw [l]
  refine ⟨?_,⟨_,sq _⟩⟩
  intro t
  have y := eq_neg_of_add_eq_zero_left (eq_zero_of_pow_eq_zero t)
  have z : (V:ZMod p) ≠ 0 := fun e ↦ u.bar p h.prime (by rw [y,e,mul_zero,neg_zero]) e
  have e := congrArg (Int.cast : ℤ → ZMod p) w
  apply ZMod.nonsquare_of_jacobiSym_eq_neg_one h.away
  refine ⟨(Z:ZMod p)/(V:ZMod p)^2,?_⟩
  rw [← sq,div_pow,eq_div_iff (pow_ne_zero 2 (pow_ne_zero 2 z))]
  unfold quart at e ⊢
  push_cast at e ⊢
  rw [e,y]
  ring

theorem Trial.at_two (h : Trial r a b c q m k p) (v : Odd V) (i : U%32=(24*V)%32) :
    r.D U V%512=320 := by
  have j : 32 ∣ U-24*V := by omega
  obtain ⟨b,y⟩ := j
  obtain ⟨m,f⟩ := h.linear
  obtain ⟨l,g⟩ := Keel.odds v
  have t := h.residue
  have h₁ : r.D U V=(24^2+r.d*24+r.e)*V^2+32^2*b^2+32*b*V*(48+r.d) := by
    unfold Frame.D
    rw [show U=24*V+32*b by omega]
    ring
  rw [h₁,g,show 24^2+r.d*24+r.e=512*((24^2+r.d*24+r.e)/512)+320 by omega,f]
  ring_nf
  omega

end
end A366724.Weld
#print axioms A366724.Weld.positive
#print axioms A366724.Weld.Trial.at_prime
#print axioms A366724.Weld.Trial.at_two
end

/- WeldEnd -/
section
namespace A366724.Weld
open Finset 
noncomputable section

open Helix
variable {p n : ℕ} {U V W Z c s e j : ℤ}

variable {r : Frame} {a b q m k : ℤ} {x y : ℚ}

theorem Trial.stop (h : Trial r a b c q m k p) (u : Reduced U V)
    (w : Z^2=quart a b c U V) (v : Odd V) (i : U%32=(24*V)%32) : False := by
  have e : r.Q U V^2-q*(m*Z)^2=r.D U V*r.W U V := by
    rw [mul_pow,w,← mul_assoc]
    exact h.identity U V
  obtain ⟨j,l⟩ := h.at_prime u w
  apply reject u h.cut e h.mod3 (h.at_two v i) h.prime h.mod4 j l
  exact h.direction.imp_right fun ⟨m,d⟩ ↦ ⟨m,positive (by rw [Int.odd_iff] at v;omega) d⟩

theorem shifted (s : j%32=8) (z : Sixteen (x-j)) :
    Odd (x.den:ℤ) ∧ x.num%32=(24*(x.den:ℤ))%32 := by
  have h : Reduced x.num x.den := by
    unfold Reduced
    rw [Int.natAbs_natCast]
    exact x.reduced
  obtain ⟨a,b,g,c,d⟩ := z
  have f : (x.num-j*x.den)*b=16*(a*(x.den:ℤ)) := by
    apply Int.cast_injective (α:=ℚ)
    push_cast
    rw [← Rat.mul_den_eq_num]
    linear_combination (x.den:ℚ)*d
  have v : Odd (x.den:ℤ) := by
    by_contra s
    rw [Int.odd_iff] at s
    have l : ((x.den:ℤ):ZMod 2)=0 := (ZMod.intCast_zmod_eq_zero_iff_dvd _ 2).mpr (by omega)
    apply h.bar 2 (by decide) _ l
    have k := congrArg (Int.cast : ℤ → ZMod 2) f
    obtain ⟨i,rfl⟩ := c
    push_cast at k l
    rwa [l,show (16:ZMod 2)=0 by decide,show (2:ZMod 2)=0 by decide,
      mul_zero,sub_zero,zero_mul,zero_add,mul_one,zero_mul] at k
  obtain ⟨m,q,y⟩ := odd_mult f c (g.mul v)
  refine ⟨v,?_⟩
  have t : j=8+32*(j/32) := by omega
  rw [Int.odd_iff] at v q
  have l : j*x.den=8*x.den+32*((j/32)*x.den) := by
    calc
      _ = (8+32*(j/32))*x.den := congrArg (· * (x.den:ℤ)) t
      _ = _ := by ring
  omega

theorem Trial.deny (h : Trial r a b c q m k p)
    (e : y^2=eqn a b c x) (s : j%32=8) (z : Sixteen (x-j)) : False := by
  have d : Reduced x.num x.den := by
    unfold Reduced
    rw [Int.natAbs_natCast]
    exact x.reduced
  have w : IsSquare (quart a b c x.num x.den) := by
    apply Rat.isSquare_intCast_iff.mp
    refine ⟨y*x.den^2,?_⟩
    rw [← sq,mul_pow,e]
    unfold eqn quart
    push_cast
    rw [← Rat.mul_den_eq_num]
    ring
  obtain ⟨r,t⟩ := w
  obtain ⟨v,i⟩ := shifted s z
  exact h.stop d (Z:=r) (by rw [sq,t]) v i

end
end A366724.Weld
#print axioms A366724.Weld.Trial.stop
#print axioms A366724.Weld.shifted
#print axioms A366724.Weld.Trial.deny
end
