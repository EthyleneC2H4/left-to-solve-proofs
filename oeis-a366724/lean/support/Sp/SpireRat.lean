import SpireGap
import Mathlib.NumberTheory.LegendreSymbol.QuadraticReciprocity

/- SpireChoice -/
section
namespace A366724.Spire
open Finset 
noncomputable section

open Bend
variable {v i j d l t m x K p q s b n : ℕ} {u : ℕ → ℕ}

theorem inhibit (f : Odd n) (g : n%29=2) (w : n ∣ d) : clean d := by
  intro b h
  have a : (n:ℤ) ∣ core b := (show (n:ℤ) ∣ d by exact_mod_cast w).trans h
  have r : jacobiSym ((29:ℕ):ℤ) n= -1 := by
    rw [jacobiSym.quadratic_reciprocity_one_mod_four (by decide) f,jacobiSym.mod_left]
    have v : (n:ℤ)%((29:ℕ):ℤ)=2 := by exact_mod_cast g
    rw [v];norm_num
  apply ZMod.nonsquare_of_jacobiSym_eq_neg_one r
  have z := (ZMod.intCast_zmod_eq_zero_iff_dvd _ _).mpr a
  refine ⟨2*b+1,?_⟩
  unfold core at z
  push_cast at z ⊢
  linear_combination -4*z

theorem table : ∀ i : Fin 29, i.val ≠ 0 → ∃ j : Fin 29,
    (1+2*j.val*i.val)%29=2 := by decide +kernel

theorem aux (a : 0 < q) : ∃ n : ℕ, 1 < n ∧ n ≤ 57*q ∧ q.Coprime n ∧ Odd n ∧ n%29=2 := by
  obtain ⟨i,b,h,l⟩ := Nat.exists_eq_pow_mul_and_not_dvd a.ne' 29 (by decide)
  have t : b ≤ q := Nat.le_of_dvd a ⟨29^i,l.trans (mul_comm _ _)⟩
  obtain ⟨j,z⟩ := table ⟨b%29,Nat.mod_lt _ (by decide)⟩
    (fun x ↦ h (Nat.dvd_of_mod_eq_zero x))
  have g : (1+2*j.val*b)%29=2 := by
    have e : b ≡ b%29 [MOD 29] := by simp [Nat.ModEq]
    exact ((e.mul_left (2*j.val)).add_left 1).trans (show 1+2*j.val*(b%29) ≡ 2 [MOD 29] from z)
  have f : Nat.Coprime 29 (1+2*j.val*b) :=
    (Nat.Prime.coprime_iff_not_dvd (by decide : Nat.Prime 29)).mpr (by omega)
  refine ⟨1+2*j.val*b,by omega,?_,?_,⟨j.val*b,by ring⟩,g⟩
  · have z := Nat.mul_le_mul (show 2*j.val ≤ 56 by omega) t
    omega
  rw [l]
  exact (f.pow_left i).mul_left ((Nat.coprime_add_mul_right_right _ _ _).mpr
    (Nat.coprime_one_right b))

theorem choose_d (a : 0 < q) :
    ∃ t : ℕ, 0 < t ∧ t ≤ 57*q ∧ clean (1+q*t) := by
  obtain ⟨n,f,l,c,o,g⟩ := aux a
  let _ : NeZero n := ⟨by omega⟩
  obtain ⟨r,e⟩ := ((ZMod.isUnit_iff_coprime q n).mpr c).exists_right_inv
  let t := (-r).val
  have z : n ∣ 1+q*t := by
    rw [← ZMod.natCast_eq_zero_iff,Nat.cast_add,Nat.cast_mul,Nat.cast_one]
    unfold t
    rw [ZMod.natCast_zmod_val,mul_neg,e,add_neg_cancel]
  have t₀ := (-r).val_lt
  refine ⟨t,?_,(show t < n from t₀).le.trans l,inhibit o g z⟩
  by_contra! u
  rw [show t=0 by omega,mul_zero,add_zero] at z
  exact f.not_ge (Nat.le_of_dvd (by decide) z)

end
end A366724.Spire
#print axioms A366724.Spire.inhibit
#print axioms A366724.Spire.aux
#print axioms A366724.Spire.choose_d
end

/- SpireCenter -/
section
namespace A366724.Spire
open Finset 
noncomputable section

open Bend
variable {v i j d l t m x K p q s b n : ℕ} {u : ℕ → ℕ}

def test (p q x m : ℕ) : ℤ := (q:ℤ)*((x:ℤ)+1)-(p:ℤ)*m

def chart (v x m K : ℕ) :=
  ∀ p q d t : ℕ, 0 < p → 0 < q → 2 ≤ d → clean d →
    d^2=q*t+1 → (1+d^2)*(t*p) ≤ v+1 →
    (K:ℤ)^12 ≤ 42467328*(v+1:ℤ)^3*((t:ℤ)*test p q x m)^4

theorem shift (h : away v x m K) : chart v x m K := by
  intro p q d t hp hq hd g e b
  have w : 1 < d^2 := by nlinarith
  have u : 0 < t := by by_contra! z;rw [show t=0 by omega,mul_zero] at e;omega
  have z := h 0 (t*p) d (by exact Nat.mul_pos u hp) hd g (by simpa)
  have a : diff x m d 0 (t*p)=(t:ℤ)*test p q x m := by
    have l : (d:ℤ)^2=q*(t:ℤ)+1 := by exact_mod_cast e
    unfold diff test
    push_cast
    rw [l]
    ring
  rwa [a] at z

theorem thirds (h : away v x m K) (hp : 0 < p) (m₀ : 5*p ≤ v+1) :
    (K:ℤ)^12 ≤ 42467328*(v+1:ℤ)^3*(3*((x:ℤ)+1)-(p:ℤ)*m)^4 := by
  have a := shift h p 3 2 1 hp (by decide) (by decide) (clean_even (by decide))
    (by decide) (by norm_num;exact m₀)
  simpa [test] using a

theorem eighths (h : away v x m K) (hp : 0 < p) (m₀ : 10*p ≤ v+1) :
    (K:ℤ)^12 ≤ 42467328*(v+1:ℤ)^3*(8*((x:ℤ)+1)-(p:ℤ)*m)^4 := by
  have a := shift h p 8 3 1 hp (by decide) (by decide) (clean_three (by decide))
    (by decide) (by norm_num;exact m₀)
  simpa [test] using a

def cap (q : ℕ) := 1+q*(57*q)
def cost (q : ℕ) := 57*q*(cap q+1)
def samplesNeeded (p q : ℕ) := (1+(cap q)^2)*(cost q*p)

theorem enough (hq : 0 < q) : ∃ d t : ℕ, 2 ≤ d ∧ clean d ∧ d^2=q*t+1 ∧
    d ≤ cap q ∧ t ≤ cost q := by
  obtain ⟨s,o,w,z⟩ := choose_d hq
  let d := 1+q*s
  have e : d ≤ cap q := by unfold cap d;gcongr
  exact ⟨d,s*(d+1),by unfold d;have := Nat.mul_pos hq o;omega,z,by unfold d;ring,e,
    Nat.mul_le_mul w (Nat.add_le_add_right e 1)⟩

theorem all_ratios (h : away v x m K) (hp : 0 < p) (hq : 0 < q)
    (l : samplesNeeded p q ≤ v+1) :
    (K:ℤ)^12 ≤ 42467328*(v+1:ℤ)^3*(cost q:ℤ)^4*test p q x m^4 := by
  obtain ⟨d,t,g,c,f,e,a⟩ := enough hq
  have b : (1+d^2)*(t*p) ≤ v+1 := by
    apply le_trans _ l
    unfold samplesNeeded
    gcongr
  have z := shift h p q d t hp hq g c f b
  rw [mul_pow,← mul_assoc] at z
  refine z.trans (mul_le_mul_of_nonneg_right ?_ (by positivity))
  gcongr

theorem excludes (h : away v x m K) (hp : 0 < p) (hq : 0 < q)
    (l : samplesNeeded p q ≤ v+1) (z : 0 < K) : q*(x+1) ≠ p*m := by
  intro t
  have u := all_ratios h hp hq l
  have a : test p q x m=0 := sub_eq_zero.mpr (by exact_mod_cast t)
  rw [a,zero_pow (by decide),mul_zero] at u
  exact (by positivity : 0 < (K:ℤ)^12).not_ge u

end
end A366724.Spire
#print axioms A366724.Spire.shift
#print axioms A366724.Spire.thirds
#print axioms A366724.Spire.eighths
#print axioms A366724.Spire.enough
#print axioms A366724.Spire.all_ratios
#print axioms A366724.Spire.excludes
end
