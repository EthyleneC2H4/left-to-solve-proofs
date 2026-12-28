import Angles
namespace A366724.Seven

structure Six where
  a : ℤ
  b : ℤ
  c : ℤ
  d : ℤ
  e : ℤ
  f : ℤ

def eval6 (w : Six) (a b c d e f : ℤ) : ℤ :=
  w.a*a+w.b*b+w.c*c+w.d*d+w.e*e+w.f*f

def tab (s : ℤ → ℤ) : Six := ⟨s (-1),s 1,s (-2),s 2,s (-3),s 3⟩

def moment (w s : Six) (g : ℤ → ℤ → ℤ) : ℤ :=
  eval6 w (g (-1) s.a) (g 1 s.b) (g (-2) s.c) (g 2 s.d) (g (-3) s.e) (g 3 s.f)

def U (w s : Six) : ℤ := moment w s (fun i r ↦ i^3+3*r^2)
def V (w s : Six) : ℤ := moment w s (fun i r ↦ i^2*r)

def weightBound (w : Six) : Prop :=
  |w.a| ≤ 64 ∧ |w.b| ≤ 64 ∧ |w.c| ≤ 64 ∧ |w.d| ≤ 64 ∧ |w.e| ≤ 64 ∧ |w.f| ≤ 64

def Legal (w s : Six) : Prop :=
  weightBound w ∧ moment w s (fun i _ ↦ i)=0 ∧ moment w s (fun i _ ↦ i^2)=0 ∧
    moment w s (fun _ r ↦ r)=0 ∧ moment w s (fun i r ↦ i*r)=0 ∧
    |U w s| ≤ 2000 ∧ |V w s| ≤ 500 ∧ (-4*U w s+9*V w s)%16 ≠ 0

def decode (n : ℕ) : Six :=
  let atIndex (i : ℕ) : ℤ := ((n/129^i%129:ℕ):ℤ)-64
  ⟨atIndex 0,atIndex 1,atIndex 2,atIndex 3,atIndex 4,atIndex 5⟩

def runCheck (w s : Six) : Bool :=
  @decide (Legal w s) (by unfold Legal weightBound; infer_instance)

def entry (n : ℕ) : List ℤ → Bool
  | [a,b,c,d,e,f] => runCheck (decode n) ⟨a,b,c,d,e,f⟩
  | _ => false

def batch : List ℕ → List (List ℤ) → Bool
  | [],[] => true
  | n::ns,x::xs => entry n x && batch ns xs
  | _,_ => false

theorem checked {ns : List ℕ} {xs : List (List ℤ)} {x : List ℤ}
    (ok : batch ns xs) (hx : x ∈ xs) : ∃ n, entry n x := by
  induction ns generalizing xs with
  | nil => cases xs <;> simp [batch] at ok hx
  | cons n ns ih =>
    cases xs with
    | nil => simp at hx
    | cons a as' =>
      rw [batch,Bool.and_eq_true] at ok
      rcases List.mem_cons.mp hx with rfl|r
      · exact ⟨n,ok.1⟩
      exact ih ok.2 r

theorem recover {ns : List ℕ} {s : ℤ → ℤ} (ok : batch ns cells)
    (h : sites.map s ∈ cells) : ∃ w, Legal w (tab s) := by
  obtain ⟨n,hn⟩ := checked ok h
  change runCheck (decode n) (tab s) = true at hn
  let : Decidable (Legal (decode n) (tab s)) := by unfold Legal weightBound;infer_instance
  unfold runCheck at hn
  rw [decide_eq_true_eq] at hn
  exact ⟨decode n,hn⟩

end A366724.Seven
#print axioms A366724.Seven.recover
