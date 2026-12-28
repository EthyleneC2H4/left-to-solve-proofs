import ChordSweep
namespace A366724.Chord

deriving instance DecidableEq for Range

def bitField (n shift m : ℕ) : ℤ := ↑((n >>> shift)%m)
def weigh (n : ℕ) (i : ℤ) : ℤ :=
  if i=0 then 0 else bitField n (4*(if i < 0 then i+3 else i+2).toNat) 16-8
def floorN (n : ℕ) : ℤ := bitField n 36 1024-512

def pick (k : ℕ) (w : Func) (l : Cells) : Dual :=
  let x := k%8
  let a := (x:ℤ)-3
  let b := ((k/8%8:ℕ):ℤ)-3
  let h := tot (fun i s ↦ w i*s) l
  let z := tot (fun i s ↦ i*(w i*s)) l
  if b=4 then ⟨1,z-a*h,fun i ↦ if i=a then -h else 0⟩
  else ⟨b-a,0,fun i ↦ if i=a then z-b*h else if i=b then a*h-z else 0⟩

def verify (q : Sector) (w : Func) (u : Dual) (n : ℤ) (l : Cells) :=
  @decide (Valid q w u n l) (by unfold Valid Form.negOn;infer_instance)

def both (q : Sector) (c : ℕ) (l : Cells) :=
  let w := weigh c
  let v i := -w i
  verify q w (pick ((c >>> 24)%64) w l) (floorN c) l &&
  verify q v (pick ((c >>> 30)%64) v l) (1-floorN c) l

def batch (q : Sector) : ℕ → List Cells → Bool
  | n,[] => n==0
  | n,a::l => both q (n%70368744177664) a && batch q (n >>> 46) l

variable {k d A B X Y : ℤ} {q : Sector} {n : ℕ} {l : Cells} {ls : List Cells} {t z : Func}

theorem accepted (y : batch q n ls) (h : l ∈ ls) : ∃ c, both q c l := by
  induction ls generalizing n with
  | nil => contradiction
  | cons a l' ih =>
    rw [batch,Bool.and_eq_true] at y
    rcases List.mem_cons.mp h with rfl|r
    · exact ⟨_,y.1⟩
    exact ih y.2 r

theorem verified {w : Func} {v : Dual} {j : ℤ} (h : verify q w v j l) :
    Valid q w v j l := by
  let : Decidable (Valid q w v j l) := by unfold Valid Form.negOn;infer_instance
  exact of_decide_eq_true h

def Complete (q : Sector) (xl : List State) : Prop :=
  ∀ x ∈ xl, ∃ n, batch q n (endings q x)

theorem empty (q : Sector) : Complete q [] := by intro _ h;contradiction

theorem next {b : State} {bl : List State} (h : batch q n (endings q b))
    (after : Complete q bl) : Complete q (b::bl) := by
  intro y hy
  rcases List.mem_cons.mp hy with rfl|v
  · exact ⟨n,h⟩
  exact after _ v

theorem impossible (p : Within q k d) (c : Complete q (seeds q))
    (lo : -12*d^2 ≤ B) (hi : 10*B ≤ 121*k^2-120*d^2)
    (orig : hit k d A B X Y 0 0 (t 0) (z 0))
    (h : ∀ i : ℤ, |i| ≤ 3 → ∃ s, |s| ≤ 90 ∧ hit k d A B X Y i s (t i) (z i)) : False := by
  obtain ⟨i,is',g,gs,a⟩ := locate p lo hi orig h
  obtain ⟨n,v⟩ := c _ is'
  obtain ⟨y,o⟩ := accepted v gs
  unfold both at o
  rw [Bool.and_eq_true] at o
  exact deny p a lo hi (verified o.1) (verified o.2)

end A366724.Chord
#print axioms A366724.Chord.impossible
