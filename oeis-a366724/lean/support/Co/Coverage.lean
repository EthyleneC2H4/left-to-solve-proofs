import BorderBand
namespace A366724.RowTest
open Local

variable {K v m P Q l u w : ℕ}

def lowerOK (K u w : ℕ) : Bool := decide
  (w ≤ K/3+1 ∨ (0 < w ∧ w ≤ K ∧ u < 3+area (K-1) (K+1-w)))

theorem Band.guarantee (a : Band K v m P Q) (mu : m ≤ u) (h : lowerOK K u w) : w ≤ v := by
  have cap := a.floor
  have high := a.high
  rcases of_decide_eq_true h with h|⟨hw,wk,g⟩
  · omega
  by_contra! bad
  have e := Local.span_mono (K-1) (show K+1-w ≤ K-v by omega)
  have := a.gap
  rw [area_eq (by omega)] at g
  omega

structure Interval where
  last : ℕ
  least : ℕ
  left : Ruler
  right : Ruler

def test (K l : ℕ) (c : Interval) :=
  lowerOK K c.last c.least &&
   (decide (capacity K < (c.least+1)*l) ||
    ((c.left.ok K false l c.last && c.right.ok (K-1) true l c.last) &&
     decide (c.left.limit K+c.right.limit (K-1)+1 < (c.least+1)*l+K)))

theorem test_sound {c : Interval} (a : Band K v m P Q) (lm : l ≤ m)
    (mu : m ≤ c.last) (h : test K l c) : False := by
  simp only [test,Bool.and_eq_true,Bool.or_eq_true,decide_eq_true_eq] at h
  have step : (c.least+1)*l ≤ (v+1)*m := Nat.mul_le_mul (Nat.succ_le_succ (a.guarantee mu h.1)) lm
  rcases h.2 with f|⟨⟨left,right⟩,low⟩
  · exact f.not_ge (step.trans a.width)
  have base := a.high
  have hm := a.hm
  have t := a.sum
  have r := Ruler.bound left a.front a.cp (by omega) lm mu
  have back : Q ≤ Local.span (K-1) (K-1+1) := by
    rw [Nat.sub_add_cancel (by omega : 1 ≤ K)]
    exact a.cq
  have s := Ruler.bound right a.back back (by omega) lm mu
  omega

def cover (K l : ℕ) : List Interval → Bool
  | [] => decide (capacity K < (K/3+2)*l)
  | c::cs => test K l c && cover K (c.last+1) cs

theorem cover_sound {cs : List Interval} (a : Band K v m P Q) (lm : l ≤ m)
    (h : cover K l cs) : False := by
  induction cs generalizing l with
  | nil =>
    rw [cover,decide_eq_true_eq] at h
    exact h.not_ge ((Nat.mul_le_mul (Nat.succ_le_succ a.floor) lm).trans a.width)
  | cons c cs ih =>
    rw [cover,Bool.and_eq_true] at h
    rcases le_or_gt m c.last with g|g
    · exact test_sound a lm g h.1
    exact ih g h.2

def atlas (K : ℕ) : List (List Interval) → Bool
  | [] => true
  | cs::ss => cover K K cs && atlas (K+1) ss

def Banned (k u : ℕ) : Prop :=
  ∀ {K v m P Q}, k ≤ K → K < u → Band K v m P Q → False

theorem atlas_sound {k u : ℕ} {ss : List (List Interval)} (h : atlas k ss)
    (e : k+ss.length=u) : Banned k u := by
  intro K v m P Q lk ku a
  induction ss generalizing k with
  | nil => simp only [List.length_nil] at e;omega
  | cons cs ss ih =>
    rw [atlas,Bool.and_eq_true] at h
    simp only [List.length_cons] at e
    rcases eq_or_lt_of_le lk with t|t
    · subst K; exact cover_sound a a.hm h.1
    exact ih h.2 (by omega) t

theorem Banned.glue {a b c : ℕ} (h : Banned a b) (t : Banned b c) : Banned a c := by
  intro K v m P Q l u g
  rcases lt_or_ge K b with e|e
  · exact h l e g
  exact t e u g

end A366724.RowTest
#print axioms A366724.RowTest.atlas_sound
