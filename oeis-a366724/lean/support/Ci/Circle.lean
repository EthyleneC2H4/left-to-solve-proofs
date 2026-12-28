import FrameTest
namespace A366724.RowTest

def linked (k l u : ℕ) (a b : Frame) (c : ℤ) : Bool :=
  decide (b.lower k l+c*l ≤ a.upper k l+1 ∧ b.lower k u+c*u ≤ a.upper k u+1)

def march (k : ℕ) (rev : Bool) (l u C : ℕ) (head cur : Frame) : List Frame → Bool
  | [] => (cur.ok k rev l u && decide (cur.ceiling k ≤ C)) && linked k l u cur head 1
  | n::ns => (cur.ok k rev l u && decide (cur.ceiling k ≤ C)) &&
      (linked k l u cur n 0 && march k rev l u C head n ns)

variable {k m l u C L : ℕ} {rev : Bool} {a b : Frame}

theorem step (lm : l ≤ m) (mu : m ≤ u) {c : ℤ} (e : linked k l u a b c) :
    b.lower k m+c*m ≤ a.upper k m+1 := by
  obtain ⟨h,i⟩ := of_decide_eq_true e
  exact bridge (b.up k) (a.down k) c lm mu h i

theorem go {t : ℤ} {ys : List Frame} (g : Grid k m rev L)
    (lg : C ≤ L) (lm : l ≤ m) (mu : m ≤ u)
    (co : (m:ℤ) ∣ (L:ℤ)-t) (e : march k rev l u C a b ys)
    (lo : b.lower k m ≤ t) : a.lower k m+m ≤ t := by
  induction ys generalizing b with
  | nil =>
    simp only [march,Bool.and_eq_true,decide_eq_true_eq] at e
    have hi := Frame.forbidden g (e.1.2.trans lg) e.1.1 lm mu co lo
    have cross := step lm mu e.2
    omega
  | cons n ns ih =>
    simp only [march,Bool.and_eq_true,decide_eq_true_eq] at e
    have hi := Frame.forbidden g (e.1.2.trans lg) e.1.1 lm mu co lo
    have cross := step lm mu e.2.1
    exact ih e.2.2 (by omega)

theorem circle {ys : List Frame} (g : Grid k m rev L) (hm : 1 ≤ m)
    (lm : l ≤ m) (mu : m ≤ u) (e : march k rev l u C a a ys) : L < C := by
  by_contra! le
  let n := (L:ℤ)-a.lower k m
  let t := a.lower k m+n%(m:ℤ)
  have co : (m:ℤ) ∣ (L:ℤ)-t := by
    exact ⟨n/(m:ℤ),by
      have h := Int.emod_add_mul_ediv n m
      unfold t
      unfold n at *
      omega⟩
  have e1 := Int.emod_nonneg n (show (m:ℤ) ≠ 0 by omega)
  have e2 := Int.emod_lt_of_pos n (show 0 < (m:ℤ) by omega)
  have := go g le lm mu co e (by unfold t;omega)
  unfold t at *
  omega
end A366724.RowTest
#print axioms A366724.RowTest.circle
