import FlexShape
namespace A366724.Flex
open Nine

def pw (w : Eight) : Eight :=
  ⟨max 0 w.a,max 0 w.b,max 0 w.c,max 0 w.d,max 0 w.e,max 0 w.f,max 0 w.g,max 0 w.h⟩
def neg (w : Eight) : Eight := ⟨-w.a,-w.b,-w.c,-w.d,-w.e,-w.f,-w.g,-w.h⟩
def mass (w s : Eight) := moment (pw w) s (fun _ r ↦ r^2)
def bulk (w s : Eight) (x : ℤ) :=
  100*moment w s lead+x*moment w s mid+24*(100-x)*mass w s
def slopeMax (q : Part) (w s : Eight) :=
  max 0 (max (bulk w s q.lo) (bulk w s q.hi))
def edge (w s : Eight) := max 0 (moment w s base + 192*mass w s)
def charge (q : Part) (w s : Eight) := 220*slopeMax q w s+edge w s

def tick (q : Part) (w s : Eight) :=
  (400*q.lo*U w s-60000*V w s)/(24*q.lo*q.lo)
def Check (q : Part) (u v n g : ℤ) : Prop :=
  g < 48400*quad u v n q.lo q.lo ∧
  g < 48400*quad u v n q.lo q.hi ∧
  g < 48400*quad u v n q.hi q.hi

def Ready (q : Part) (w s : Eight) : Prop :=
  moment w s (fun i _ ↦ i)=0 ∧ moment w s (fun i _ ↦ i^2)=0 ∧
  moment w s (fun _ r ↦ r)=0 ∧ moment w s (fun i r ↦ i*r)=0 ∧
  Check q (U w s) (V w s) (tick q w s) (charge q w s) ∧
  Check q (-U w s) (-V w s) (-(tick q w s)-1) (charge q (neg w) s)

def read (n : ℕ) : Eight :=
  let part (i : ℕ) : ℤ := (((n >>> (8*i))%256:ℕ):ℤ)-128
  ⟨part 0,part 1,part 2,part 3,part 4,part 5,part 6,part 7⟩

def verify (q : Part) (w s : Eight) : Bool :=
  @decide (Ready q w s) (by unfold Ready Check;infer_instance)

def trial (q : Part) (n : ℕ) : List ℤ → Bool
  | [a,b,c,d,e,f,g,h] => verify q (read (n%18446744073709551616)) ⟨a,b,c,d,e,f,g,h⟩
  | _ => false

def scan (q : Part) : ℕ → List (List ℤ) → Bool
  | n,[] => n==0
  | n,x::xs => trial q n x && scan q (n >>> 64) xs

variable {q : Part} {s : ℤ → ℤ} {data : ℕ}

theorem sound {xs : List (List ℤ)} {x : List ℤ}
    (ok : scan q data xs) (hx : x ∈ xs) : ∃ n, trial q n x := by
  induction xs generalizing data with
  | nil => simp at hx
  | cons a l ih =>
    rw [scan,Bool.and_eq_true] at ok
    rcases List.mem_cons.mp hx with rfl|g
    · exact ⟨data,ok.1⟩
    exact ih ok.2 g

theorem recover (ok : scan q data (table q))
    (h : sites.map s ∈ table q) : ∃ w, Ready q w (tab s) := by
  obtain ⟨n,hn⟩ := sound ok h
  let w := read (n%18446744073709551616)
  change verify q w (tab s)=true at hn
  let : Decidable (Ready q w (tab s)) := by unfold Ready Check;infer_instance
  unfold verify at hn
  rw [decide_eq_true_eq] at hn
  exact ⟨w,hn⟩
end A366724.Flex
#print axioms A366724.Flex.recover
