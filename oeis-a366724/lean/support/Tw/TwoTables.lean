import InsidePhase
namespace A366724.RowTest
variable {k v m L l t : ℕ}

def openFrame (n : ℕ) : Frame :=
  ⟨n/8192%512,n/1024%8+1,n/512%2+1,n/256%2+2,((n%256:ℕ):ℤ)-128⟩

def openList (n : ℕ) : ℕ → List Frame
  | 0 => []
  | r+1 => if n=0 then [] else openFrame n :: openList (n/4194304) r

def openGauge (k n : ℕ) : Ruler :=
  if n<512 then .broad n else
  let w := openFrame n
  let ws := openList (n/4194304) 12
  .frames (frameHeight k w ws) w ws

def checkEnd (k l u w n : ℕ) : Bool :=
  let a := openGauge k n
  lowerOK (k+1) u w &&
   (decide (tripleRate k ≤ (w+1)*l) ||
    (a.ok k false l u && decide (a.limit k ≤ area k k)))

theorem checkEnd_sound {w n : ℕ} (g : Two k v m L)
    (a : l ≤ m) (b : m ≤ t) (h : checkEnd k l t w n) : False := by
  simp only [checkEnd,Bool.and_eq_true,Bool.or_eq_true,decide_eq_true_eq] at h
  have aa : (w+1)*l ≤ (v+1)*m :=
    Nat.mul_le_mul (Nat.succ_le_succ (g.guarantee b h.1)) a
  rcases h.2 with u|⟨u,r⟩
  · exact g.room.not_ge (u.trans aa)
  rw [area_eq (by omega)] at r
  have q := r.trans g.full
  have d := g.hm
  generalize openGauge k n = x at q u r
  cases x with
  | full =>
    rw [Ruler.limit,area_eq le_rfl] at r
    have := Local.span_mono k (show k ≤ k+1 by omega)
    omega
  | broad j =>
    rw [Ruler.ok,decide_eq_true_eq] at u
    obtain ⟨a1,a2,a3,a4⟩ := u
    rw [Ruler.limit,area_eq (by omega)] at q
    exact (wide g.grid (by omega) a1 a2 (by omega) (by omega)).not_ge q
  | frames C w ws => exact (circle g.grid (by omega) a b u).not_ge q

def checks (k l : ℕ) : List ℕ → Bool
  | h::n::rs => checkEnd k l (h/512) (h%512) n && checks k (h/512+1) rs
  | _ => decide (tripleRate k ≤ ((k+1)/3+2)*l)

theorem checks_sound {l : ℕ} (g : Two k v m L) (ns : List ℕ) (a : l ≤ m)
    (h : checks k l ns) : False := by
  match ns with
  | [] | [_] =>
    change decide (tripleRate k ≤ ((k+1)/3+2)*l) = true at h
    rw [decide_eq_true_eq] at h
    exact g.room.not_ge (h.trans (Nat.mul_le_mul (Nat.succ_le_succ g.floor) a))
  | i::n::rs =>
    rw [checks,Bool.and_eq_true] at h
    rcases le_or_gt m (i/512) with b|b
    · exact checkEnd_sound g a b h.1
    exact checks_sound g rs b h.2

def table (k : ℕ) : List (List ℕ) → Bool
  | [] => true
  | xs::xss => checks k (k+1) xs && table (k+1) xss

def ZeroTwo (b e : ℕ) := ∀ {k v m L}, b ≤ k → k < e → Two k v m L → False

theorem via_table {a b : ℕ} {ns : List (List ℕ)} (h : table a ns)
    (e : a+ns.length=b) : ZeroTwo a b := by
  intro k v m L s t g
  induction ns generalizing a with
  | nil => rw [List.length_nil] at e; omega
  | cons x xs ih =>
    rw [table,Bool.and_eq_true] at h
    rw [List.length_cons] at e
    rcases eq_or_lt_of_le s with r|r
    · subst a; exact checks_sound g x g.hm h.1
    exact ih h.2 (by omega) r

theorem ZeroTwo.glue {a b c : ℕ} (r : ZeroTwo a b) (s : ZeroTwo b c) : ZeroTwo a c := by
  intro k v m L l u g
  rcases lt_or_ge k b with h|h
  · exact r l h g
  exact s h u g

end A366724.RowTest
#print axioms A366724.RowTest.via_table
