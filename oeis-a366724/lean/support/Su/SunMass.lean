import Mathlib.Analysis.Real.Sqrt
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.NormNum

namespace A366724.Sun

noncomputable section
abbrev Signal := ℕ → ℝ
def turn (x : Signal) : Signal := fun i ↦ x (i+1)
def decay (x : Signal) : Signal := fun i ↦ x i-x (i+1)
def positive (x : Signal) := ∀ k i, 0 ≤ (decay^[k] x) i

noncomputable def W : ℕ → Signal → Signal → ℝ
  | 0, x, f => x 0*f 0
  | n+1, x, f => W n (decay x) f + W n (turn x) (turn f)

variable {x f g : Signal} {n : ℕ}

theorem rec_W (n : ℕ) (x f : Signal) :
    W (n+1) x f=W n (decay x) f+W n (turn x) (turn f) := by rw [W]

theorem move (x : Signal) : turn (decay x)=decay (turn x) := rfl

theorem commute (x : Signal) (n : ℕ) : decay^[n] (turn x)=turn (decay^[n] x) := by
  induction n with
  | zero => rfl
  | succ n h => rw [Function.iterate_succ_apply',h,← move,Function.iterate_succ_apply']

theorem positive.turn (h : positive x) : positive (Sun.turn x) := by
  intro k i
  rw [commute]
  exact h k (i+1)

theorem positive.decay (h : positive x) : positive (Sun.decay x) :=
  fun k i ↦ (Function.iterate_succ_apply Sun.decay k x) ▸ h (k+1) i

theorem mono (p : positive x) (h : ∀ i ≤ n, f i ≤ g i) : W n x f ≤ W n x g := by
  induction n generalizing f g x with
  | zero => exact mul_le_mul_of_nonneg_left (h 0 le_rfl) (p 0 0)
  | succ n ih =>
    rw [W,W]
    exact add_le_add (ih p.decay (fun i a ↦ h i (by omega)))
      (ih p.turn (fun i a ↦ h (i+1) (by omega)))

theorem constant (n : ℕ) (x : Signal) (r : ℝ) : W n x (fun _ ↦ r) = x 0*r := by
  induction n generalizing x with
  | zero => rfl
  | succ n ih =>
    rw [W,show turn (fun _ ↦ r)=(fun _ ↦ r) by rfl,ih,ih]
    unfold turn decay
    ring

theorem add (n : ℕ) (x f g : Signal) : W n x (fun i ↦ f i+g i)=W n x f+W n x g := by
  induction n generalizing x f g with
  | zero => exact mul_add _ _ _
  | succ n ih =>
    rw [W,rec_W n,rec_W n,ih,show turn (fun i ↦ f i+g i)=(fun i ↦ turn f i+turn g i) by rfl,ih]
    ring

theorem scale (n : ℕ) (x f : Signal) (r : ℝ) : W n x (fun i ↦ r*f i)=r*W n x f := by
  induction n generalizing x f with
  | zero => exact mul_left_comm _ _ _
  | succ n ih =>
    rw [W,rec_W n,ih,show turn (fun i ↦ r*f i)=(fun i ↦ r*turn f i) by rfl,ih]
    ring

theorem peel (n : ℕ) (x f : Signal) :
    W (n+1) x (fun i ↦ i*f i)=(n+1:ℝ)*W n (turn x) (turn f) := by
  induction n generalizing x f with
  | zero =>
    simp [W,turn]
  | succ n ih =>
    have e : turn (fun i ↦ i*f i)=(fun i ↦ i*turn f i+turn f i) := by
      funext i
      unfold turn
      push_cast
      ring
    rw [W,ih,e,add,ih,move,rec_W n]
    push_cast
    ring

end
end A366724.Sun
#print axioms A366724.Sun.mono
#print axioms A366724.Sun.peel
