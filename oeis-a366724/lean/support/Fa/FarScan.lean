import EndDates
namespace A366724.Depot
open Local
variable {v K b x y j n a i : ℕ}

def seek (r : ℕ) : ℕ → ℕ → ℕ → ℕ
  | 0,l,_ => l
  | n+1,l,u =>
    let m := (l+u)/2
    if floor24 m ≤ r then seek r n m u else seek r n l m

def excludes (v K b i : ℕ) : Bool :=
  let x := (i+1)*ceil24 v b
  let y := i*floor24 K
  let j := seek (x-y) 10 v K
  decide (x < y+floor24 v ∨
      (v ≤ j ∧ ceil24 v j+i*ceil24 v K < (i+1)*floor24 b ∧ x < y+floor24 (j+1)))

def usable (v K b : ℕ) : ℕ → Bool
  | 0 => false
  | i+1 => excludes v K b (i+1) || usable v K b i

theorem impossible (hv : 1 ≤ v) (e : Endpoints v K b x y)
    (lo : 1 ≤ i) (hi : i ≤ v) (g : excludes v K b i) : False := by
  obtain ⟨z,s,f,t⟩ := e.older i hi lo
  have d := Nat.mul_le_mul_left i e.final.lo
  have u := Nat.mul_le_mul_left i e.final.hi
  have a := Nat.mul_le_mul_left (i+1) e.prev.lo
  have b1 := Nat.mul_le_mul_left (i+1) e.prev.hi
  rw [excludes] at g
  rcases of_decide_eq_true g with c|⟨vj,l,r⟩
  · have := (floor_order hv f.level).trans f.lo
    omega
  generalize seek _ _ _ _=j at vj l r
  rcases le_or_gt s j with sj|js
  · have := f.hi.trans (ceil_order hv f.level sj)
    omega
  have := (floor_order (by omega : 1 ≤ j+1) js).trans f.lo
  omega

theorem no_single (hv : 1 ≤ v) (e : Endpoints v K b x y)
    (nv : n ≤ v) (ok : usable v K b n) : False := by
  induction n with
  | zero => simp [usable] at ok
  | succ n ih =>
    rw [usable,Bool.or_eq_true] at ok
    exact ok.elim (impossible hv e (Nat.succ_pos n) nv) (ih (by omega))

def active (K v : ℕ) := allPos (fun b ↦ decide (b < v) || usable v K b v) (K-1)
def verify (K : ℕ) := allPos (active K) ((K-1)/16)
def chunk (a n : ℕ) := allPos (fun i ↦ verify (a+i-1)) n

theorem cover (ok : chunk a n) (hv : 1 ≤ v) (l : a ≤ K) (r : K < a+n)
    (f : 16*v < K) (e : Endpoints v K b x y) (bk : b < K) : False := by
  have vb := e.prev.level
  rw [chunk,allPos_iff] at ok
  have c := ok (K-a+1) (by omega) (by omega)
  rw [show a+(K-a+1)-1=K by omega,verify,allPos_iff] at c
  have d := c v hv (by omega)
  rw [active,allPos_iff] at d
  have t := d b (by omega) (by omega)
  rw [Bool.or_eq_true,decide_eq_true_eq] at t
  exact no_single hv e le_rfl (t.resolve_left vb.not_gt)
end A366724.Depot
#print axioms A366724.Depot.cover
