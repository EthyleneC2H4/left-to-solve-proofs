import RidgeNear

namespace A366724.Bay.Ridge
variable {a d x m i j k : ℤ}

def walk (a d k : ℤ) : ℤ → List Row → Bool
  | i, [] => decide (k ≤ i)
  | i, r::rs =>
    (decide (0 < r.q ∧ r.q ≤ i ∧ |a*r.q-d*r.p| * r.stop ≤ d)) &&
      passed r && walk a d k r.stop rs

def Strip (a d i j : ℤ) : Prop :=
  ∀ x m, plane x m=0 → close a d x m → 0 < d → 0 < m → i ≤ m → j ≤ m

theorem before {rs : List Row} (f : walk a d j i rs=true) : Strip a d i j := by
  intro x m h c dp mp y
  induction rs generalizing i with
  | nil =>
    simp only [walk,decide_eq_true_eq] at f
    exact f.trans y
  | cons r rs ih =>
    simp only [walk,Bool.and_eq_true,decide_eq_true_eq] at f
    obtain ⟨⟨⟨p,u,b⟩,s⟩,g⟩ := f
    apply ih g
    by_contra! l
    have t := trapped c dp mp p (u.trans y) l b
    rcases separated _ s h with w|w <;> omega

theorem follow (f : Strip a d i j) (g : Strip a d j k) : Strip a d i k := by
  intro x m h c dp mp y
  exact g x m h c dp mp (f x m h c dp mp y)

theorem exclude (f : Strip a d 6 j) (r : 8*d ≤ a) (k : -200*d^2 ≤ leading a d)
    (l : leading a d < 0) (u : 10*j^2 ≤ d)
    (h : plane x m=0) (s : 6 ≤ m) : j ≤ m := by
  by_contra! e
  have t : 10*m^2 ≤ d := (mul_le_mul_of_nonneg_left
    (pow_le_pow_left₀ (by omega) e.le 2) (by decide : (0:ℤ) ≤ 10)).trans u
  exact e.not_ge (f x m h (close_point h s t r k l) (by nlinarith) (by omega) s)

end A366724.Bay.Ridge
#print axioms A366724.Bay.Ridge.exclude
