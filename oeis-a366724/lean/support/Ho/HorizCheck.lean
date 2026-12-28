import HorizSweep
namespace A366724.Horizontal

deriving instance DecidableEq for Range

def bitField (n shift m : ℕ) : ℤ := ↑((n >>> shift)%m)
def weigh (n : ℕ) (i : ℤ) : ℤ :=
  if i=0 then 0 else bitField n (5*(if i < 0 then i+2 else i+1).toNat) 32-16
def floorN (n : ℕ) : ℤ := bitField n 32 2048-1024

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
  verify q w (pick ((c >>> 20)%64) w l) (floorN c) l &&
  verify q v (pick ((c >>> 26)%64) v l) (1-floorN c) l

def batch (q : Sector) : ℕ → List Cells → Bool
  | n,[] => n==0
  | n,a::l => both q (n%8796093022208) a && batch q (n >>> 43) l

variable {k d A B X : ℤ} {q : Sector} {n : ℕ} {l : Cells} {ls : List Cells} {t z : Func}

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

def checked (q : Sector) (n : ℕ) : Bool :=
  batch q n ((seeds q).flatMap (endings q))

theorem impossible (p : Within q k d) (c : checked q n)
    (lo : 24*(q.lo:ℤ)*k^2 ≤ 10000*B) (hi : 10000*B ≤ 24*(q.hi:ℤ)*k^2)
    (orig : hit k d A B X 0 0 0 (t 0) (z 0))
    (h : ∀ i : ℤ, |i| ≤ 2 → ∃ s, |s| ≤ 64 ∧ hit k d A B X 0 i s (t i) (z i)) : False := by
  obtain ⟨i,is',g,gs,a⟩ := locate p lo hi orig h
  obtain ⟨y,o⟩ := accepted c (List.mem_flatMap.mpr ⟨i,is',gs⟩ : g ∈ (seeds q).flatMap (endings q))
  unfold both at o
  rw [Bool.and_eq_true] at o
  exact deny p a lo hi (verified o.1) (verified o.2)

end A366724.Horizontal
#print axioms A366724.Horizontal.impossible
