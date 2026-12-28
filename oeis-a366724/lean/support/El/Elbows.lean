import Triple
/-! An inequality between the upper and lower ends of these intervals
can be checked just at the two ends of the range of possible steps. -/
namespace A366724.RowTest

def convexUp (g : ℕ → ℤ) : Prop :=
  ∀ l m u : ℕ, l ≤ m → m ≤ u →
   ((u:ℤ)-l)*g m ≤ ((u:ℤ)-m)*g l+((m:ℤ)-l)*g u

def convexDown (g : ℕ → ℤ) : Prop :=
  ∀ l m u : ℕ, l ≤ m → m ≤ u →
   ((u:ℤ)-m)*g l+((m:ℤ)-l)*g u ≤ ((u:ℤ)-l)*g m

theorem up_line (a b : ℤ) : convexUp (fun m ↦ a+b*m) := by
  intro l m u _ _
  exact le_of_eq (by ring)

theorem down_line (a b : ℤ) : convexDown (fun m ↦ a+b*m) := by
  intro l m u _ _
  exact le_of_eq (by ring)

variable {f g : ℕ → ℤ} {l m u : ℕ}

theorem convexUp.join (hf : convexUp f) (hg : convexUp g) :
    convexUp (fun m ↦ max (f m) (g m)) := by
  intro l m u lm mu
  dsimp only
  have a : (0:ℤ) ≤ (u:ℤ)-m := by omega
  have b : (0:ℤ) ≤ (m:ℤ)-l := by omega
  rcases le_total (f m) (g m) with le|le
  · rw [max_eq_right le]
    exact (hg l m u lm mu).trans (add_le_add
      (mul_le_mul_of_nonneg_left (le_max_right _ _) a)
      (mul_le_mul_of_nonneg_left (le_max_right _ _) b))
  rw [max_eq_left le]
  exact (hf l m u lm mu).trans (add_le_add
    (mul_le_mul_of_nonneg_left (le_max_left _ _) a)
    (mul_le_mul_of_nonneg_left (le_max_left _ _) b))

theorem convexDown.meet (hf : convexDown f) (hg : convexDown g) :
    convexDown (fun m ↦ min (f m) (g m)) := by
  intro l m u lm mu
  dsimp only
  have a : (0:ℤ) ≤ (u:ℤ)-m := by omega
  have b : (0:ℤ) ≤ (m:ℤ)-l := by omega
  rcases le_total (f m) (g m) with le|le
  · rw [min_eq_left le]
    exact (add_le_add (mul_le_mul_of_nonneg_left (min_le_left _ _) a)
      (mul_le_mul_of_nonneg_left (min_le_left _ _) b)).trans (hf l m u lm mu)
  rw [min_eq_right le]
  exact (add_le_add (mul_le_mul_of_nonneg_left (min_le_right _ _) a)
    (mul_le_mul_of_nonneg_left (min_le_right _ _) b)).trans (hg l m u lm mu)

theorem bridge (hf : convexUp f) (hg : convexDown g) (c : ℤ)
    (lm : l ≤ m) (mu : m ≤ u)
    (a : f l+c*l ≤ g l+1) (b : f u+c*u ≤ g u+1) : f m+c*m ≤ g m+1 := by
  rcases eq_or_lt_of_le lm with e|r
  · subst m; exact a
  apply le_of_mul_le_mul_left _ (show 0 < (u:ℤ)-l by omega)
  have h := mul_le_mul_of_nonneg_left a (show 0 ≤ (u:ℤ)-m by omega)
  have i := mul_le_mul_of_nonneg_left b (show 0 ≤ (m:ℤ)-l by omega)
  linarith only [h,i,hf l m u lm mu,hg l m u lm mu]

def area (k j : ℕ) := j*(j-1)*(3*k+4-2*j)/6

theorem area_eq {k j : ℕ} (hj : j ≤ k+1) : area k j = Local.span k j := by
  rcases Nat.eq_zero_or_pos j with e|e
  · subst j; simp [area,Local.span]
  have eq := formula hj
  have t : j*(j-1)*(3*k+4-2*j) = 6*Local.span k j := by
    apply Int.ofNat_inj.mp
    rw [Nat.cast_mul, Nat.cast_mul,Nat.cast_sub (by omega),Nat.cast_sub (by omega),
      Nat.cast_mul]
    push_cast
    exact eq.symm
  rw [area,t,Nat.mul_div_cancel_left _ (by decide : 0 < (6:ℕ))]

structure Frame where
  j : ℕ
  p : ℕ
  q : ℕ
  d : ℕ
  shift : ℤ

namespace Frame
def mr (w : Frame) (i : ℕ) := w.j+i*w.p
def beta (w : Frame) (i : ℕ) : ℤ := w.shift - (i:ℤ)*w.q
def edge (w : Frame) (k i a m : ℕ) : ℤ :=
  (area k (w.mr i+a) : ℤ) + w.beta i*m

def lower (w : Frame) (k m : ℕ) : ℤ :=
  max (w.edge k 0 0 m) (max (w.edge k 1 0 m) (max (w.edge k 2 0 m) (w.edge k w.d 0 m)))
def upper (w : Frame) (k m : ℕ) : ℤ :=
  min (w.edge k 0 1 m) (min (w.edge k 1 1 m) (min (w.edge k 2 1 m) (w.edge k w.d 1 m)))
def ceiling (w : Frame) (k : ℕ) := area k (w.mr w.d+1)

theorem up (w : Frame) (k : ℕ) : convexUp (w.lower k) := by
  have t (i : ℕ) : convexUp (w.edge k i 0) := up_line _ _
  exact (t 0).join ((t 1).join ((t 2).join (t w.d)))

theorem down (w : Frame) (k : ℕ) : convexDown (w.upper k) := by
  have t (i : ℕ) : convexDown (w.edge k i 1) := down_line _ _
  exact (t 0).meet ((t 1).meet ((t 2).meet (t w.d)))

end Frame
end A366724.RowTest
#print axioms A366724.RowTest.Frame.up
#print axioms A366724.RowTest.bridge
