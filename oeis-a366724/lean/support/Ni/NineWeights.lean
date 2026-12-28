import NineGap
namespace A366724.Nine

structure Eight where
  a : ℤ
  b : ℤ
  c : ℤ
  d : ℤ
  e : ℤ
  f : ℤ
  g : ℤ
  h : ℤ

def eval8 (w : Eight) (a b c d e f g h : ℤ) :=
  w.a*a+w.b*b+w.c*c+w.d*d+w.e*e+w.f*f+w.g*g+w.h*h

def abs8 (w : Eight) : Eight := ⟨|w.a|,|w.b|,|w.c|,|w.d|,|w.e|,|w.f|,|w.g|,|w.h|⟩
def tab (s : ℤ → ℤ) : Eight := ⟨s (-1),s 1,s (-2),s 2,s (-3),s 3,s (-4),s 4⟩
def dot (w : Eight) (s : ℤ → ℤ) :=
  eval8 w (s (-1)) (s 1) (s (-2)) (s 2) (s (-3)) (s 3) (s (-4)) (s 4)

def moment (w s : Eight) (f : ℤ → ℤ → ℤ) :=
  eval8 w (f (-1) s.a) (f 1 s.b) (f (-2) s.c) (f 2 s.d)
    (f (-3) s.e) (f 3 s.f) (f (-4) s.g) (f 4 s.h)

def U (w s : Eight) := moment w s (fun i r ↦ i^3+3*r^2)
def V (w s : Eight) := moment w s (fun i r ↦ i^2*r)
def budget (w s : Eight) := moment (abs8 w) s toll
def index (w s : Eight) := (25600*U w s-60000*V w s)/98304

def Legal (w s : Eight) : Prop :=
  moment w s (fun i _ ↦ i)=0 ∧ moment w s (fun i _ ↦ i^2)=0 ∧
  moment w s (fun _ r ↦ r)=0 ∧ moment w s (fun i r ↦ i*r)=0 ∧
  Test (U w s) (V w s) (index w s) (budget w s) ∧
  Test (-U w s) (-V w s) (-(index w s)-1) (budget w s)

def decode (n : ℕ) : Eight :=
  let part (i : ℕ) : ℤ := ((n/512^i%512:ℕ):ℤ)-256
  ⟨part 0,part 1,part 2,part 3,part 4,part 5,part 6,part 7⟩

def runCheck (w s : Eight) : Bool :=
  @decide (Legal w s) (by unfold Legal Test; infer_instance)

def entry (n : ℕ) : List ℤ → Bool
  | [a,b,c,d,e,f,g,h] => runCheck (decode n) ⟨a,b,c,d,e,f,g,h⟩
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

theorem recover {ns : List ℕ} {s : ℤ → ℤ} (ok : batch ns table)
    (h : sites.map s ∈ table) : ∃ w, Legal w (tab s) := by
  obtain ⟨n,hn⟩ := checked ok h
  change runCheck (decode n) (tab s) = true at hn
  let : Decidable (Legal (decode n) (tab s)) := by unfold Legal Test;infer_instance
  unfold runCheck at hn
  rw [decide_eq_true_eq] at hn
  exact ⟨decode n,hn⟩

end A366724.Nine
#print axioms A366724.Nine.recover
