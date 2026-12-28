import WeldObstruction
import Mathlib.NumberTheory.LucasPrimality
import Mathlib.Tactic.NormNum.PowMod

/- BirchBarrier -/
section
namespace A366724.Birch
open Finset 
noncomputable section

open Helix Weld
variable {p n : ℕ} {U V W Z q c s e j : ℤ} {r : Frame}

def Clear (q : ℤ) (r : Frame) := ∃ i j : ℤ,
  ∀ p : ℕ, p.Prime → p ≠ 2 → jacobiSym q p= -1 → ¬ (p:ℤ) ∣ i*r.pair+j*r.res

theorem prevent (h : Reduced U V) (a : Clear q r)
    (w : r.Q U V^2-q*Z^2=r.D U V*r.W U V)
    (s : c=64 ∨ c= -64) (t : r.D U V=c*n)
    (b : Odd n) (j : jacobiSym q n= -1) : False := by
  apply Helix.reciprocity (X:=r.Q U V) (Y:=Z) (W:=c*r.W U V) _ _ j
  · intro p hp g y k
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
    obtain ⟨i,j,h'⟩ := a
    exact (h' p hp e g (r.divide h hp h₁ h₀ h₂ i j)).elim
  rw [w,t]
  ring

theorem negative (h : Reduced U V) (a : Clear q r)
    (w : r.Q U V^2-q*Z^2=r.D U V*r.W U V)
    (d : r.D U V%512=320) (hp : p.Prime) (f : p%4=1)
    (e : (r.D U V:ZMod p) ≠ 0) (v : IsSquare (r.D U V:ZMod p))
    (g : q=2*(p:ℤ) ∨ q=(-2)*(p:ℤ) ∧ 0 < r.D U V) : False := by
  let n := (r.D U V/64).natAbs
  obtain ⟨c,r₁,j,k⟩ : ∃ c : ℤ, (c=64 ∨ c= -64) ∧ r.D U V=c*n ∧
      (n%8=5 ∨ n%8=3 ∧ r.D U V < 0) := by
    by_cases m : 0 ≤ r.D U V
    · exact ⟨64,Or.inl rfl,by unfold n;omega,Or.inl (by unfold n;omega)⟩
    exact ⟨-64,Or.inr rfl,by unfold n;omega,Or.inr ⟨by unfold n;omega,by omega⟩⟩
  have b : Odd n := Nat.odd_iff.mpr (by omega)
  have y := Weld.reciprocity hp f b r₁ j e v
  apply prevent h a w r₁ j b
  rcases g with g|⟨g,z⟩
  · rw [g,jacobiSym.mul_left,y,mul_one,jacobiSym.mod_right _ b,
      show 4*Int.natAbs 2=8 by decide]
    rcases k with t|⟨t,_⟩ <;> rw [t] <;> norm_num
  rw [g,jacobiSym.mul_left,y,mul_one,jacobiSym.mod_right _ b,
      show 4*Int.natAbs (-2)=8 by decide,show n%8=5 by omega]
  norm_num

end
end A366724.Birch
#print axioms A366724.Birch.prevent
#print axioms A366724.Birch.negative
end

/- BirchTrial -/
section
namespace A366724.Birch
open Finset 
noncomputable section

open Helix Weld
variable {p n : ℕ} {U V W Z c s e j : ℤ}
structure Witness (r : Frame) (a b c q m k : ℤ) (p : ℕ) : Prop where
  prime : p.Prime
  mod4 : p%4=1
  direction : q=2*(p:ℤ) ∨ q=(-2)*(p:ℤ) ∧ r.d^2<4*r.e
  linear : 16 ∣ r.d
  residue : (24^2+r.d*24+r.e)%512=320
  left : (p:ℤ) ∣ r.d-2*k
  right : (p:ℤ) ∣ r.e-k^2
  away : jacobiSym (quart a b c (-k) 1) p= -1
  cut : Clear q r
  identity : ∀ x y, r.Q x y^2-q*m^2*quart a b c x y=r.D x y*r.W x y

variable {r : Frame} {a b q m k : ℤ} {x y : ℚ}

theorem Witness.at_prime (h : Witness r a b c q m k p) (u : Reduced U V)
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

theorem Witness.at_two (h : Witness r a b c q m k p) (v : Odd V) (i : U%32=(24*V)%32) :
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

theorem Witness.stop (h : Witness r a b c q m k p) (u : Reduced U V)
    (w : Z^2=quart a b c U V) (v : Odd V) (i : U%32=(24*V)%32) : False := by
  have e : r.Q U V^2-q*(m*Z)^2=r.D U V*r.W U V := by
    rw [mul_pow,w,← mul_assoc]
    exact h.identity U V
  obtain ⟨j,l⟩ := h.at_prime u w
  apply negative u h.cut e (h.at_two v i) h.prime h.mod4 j l
  exact h.direction.imp_right fun ⟨m,d⟩ ↦ ⟨m,Weld.positive (by rw [Int.odd_iff] at v;omega) d⟩

theorem Witness.deny (h : Witness r a b c q m k p)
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
  obtain ⟨v,i⟩ := Weld.shifted s z
  exact h.stop d (Z:=r) (by rw [sq,t]) v i

end
end A366724.Birch
#print axioms A366724.Birch.Witness.at_prime
#print axioms A366724.Birch.Witness.at_two
#print axioms A366724.Birch.Witness.stop
#print axioms A366724.Birch.Witness.deny
end

/- BirchPrime -/
section
namespace A366724.Birch
open Finset 
noncomputable section

def rem (a p : ℕ) : ℕ → ℕ → ℕ
  | 0,_ => 1%p
  | k+1,n => ((rem a p k (n/2))^2*a^(n%2))%p

theorem rem_eq (a p k n : ℕ) (l : n < 2^k) : rem a p k n=a^n%p := by
  induction k generalizing n with
  | zero =>
    rw [show n=0 by simp at l;omega,rem,pow_zero]
  | succ k ih =>
    rw [pow_succ] at l
    rw [rem,ih _ (by omega)]
    have g := ((Nat.mod_modEq (a^(n/2)) p).pow 2).mul_right (a^(n%2))
    rw [← pow_mul,← pow_add,show n/2*2+n%2=n by omega] at g
    exact g

theorem power {p a n : ℕ} (s : 1 < p) :
    (a:ZMod p)^n=1 ↔ a^n%p=1 := by
  rw [← Nat.cast_pow,← Nat.cast_one (R:=ZMod p),ZMod.natCast_eq_natCast_iff]
  exact show a^n%p=1%p ↔ _ from by rw [Nat.mod_eq_of_lt s]

theorem not_power {p a n : ℕ} (s : 1 < p) (e : a^n%p ≠ 1) : (a:ZMod p)^n ≠ 1 :=
  mt (power s).mp e

set_option maxHeartbeats 1500000 in
set_option maxRecDepth 21000 in
theorem prime43 : Nat.Prime 43568534153 := by
  apply lucas_primality _ ((3:ℕ):ZMod _)
  · apply (power (by decide)).mpr
    rw [← rem_eq _ _ 41 _ (by decide)]
    decide +kernel
  intro q h t
  rw [show 43568534153-1=2^3*(11*(13*38084383)) by decide] at t
  have f : q=2 ∨ q=11 ∨ q=13 ∨ q=38084383 := by
    rw [h.dvd_mul,h.dvd_mul,h.dvd_mul] at t
    rcases t with r|r|r|r
    · exact Or.inl ((Nat.prime_dvd_prime_iff_eq h (by decide)).mp (h.dvd_of_dvd_pow r))
    · exact Or.inr (Or.inl ((Nat.prime_dvd_prime_iff_eq h (by decide)).mp r))
    · exact Or.inr (Or.inr (Or.inl ((Nat.prime_dvd_prime_iff_eq h (by decide)).mp r)))
    exact Or.inr (Or.inr (Or.inr ((Nat.prime_dvd_prime_iff_eq h (by norm_num)).mp r)))
  rcases f with rfl|rfl|rfl|rfl <;> apply not_power (by decide) <;>
    rw [← rem_eq _ _ 41 _ (by decide)] <;> decide +kernel

end
end A366724.Birch
#print axioms A366724.Birch.power
#print axioms A366724.Birch.not_power
#print axioms A366724.Birch.prime43
end

/- BirchMore29 -/
section
namespace A366724.Birch
open Finset 
noncomputable section

open Helix Keel Fork Weld

def ray29_15 : Frame := ⟨-58094655481584,4887796836213007547287424,-273261846207616,21364792606515144169201280,126080996218576,-10218941516051032960530944⟩

set_option maxRecDepth 33000 in
set_option maxHeartbeats 2000000 in
theorem ray29_15_test :
    Witness ray29_15 (11597) (-87307877075024) (-1437425747088654781824) (87137068306) 56 12884539259 43568534153 := by
  refine ⟨?_,by decide,Or.inl (by decide),by decide,by decide,by decide,by decide,
    ?_,?_,?_⟩
  · exact prime43
  · rw [jacobiSym.mod_left,show quart (11597) (-87307877075024) (-1437425747088654781824) (-12884539259) 1 %
        ((43568534153:ℕ):ℤ)=2832268562 by decide]
    norm_num
  · refine ⟨3672352018569573640512543271168216420922427539,-13804349795623017050651124804956,?_⟩
    intro p hp h j m
    have a : p ∣ 2^11*(3*7^3) := by
      rw [show 2^11*(3*7^3)=(2107392:ℕ) by decide]
      rw [show (3672352018569573640512543271168216420922427539:ℤ)*ray29_15.pair+(-13804349795623017050651124804956)*ray29_15.res=2107392 by decide] at m
      exact_mod_cast m
    rw [hp.dvd_mul,hp.dvd_mul] at a
    rcases a with a|a|a
    · exact h ((Nat.prime_dvd_prime_iff_eq hp (by decide)).mp (hp.dvd_of_dvd_pow a))
    · rw [(Nat.prime_dvd_prime_iff_eq hp (by decide)).mp a] at j
      norm_num at j
    rw [(Nat.prime_dvd_prime_iff_eq hp (by decide)).mp (hp.dvd_of_dvd_pow a)] at j
    norm_num at j
  intro x y
  simp only [Frame.D,Frame.W,Frame.Q,ray29_15,quart]
  ring

theorem ray29_15_empty (a g : ℤ) (p : g ≠ 0) :
    ¬ AP a 15 14 g := by
  intro h
  obtain ⟨x,y,v,o⟩ := Keel.image (r:=7) (k:=11) (by decide) (by decide) p h
  apply ray29_15_test.deny (x:=x/49+136) (y:=y/343) _ (j:=136) (by decide)
  · rw [Int.cast_ofNat,add_sub_cancel_right]
    obtain ⟨i,j,f,b,z⟩ := o
    refine ⟨i,49*j,f,(show Odd (49:ℤ) by decide).mul b,?_⟩
    push_cast
    linear_combination z
  unfold family cubic coef1 coef2 at v
  norm_num at v
  unfold eqn
  push_cast
  linear_combination v/117649

theorem ray29_15_jump (a g : ℤ) (p : g ≠ 0) :
    Stone.P a+Stone.P (a+44*g) ≠ 2*Stone.P (a+29*g) := by
  intro r
  apply ray29_15_empty a g p
  unfold AP
  rw [show a+g*(15+14)+g*15=a+44*g by ring,
      show a+g*(15+14)=a+29*g by ring]
  exact r

end
end A366724.Birch
#print axioms A366724.Birch.ray29_15_test
#print axioms A366724.Birch.ray29_15_empty
#print axioms A366724.Birch.ray29_15_jump
end
