import ValeNear
namespace A366724.Vale.Beam
variable {a d x m i j k : ℤ}

def later (a d : ℤ) (l : Line) : Line :=
  let v := |a*l.v-d*l.u| / |a*l.q-d*l.p|
  ⟨v*l.p+l.u,v*l.q+l.v,l.p,l.q⟩

def walk (a d k : ℤ) : ℤ → Line → List ℕ → Bool
  | i, _, [] => decide (k ≤ i)
  | i, l, v::vs =>
    let f := later a d l
    decide (0 < l.q ∧ l.q ≤ i ∧ |a*l.q-d*l.p| * f.q ≤ d) &&
      passed l v && walk a d k f.q f vs

def Strip (a d i j : ℤ) : Prop :=
  ∀ x m, plane x m=0 → close a d x m → 0 < d → 0 < m → i ≤ m → j ≤ m

theorem before {rs : List ℕ} {p : Line} (f : walk a d j i p rs=true) : Strip a d i j := by
  intro x m h c dp mp y
  induction rs generalizing i p with
  | nil =>
    simp only [walk,decide_eq_true_eq] at f
    exact f.trans y
  | cons r rs ih =>
    simp only [walk,Bool.and_eq_true,decide_eq_true_eq] at f
    obtain ⟨⟨⟨l,u,b⟩,s⟩,g⟩ := f
    apply ih g
    by_contra! t
    exact separated s h (trapped c dp mp l (u.trans y) t b)

theorem follow (f : Strip a d i j) (g : Strip a d j k) : Strip a d i k :=
  fun x m h c dp mp y ↦ g x m h c dp mp (f x m h c dp mp y)

theorem exclude (f : Strip a d 100 j) (r : 14*d ≤ a) (k : -600*d^2 ≤ leading a d)
    (l : leading a d < 0) (u : 10*j^2 ≤ d)
    (h : plane x m=0) (s : 100 ≤ m) (z : 7*m ≤ x) : j ≤ m := by
  by_contra! e
  have t : 10*m^2 ≤ d := (mul_le_mul_of_nonneg_left
    (pow_le_pow_left₀ (by omega) e.le 2) (by decide : (0:ℤ) ≤ 10)).trans u
  exact e.not_ge (f x m h (close_point h s z t r k l) (by nlinarith) (by omega) s)

end A366724.Vale.Beam
#print axioms A366724.Vale.Beam.exclude
