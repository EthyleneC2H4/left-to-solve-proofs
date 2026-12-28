import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol
import Mathlib.Tactic.NormNum.LegendreSymbol
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Data.Int.ModEq
import Mathlib.Tactic.IntervalCases

/- AmpleAllow -/
section
namespace A366724.Ample
open Finset 
noncomputable section

variable {x b c W m r U V : ℤ} {p n : ℕ}

def R {A : Type} [CommRing A] (x : A) := x^4+2*x^3-13*x^2+82*x-96

def inert (p : ℕ) := p.Prime ∧ jacobiSym (-2) p= -1
def clean (x : ℤ) : Prop := ∀ p : ℕ, inert p → ¬(p:ℤ) ∣ x

theorem inert.odd (h : inert p) : p%8=5 ∨ p%8=7 := by
  have q := h.2
  have k : p ≠ 2 := by intro e;rw [e] at q;norm_num at q
  have v : Odd p := h.1.odd_of_ne_two k
  rw [jacobiSym.mod_right _ v,show 4*Int.natAbs (-2)=8 by decide] at q
  rw [Nat.odd_iff] at v
  rcases (show p%8=1 ∨ p%8=3 ∨ p%8=5 ∨ p%8=7 by omega) with t|t|t|t
  · rw [t] at q;norm_num at q
  · rw [t] at q;norm_num at q
  · exact Or.inl t
  exact Or.inr t

theorem small (h : clean x) (v : m ∣ x) (s : 0 < m) : m%8 ≠ 5 ∧ m%8 ≠ 7 := by
  by_contra! k
  have l : jacobiSym (-2) m.toNat= -1 := by
    have o : Odd m.toNat := Nat.odd_iff.mpr (by omega)
    rw [jacobiSym.mod_right _ o,show 4*Int.natAbs (-2)=8 by decide]
    rcases (show m.toNat%8=5 ∨ m.toNat%8=7 by omega) with q|q <;> rw [q] <;> norm_num
  obtain ⟨p,a,d,b⟩ := jacobiSym.eq_neg_one_at_prime_divisor_of_eq_neg_one l
  have u := Int.ofNat_dvd.mpr d
  rw [Int.toNat_of_nonneg s.le] at u
  exact h p ⟨a,b⟩ (u.trans v)

def allowed (a : ℕ) : Bool := decide
  (a%8=0 ∨ a%8=1 ∨ a%8=3 ∨ a%16=2 ∨ a%16=6 ∨ a%32=4 ∨ a%32=12)

theorem clean.mod32 (h : clean x) (l : 0 < x) : allowed ((x:ZMod 32).val) = true := by
  have t : ((x:ZMod 32).val:ℤ)=x%32 := ZMod.val_intCast _
  have v := small h (dvd_refl x) l
  have p (u : 2 ∣ x) := small h (m:=x/2) (by
    exact ⟨2,by omega⟩) (by omega)
  have q (u : 4 ∣ x) := small h (m:=x/4) (by
    exact ⟨4,by omega⟩) (by omega)
  unfold allowed
  rw [decide_eq_true_eq]
  omega

end
end A366724.Ample
#print axioms A366724.Ample.inert.odd
#print axioms A366724.Ample.small
#print axioms A366724.Ample.clean.mod32
end

/- AmpleSmall -/
section
namespace A366724.Ample
open Finset 
noncomputable section

variable {x b c W m r U V : ℤ} {p n : ℕ}

set_option maxHeartbeats 1000000 in
theorem table : ∀ b c : ZMod 32, R c=2*R b →
    allowed (b+1).val → allowed (b+3).val → allowed (b+6).val →
    allowed (7*b-8).val → allowed c.val → allowed (c-1).val → False := by
  decide +kernel

theorem block (l : 2 ≤ b) (s : 2 ≤ c) (e : R c=2*R b)
    (a : clean (b+1)) (d : clean (b+3)) (f : clean (b+6))
    (g : clean (7*b-8)) (h : clean c) (k : clean (c-1)) : False := by
  have t := congrArg (Int.cast : ℤ → ZMod 32) e
  unfold R at t
  push_cast at t
  apply table b c t
  · simpa only [Int.cast_add,Int.cast_one] using a.mod32 (by omega)
  · simpa only [Int.cast_add,Int.cast_ofNat] using d.mod32 (by omega)
  · simpa only [Int.cast_add,Int.cast_ofNat] using f.mod32 (by omega)
  · simpa only [Int.cast_sub,Int.cast_mul,Int.cast_ofNat] using g.mod32 (by omega)
  · exact h.mod32 (by omega)
  simpa only [Int.cast_sub,Int.cast_one] using k.mod32 (by omega)

end
end A366724.Ample
#print axioms A366724.Ample.table
#print axioms A366724.Ample.block
end

/- AmpleFactors -/
section
namespace A366724.Ample
open Finset 
noncomputable section

variable {x b c W m r U V : ℤ} {p n : ℕ}

theorem odd_square (h : inert p) (w : IsSquare (W:ZMod p))
    (r t : ℤ) (d : r ∣ 54) (f : (p:ℤ) ∣ 24*(t^2*W+2*r^2)) : False := by
  let : Fact p.Prime := ⟨h.1⟩
  have s := h.odd
  have n : (p:ℤ) ≠ 2 := by omega
  have k : (p:ℤ) ≠ 3 := by omega
  have a : (2:ZMod p) ≠ 0 := by
    have d : ¬p ∣ 2 := fun m ↦ n (by exact_mod_cast
      (Nat.prime_dvd_prime_iff_eq h.1 (by decide : Nat.Prime 2)).mp m)
    simpa only [Nat.cast_ofNat] using mt (ZMod.natCast_eq_zero_iff 2 p).mp d
  have b : (3:ZMod p) ≠ 0 := by
    have d : ¬p ∣ 3 := fun m ↦ k (by exact_mod_cast
      (Nat.prime_dvd_prime_iff_eq h.1 (by decide : Nat.Prime 3)).mp m)
    simpa only [Nat.cast_ofNat] using mt (ZMod.natCast_eq_zero_iff 3 p).mp d
  have c : (r:ZMod p) ≠ 0 := by
    intro u
    have v := (ZMod.intCast_zmod_eq_zero_iff_dvd _ p).mpr
      (((ZMod.intCast_zmod_eq_zero_iff_dvd _ p).mp u).trans d)
    push_cast at v
    rw [show (54:ZMod p)=2*3^3 by ring] at v
    exact (mul_ne_zero a (pow_ne_zero _ b)) v
  have e := (ZMod.intCast_zmod_eq_zero_iff_dvd _ p).mpr f
  push_cast at e
  rw [show (24:ZMod p)=2^3*3 by ring] at e
  have g := (mul_eq_zero.mp e).resolve_left (mul_ne_zero (pow_ne_zero _ a) b)
  obtain ⟨u,y⟩ := w
  rw [y] at g
  apply ZMod.nonsquare_of_jacobiSym_eq_neg_one h.2
  refine ⟨(t:ZMod p)*u/(r:ZMod p),?_⟩
  rw [← sq,div_pow,eq_div_iff (pow_ne_zero 2 c)]
  push_cast
  linear_combination -g

def Local (W : ℤ) (x : ℤ) :=
  ∀ p : ℕ, inert p → (p:ℤ) ∣ x → IsSquare (W:ZMod p)

theorem exclude (r t : ℤ) (d : r ∣ 54) (s : Local W x)
    (f : x ∣ 24*(t^2*W+2*r^2)) : clean x := by
  intro p h k
  exact odd_square h (s p h k) r t d (k.trans f)

end
end A366724.Ample
#print axioms A366724.Ample.odd_square
#print axioms A366724.Ample.exclude
end

/- AmpleCase -/
section
namespace A366724.Ample
open Finset 
noncomputable section

variable {x b c W m r U V : ℤ} {p n : ℕ}

def marks (b c : ℤ) := (b+1)*(b+3)*(b+6)*(7*b-8)*c*(c-1)

theorem Local.of_dvd (h : Local W U) (l : V ∣ U) : Local W V :=
  fun p a d ↦ h p a (d.trans l)

theorem sides (a : 2 ≤ b) (d : 2 ≤ c) (e : R b=24*W) (f : R c=48*W) :
    ¬ Local W (marks b c) := by
  intro h
  apply block a d (by linarith only [e,f])
  · apply exclude 2 1 (by decide) (h.of_dvd (by
      unfold marks;solve | exact dvd_refl _ | repeat' first | exact dvd_mul_left _ _ | exact dvd_mul_right _ _ | apply dvd_mul_of_dvd_left))
    exact ⟨b^3+b^2-14*b+96,by unfold R at e;linear_combination -e⟩
  · apply exclude 3 1 (by decide) (h.of_dvd (by
      unfold marks;solve | exact dvd_refl _ | repeat' first | exact dvd_mul_left _ _ | exact dvd_mul_right _ _ | apply dvd_mul_of_dvd_left))
    exact ⟨b^3-b^2-10*b+112,by unfold R at e;linear_combination -e⟩
  · apply exclude 2 1 (by decide) (h.of_dvd (by
      unfold marks;solve | exact dvd_refl _ | repeat' first | exact dvd_mul_left _ _ | exact dvd_mul_right _ _ | apply dvd_mul_of_dvd_left))
    exact ⟨b^3-4*b^2+11*b+16,by unfold R at e;linear_combination -e⟩
  · apply exclude 27 49 (by decide) (h.of_dvd (by
      unfold marks;solve | exact dvd_refl _ | repeat' first | exact dvd_mul_left _ _ | exact dvd_mul_right _ _ | apply dvd_mul_of_dvd_left))
    exact ⟨343*b^3+1078*b^2-3227*b+24438,by unfold R at e;linear_combination -2401*e⟩
  · apply exclude 2 2 (by decide) (h.of_dvd (by
      unfold marks;solve | exact dvd_refl _ | repeat' first | exact dvd_mul_left _ _ | exact dvd_mul_right _ _ | apply dvd_mul_of_dvd_left))
    exact ⟨2*(c^3+2*c^2-13*c+82),by unfold R at f;linear_combination -2*f⟩
  apply exclude 1 2 (by decide) (h.of_dvd (dvd_mul_left _ _))
  exact ⟨2*(c^3+3*c^2-10*c+72),by unfold R at f;linear_combination -2*f⟩

theorem obstruction (a : 2 ≤ b) (d : 2 ≤ c) (e : R b=24*W) (f : R c=48*W) :
    ∃ p : ℕ, p.Prime ∧ (p%8=5 ∨ p%8=7) ∧ (p:ℤ) ∣ marks b c ∧ ¬IsSquare (W:ZMod p) := by
  by_contra! h
  exact sides a d e f fun p j ↦ h p j.1 j.odd

theorem nonsquare (a : 2 ≤ b) (d : 2 ≤ c) (e : R b=24*W) (f : R c=48*W) :
    ¬IsSquare W := by
  rintro ⟨z,rfl⟩
  exact sides a d e f fun p _ _ ↦ ⟨z,Int.cast_mul z z⟩

end
end A366724.Ample
#print axioms A366724.Ample.sides
#print axioms A366724.Ample.obstruction
#print axioms A366724.Ample.nonsquare
end
