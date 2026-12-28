import CycEdge
namespace A366724.Rotation

def allowed (q : Cell) (i : ℕ) : Bool := @decide (permit q i) (by unfold permit; infer_instance)

def sum (q : Cell) (r : ℕ) : ℕ → List ℕ → ℤ
  | i,[] => weight q i r
  | i,j::js => weight q i j+sum q r j js

inductive Cover where
  | loop (i : ℕ) (rest : List ℕ)
  | vert (first second : Cover)
  | horiz (first second : Cover)

def midK (q : Cell) := 2*q.a*q.b/(q.a+q.b)
def midU (q : Cell) := (q.l+q.h)/2

def check : Cover → Cell → Bool
  | .loop i is',q => (i::is').all (allowed q) && decide (sum q i i is' < 0)
  | .vert t u,q =>
    check t { q with b:=midK q } && check u { q with a:=midK q+1 } &&
      decide (q.a ≤ midK q)
  | .horiz t u,q =>
    check t { q with h:=midU q } && check u { q with l:=midU q } &&
      decide (q.l ≤ midU q)

variable {q : Cell} {K v x m i r : ℕ}

theorem loop_sum (f : Fit q K m) (p : Run K v x m)
    (ok : permit q r) (is' : List ℕ) (h : ∀ j ∈ i::is', permit q j) :
    (last K x m i:ℤ)-last K x m r ≤ sum q r i is' := by
  induction is' generalizing i with
  | nil => exact permitted f p (h _ (by simp)) ok
  | cons z xs ih =>
    have u := permitted f p (h i (by simp)) (h z (by simp))
    have w := ih (i:=z) (fun j hj ↦ h j (List.mem_cons_of_mem _ hj))
    rw [sum]
    omega

theorem sound {T : Cover} (h : check T q) (f : Fit q K m) (p : Run K v x m) :
    False := by
  induction T generalizing q with
  | loop i rest =>
    rw [check,Bool.and_eq_true,decide_eq_true_eq] at h
    have t (j) (hj : j ∈ i::rest) : permit q j := by
      have a := List.all_eq_true.mp h.1 j hj
      let : Decidable (permit q j) := by unfold permit;infer_instance
      exact of_decide_eq_true a
    have z := loop_sum f p (t i (by simp)) rest t
    omega
  | vert t u ih₁ ih₂ =>
    rw [check,Bool.and_eq_true,Bool.and_eq_true,decide_eq_true_eq] at h
    rcases le_or_gt K (midK q) with l|l
    · exact ih₁ h.1.1 ⟨f.init,f.low,l,f.s,f.left,f.right,f.mp⟩
    exact ih₂ h.1.2 ⟨f.init.trans (h.2.trans (Nat.le_succ _)),l,f.high,
      f.s,f.left,f.right,f.mp⟩
  | horiz t u ih₁ ih₂ =>
    rw [check,Bool.and_eq_true,Bool.and_eq_true,decide_eq_true_eq] at h
    rcases le_total (S*K^3) (6*m*midU q) with l|l
    · exact ih₁ h.1.1 ⟨f.init,f.low,f.high,f.s,f.left,l,f.mp⟩
    exact ih₂ h.1.2 ⟨f.init,f.low,f.high,f.s.trans h.2,l,f.right,f.mp⟩

end A366724.Rotation
#print axioms A366724.Rotation.sound
