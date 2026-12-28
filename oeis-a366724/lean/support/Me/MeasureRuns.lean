import MeasureFirst
namespace A366724.Bay.Minimum

def check (a v : ℕ) : ℕ → Bool
  | 0 => true
  | n+1 => probe (a+n) v && check a v n

def Good (a v n : ℕ) := ∀ i : ℕ, a ≤ i → i < a+n → probe i v=true

theorem usable {a v n : ℕ} (h : check a v n=true) : Good a v n := by
  induction n with
  | zero => intro i x y;omega
  | succ n ih =>
    rw [check,Bool.and_eq_true] at h
    intro i x y
    by_cases w : i=a+n
    · rw [w];exact h.1
    exact ih h.2 _ x (by omega)

theorem concat {a v n r : ℕ} (x : Good a v n) (y : Good (a+n) v r) :
    Good a v (n+r) := by
  intro i s t
  rcases lt_or_ge i (a+n) with k|k
  · exact x _ s k
  exact y _ k (by omega)

end A366724.Bay.Minimum
#print axioms A366724.Bay.Minimum.usable
