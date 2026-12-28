import ForkResult
import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.Tactic.NormNum.LegendreSymbol
import Mathlib.Tactic.IntervalCases
import Mathlib.Tactic.GCongr
import Mathlib.RingTheory.Coprime.Lemmas

/- CairnSymbol -/
section
namespace A366724.Cairn
open Finset 
noncomputable section

variable {F B N : ℕ} {f b u h X Y T Z x y z i j a m g v : ℤ}

def orient (F B : ℕ) : ℤ := if F%4=3 ∧ B%4=3 then -1 else 1

theorem exchange (s : Odd F) (t : Odd B) :
    jacobiSym F B=orient F B*jacobiSym B F := by
  have e := jacobiSym.quadratic_reciprocity_if (Nat.odd_iff.mp s) (Nat.odd_iff.mp t)
  rw [← e,orient]
  split <;> simp

theorem rotate (s : Odd F) (t : Odd B) (c : IsCoprime (F:ℤ) (B:ℤ)) :
    jacobiSym F B*jacobiSym B F=orient F B := by
  rw [exchange s t,mul_assoc,← pow_two,
    jacobiSym.sq_one (Int.isCoprime_iff_gcd_eq_one.mp c.symm),mul_one]

theorem mod (e : (N:ℤ)∣ x-y) : jacobiSym x N=jacobiSym y N :=
  jacobiSym.mod_left' (Int.modEq_iff_dvd.mpr e).symm

theorem preserve (c : IsCoprime x y) (d : IsCoprime u v)
    (e : x*u=y*T+v*Z) : IsCoprime y v := by
  obtain ⟨a,t,s⟩ := c
  obtain ⟨b,r,g⟩ := d
  refine ⟨a*b*T+t*b*u,a*b*Z+r,?_⟩
  linear_combination b*u*s+g-a*b*e

theorem six (c : IsCoprime 6 x) :
    IsCoprime 2 x ∧ IsCoprime 8 x ∧ IsCoprime 192 x := by
  rw [show (6:ℤ)=2*3 by decide] at c
  have t := c.of_mul_left_left
  have s := c.of_mul_left_right
  exact ⟨t,by convert t.pow_left (m:=3) using 1;norm_num,
    by convert (t.pow_left (m:=6)).mul_left s using 1;norm_num⟩

def cut (u h f b Y : ℤ) := b*Y-f*((u+h*b)^2+u^2)

theorem decompose (u h f b Y : ℤ) :
    cut u h f b Y=b*(Y-f*h*(2*u+h*b))-2*f*u^2 := by unfold cut;ring

theorem square (co : IsCoprime f b) (cp : IsCoprime u b) (c : IsCoprime 6 (N:ℤ))
    (q : cut u h f b Y=x*N) (s : f*T^2=cut u h f b Y*Z+192*b) :
    jacobiSym (3*f*b) N=1 := by
  obtain ⟨r,l,t⟩ := six c
  have d : IsCoprime b (N:ℤ) := by
    apply preserve (co.mul_left (cp.pow_left (m:=2))) r
      (T:=Y-f*h*(2*u+h*b)) (Z:= -x)
    rw [decompose] at q
    linear_combination -q
  have e : IsCoprime f (N:ℤ) := by
    apply preserve co.symm t (T:=T^2) (Z:= -x*Z)
    rw [q] at s
    linear_combination -s
  have k : IsCoprime (f*T) (N:ℤ) := by
    have w : IsCoprime ((f*T)^2) (N:ℤ) := by
      apply IsCoprime.of_add_mul_left_left (z:= -(x*f*Z))
      rw [show (f*T)^2+N* -(x*f*Z)=192*f*b by
        rw [q] at s;linear_combination f*s]
      exact (t.mul_left e).mul_left d
    rw [pow_two] at w
    exact w.of_mul_left_left
  have ex : jacobiSym ((8:ℤ)^2*(3*f*b)) N=jacobiSym ((f*T)^2) N := by
    apply mod
    refine ⟨-(x*f*Z),?_⟩
    rw [q] at s
    linear_combination -f*s
  rwa [jacobiSym.mul_left,jacobiSym.sq_one' (Int.isCoprime_iff_gcd_eq_one.mp l),
    jacobiSym.sq_one' (Int.isCoprime_iff_gcd_eq_one.mp k),one_mul] at ex

end
end A366724.Cairn
#print axioms A366724.Cairn.exchange
#print axioms A366724.Cairn.rotate
#print axioms A366724.Cairn.preserve
#print axioms A366724.Cairn.square
end

/- CairnLaw -/
section
namespace A366724.Cairn
open Finset 
noncomputable section

variable {F B N : ℕ} {f b u h X Y T Z x y z i j a m g v : ℤ}

def law (i j x Y : ℤ) (F B N : ℕ) :=
  jacobiSym x F*jacobiSym x B =
    jacobiSym (3*i*j) N*orient F N*orient B N*orient F B*
    jacobiSym j F*jacobiSym (-2*i) B*jacobiSym Y F

theorem forward (f₀ : f=i*F) (b₀ : b=j*B) (e : cut u h f b Y=x*N)
    (cp : IsCoprime u b) :
    jacobiSym x F*jacobiSym N F=jacobiSym j F*jacobiSym B F*jacobiSym Y F ∧
    jacobiSym x B*jacobiSym N B=jacobiSym (-2*i) B*jacobiSym F B := by
  have r : IsCoprime u (B:ℤ) :=
    cp.of_isCoprime_of_dvd_right ⟨j,by rw [b₀,mul_comm]⟩
  have s : jacobiSym (x*N) F=jacobiSym (j*B*Y) F := by
    apply mod
    refine ⟨-i*((u+h*b)^2+u^2),?_⟩
    rw [← e,cut,f₀,b₀]
    ring
  have t : jacobiSym (x*N) B=jacobiSym (-2*i*F*u^2) B := by
    apply mod
    refine ⟨j*(Y-f*h*(2*u+h*b)),?_⟩
    rw [← e,decompose,f₀,b₀]
    ring
  rw [jacobiSym.mul_left,jacobiSym.mul_left,jacobiSym.mul_left] at s
  rw [jacobiSym.mul_left,jacobiSym.mul_left,jacobiSym.mul_left,
    jacobiSym.sq_one' (Int.isCoprime_iff_gcd_eq_one.mp r),mul_one] at t
  exact ⟨s,t⟩

theorem reciprocity (co : IsCoprime f b) (cp : IsCoprime u b)
    (f₀ : f=i*F) (b₀ : b=j*B) (e : cut u h f b Y=x*N)
    (s : f*T^2=cut u h f b Y*Z+192*b) (u₀ : Odd F) (u₁ : Odd B)
    (o : Odd N) (c : IsCoprime 6 (N:ℤ)) :
    law i j x Y F B N := by
  have a : IsCoprime (F:ℤ) (B:ℤ) := by
    rw [f₀,b₀] at co
    exact co.of_mul_left_right.of_mul_right_right
  have g := square co cp c e s
  obtain ⟨r,t⟩ := forward f₀ b₀ e cp
  have l : jacobiSym (3*i*j) N * jacobiSym F N * jacobiSym B N=1 := by
    rw [← jacobiSym.mul_left,← jacobiSym.mul_left]
    convert g using 2
    rw [f₀,b₀];ring
  rw [exchange u₀ o,exchange u₁ o] at l
  unfold law
  calc
    _ = jacobiSym (3*i*j) N * orient F N * orient B N *
        (jacobiSym x F*jacobiSym N F)*(jacobiSym x B*jacobiSym N B) := by
      linear_combination -jacobiSym x F*jacobiSym x B*l
    _ = _ := by
      rw [r,t]
      linear_combination jacobiSym (3*i*j) N*orient F N*orient B N*
        jacobiSym j F*jacobiSym (-2*i) B*jacobiSym Y F*(rotate u₀ u₁ a)

end
end A366724.Cairn
#print axioms A366724.Cairn.forward
#print axioms A366724.Cairn.reciprocity
end

/- CairnFactor -/
section
namespace A366724.Cairn
open Finset 
noncomputable section

variable {F B N : ℕ} {f b u h X Y T Z x y z i j a m g v : ℤ}

def center (a u v g : ℤ) := 2*(a+g*(u+v))+1
def total (u v g Y : ℤ) := (2*u+v)*(Y-g*v)
def gap (u v g Y : ℤ) := g*v*Y-(g*(u+v))^2-(g*u)^2

set_option maxHeartbeats 500000 in
theorem equation (p : Fork.AP a u v g) :
    let D := gap u v g (center a u v g)
    (g*total u v g (center a u v g))^2=D*(center a u v g^2-29-D)+192*g*v := by
  intro D
  unfold Fork.AP Stone.P at p
  unfold D gap center total
  linear_combination 2*p

theorem key (_h₁ : 0<h) (s : g=h*f) (k : v=h*b) :
    gap u v g Y=g*h*cut u h f b Y := by
  rw [s,k]
  unfold gap cut
  ring

theorem factor (g₁ : 0<g) (h₁ : 0<h) (s : g=h*f) (k : v=h*b)
    (p : Fork.AP a u v g) :
    let y := center a u v g
    f*total u v g y^2=cut u h f b y*(y^2-29-gap u v g y)+192*b := by
  intro y
  have z := equation p
  change (g*total u v g y)^2=gap u v g y*(y^2-29-gap u v g y)+192*g*v at z
  rw [key h₁ s k] at z ⊢
  apply mul_left_cancel₀ (by positivity : g*h≠0)
  linear_combination z-g*(total u v g y)^2*s+192*g*k

theorem positive (ap : 0<a) (up : 0<u) (vp : 0<v) (gp : 0<g)
    (wide : 100 ≤ g*(2*u+v)) (p : Fork.AP a u v g) :
    0 < gap u v g (center a u v g) := by
  let y := center a u v g
  let L := g*(2*u+v)
  let d := gap u v g y
  have t : g*v<L := by unfold L;linarith only [mul_pos gp up]
  have e : y-g*v=2*a+1+L := by unfold y center L;ring
  have b : 100 ≤ L := wide
  have r : 100 ≤ y-g*v := by omega
  have y₀ : 100 ≤ y := by linarith only [r,mul_pos gp vp]
  have m : 100*L ≤ g*total u v g y := by
    rw [total,← mul_assoc g]
    exact mul_le_mul_of_nonneg_right r (show 0 ≤ L by omega) |>.trans_eq (mul_comm _ _)
  have w : 192*g*v < (g*total u v g y)^2 := by
    linarith only [t,b,pow_le_pow_left₀ (by omega : 0 ≤ 100*L) m 2,
      mul_le_mul_of_nonneg_right b (show 0 ≤ L by omega)]
  have z : (g*total u v g y)^2=d*(y^2-29-d)+192*g*v := equation p
  change 0<d
  by_contra! q
  have h : 0 ≤ y^2-29-d := by nlinarith only [y₀,q]
  linarith only [z,w,mul_nonpos_of_nonpos_of_nonneg q h]

end
end A366724.Cairn
#print axioms A366724.Cairn.equation
#print axioms A366724.Cairn.key
#print axioms A366724.Cairn.factor
#print axioms A366724.Cairn.positive
end

/- CairnOrdinary -/
section
namespace A366724.Cairn
open Finset 
noncomputable section

variable {a u v g h b f F B N i j x y z : ℕ}

theorem cp (d : a.Coprime b) : IsCoprime (a:ℤ) (b:ℤ) := by
  rw [Int.isCoprime_iff_gcd_eq_one,Int.gcd_eq_natAbs,Int.natAbs_natCast,Int.natAbs_natCast]
  exact d

theorem ordinary (ap : 0<a) (up : 0<u) (vp : 0<v) (gp : 0<g)
    (wide : 100 ≤ g*(2*u+v)) (co : u.Coprime v) (p : Fork.AP a u v g)
    (hh : 0<h) (s : g=h*f) (k : v=h*b) (z : f.Coprime b) :
    let Y := center a u v g
    0<cut u h f b Y ∧
    ∀ F B N : ℕ, ∀ i j x : ℤ, (f:ℤ)=i*F → (b:ℤ)=j*B → cut u h f b Y=x*N →
      Odd F → Odd B → Odd N → Nat.Coprime 6 N → law i j x Y F B N := by
  intro Y
  have b₀ := cp (Nat.Coprime.of_dvd_right (show b ∣ v by rw [k];exact dvd_mul_left _ _) co)
  have g₀ : (0:ℤ)<g := by exact_mod_cast gp
  have h₀ : (0:ℤ)<h := by exact_mod_cast hh
  have s₁ : (g:ℤ)=(h:ℤ)*f := by exact_mod_cast s
  have k₁ : (v:ℤ)=(h:ℤ)*b := by exact_mod_cast k
  constructor
  · have l := positive (by exact_mod_cast ap) (by exact_mod_cast up) (by exact_mod_cast vp)
      g₀ (by exact_mod_cast wide) p
    rw [key h₀ s₁ k₁] at l
    exact pos_of_mul_pos_right l (mul_pos g₀ h₀).le
  intro F B N i j x ef eb e of₀ ob on tn
  have y : IsCoprime 6 (N:ℤ) := by exact_mod_cast cp tn
  exact reciprocity (cp z) b₀ ef eb e (factor g₀ h₀ s₁ k₁ p) of₀ ob on y

def Filter (a u v g : ℕ) :=
  let h := g.gcd v
  let f := g/h
  let b := v/h
  let Y := center a u v g
  0 < cut u h f b Y ∧
  ∀ F B N : ℕ, ∀ i j x : ℤ, (f:ℤ)=i*F → (b:ℤ)=j*B → cut u h f b Y=x*N →
    Odd F → Odd B → Odd N → Nat.Coprime 6 N → law i j x Y F B N

theorem filter (ap : 0<a) (up : 0<u) (vp : 0<v) (gp : 0<g)
    (wide : 100 ≤ g*(2*u+v)) (co : u.Coprime v) (p : Fork.AP a u v g) :
    Filter a u v g := by
  have h := Nat.gcd_pos_of_pos_left v gp
  exact ordinary ap up vp gp wide co p h (Nat.mul_div_cancel' (Nat.gcd_dvd_left g v)).symm
    (Nat.mul_div_cancel' (Nat.gcd_dvd_right g v)).symm (Nat.coprime_div_gcd_div_gcd h)

theorem whole (ap : 0<a) (up : 0<u) (vp : 0<v) (gp : 0<g)
    (wide : 100 ≤ g*(2*u+v)) (co : u.Coprime v) (p : Fork.AP a u v g)
    (d : v=g*b) (l : Odd B) (o : Odd N) (c : Nat.Coprime 6 N) (m : (b:ℤ)=(y:ℤ)*B)
    (e : cut u g 1 b (center a u v g)=(x:ℤ)*N) :
    jacobiSym x B=jacobiSym (3*(y:ℤ)) N*orient B N*jacobiSym (-2) B := by
  have k := (ordinary ap up vp gp wide co p gp (show g=g*1 by simp) d
    (by simp)).2 1 B N 1 y x (by simp) m e (by decide) l o c
  have t (n : ℕ) : orient 1 n=1 := by simp [orient]
  simpa only [law,t,jacobiSym.one_right,one_mul,mul_one] using k

end
end A366724.Cairn
#print axioms A366724.Cairn.ordinary
#print axioms A366724.Cairn.filter
#print axioms A366724.Cairn.whole
end

/- CairnMod -/
section
namespace A366724.Cairn
open Finset 
noncomputable section

variable {a u v g h b f F B N i j x y z : ℕ}

theorem small (l : Odd B) (c : Odd N) (u : Nat.Coprime 6 N)
    (e : jacobiSym 2 B=jacobiSym 3 N*orient B N*jacobiSym (-2) B) :
    (B%4=1 → N%12=1 ∨ N%12=11) ∧ (B%4=3 → N%3=2) := by
  have d : ¬3 ∣ N := by
    intro a
    have t := Nat.dvd_gcd (by decide : 3 ∣ 6) a
    rw [Nat.Coprime.gcd_eq_one u] at t
    omega
  have f := Nat.odd_iff.mp l
  have r := Nat.odd_iff.mp c
  rw [jacobiSym.mod_right 2 l,jacobiSym.mod_right 3 c,jacobiSym.mod_right (-2) l,
    show 4*Int.natAbs 2=8 by decide,show 4*Int.natAbs (-2)=8 by decide,
    show 4*Int.natAbs 3=12 by decide,orient] at e
  rcases (show B%8=1 ∨ B%8=3 ∨ B%8=5 ∨ B%8=7 by omega) with i|i|i|i <;>
    rcases (show N%12=1 ∨ N%12=5 ∨ N%12=7 ∨ N%12=11 by omega) with j|j|j|j <;>
    rw [i,j] at e <;> split at e <;> norm_num at e <;> omega

def admitted (b : ℕ) (z : ℤ) :=
  (b%4=1 → z%24≠10 ∧ z%24≠14) ∧ (b%4=3 → z%12≠2)

theorem law_small (l : Odd B) (c : Odd N) (u : Nat.Coprime 6 N)
    (e : jacobiSym 2 B=jacobiSym 3 N*orient B N*jacobiSym (-2) B) :
    admitted B (2*N) := by
  have h := small l c u e
  unfold admitted
  omega

theorem congruence (ap : 0<a) (up : 0<u) (vp : 0<v) (gp : 0<g)
    (wide : 100 ≤ g*(2*u+v)) (co : u.Coprime v) (p : Fork.AP a u v g) (d : v=g*b) :
    admitted b (cut u g 1 b (center a u v g)) := by
  let Z := cut u g 1 b (center a u v g)
  have y : 0<Z := (ordinary ap up vp gp wide co p gp (show g=g*1 by simp) d (by simp)).1
  by_cases z : (b%4=1 ∨ b%4=3) ∧ Z%4=2 ∧ Z%3≠0
  · let N := Z.toNat/2
    have k : Z=(2:ℤ)*N := by unfold N;omega
    have l : Odd b := Nat.odd_iff.mpr (by omega)
    have o : Odd N := Nat.odd_iff.mpr (by omega)
    have n : Nat.Coprime 6 N := by
      change Nat.gcd 6 N=1
      rw [Nat.gcd_rec]
      rcases (show N%6=1 ∨ N%6=5 by omega) with r|r <;> rw [r] <;> decide
    have s := whole ap up vp gp wide co p d l o n (y:=1) (x:=2) (by simp) (by exact k)
    change admitted b Z
    rw [k]
    exact law_small l o n (by simpa only [Nat.cast_one,Nat.cast_ofNat,mul_one] using s)
  change admitted b Z
  unfold admitted
  omega

theorem translated (a u g b : ℕ) :
    cut u g 1 b (center a u (g*b) g)=
      (b:ℤ)*(2*a+1)+(g:ℤ)^2*b^2-2*(u:ℤ)^2 := by
  unfold cut center
  ring

end
end A366724.Cairn
#print axioms A366724.Cairn.small
#print axioms A366724.Cairn.law_small
#print axioms A366724.Cairn.congruence
#print axioms A366724.Cairn.translated
end
