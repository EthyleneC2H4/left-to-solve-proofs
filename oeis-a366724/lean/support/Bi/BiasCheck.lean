import BiasSweep
namespace A366724.Bias
open Chord

def verify (g : Bool) (q : Sector) (w : Func) (u : Dual) (n : ℤ) (l : Cells) :=
  @decide (Bias.Valid g q w u n l) (by unfold Bias.Valid Form.negOn;infer_instance)

def both (g : Bool) (q : Sector) (c : ℕ) (l : Cells) :=
  let w := weigh c
  let v i := -w i
  verify g q w (pick ((c >>> 24)%64) w l) (floorN c) l &&
  verify g q v (pick ((c >>> 30)%64) v l) (1-floorN c) l

def batch (g : Bool) (q : Sector) : ℕ → List Cells → Bool
  | n,[] => n==0
  | n,a::l => both g q (n%70368744177664) a && batch g q (n >>> 46) l

variable {g : Bool} {k d A B X Y : ℤ} {q : Sector} {n : ℕ} {l : Cells} {ls : List Cells} {t z : Func}

theorem accepted (y : batch g q n ls) (h : l ∈ ls) : ∃ c, both g q c l := by
  induction ls generalizing n with
  | nil => contradiction
  | cons a l' ih =>
    rw [batch,Bool.and_eq_true] at y
    rcases List.mem_cons.mp h with rfl|r
    · exact ⟨_,y.1⟩
    exact ih y.2 r

theorem verified {w : Func} {v : Dual} {j : ℤ} (h : verify g q w v j l) :
    Bias.Valid g q w v j l := by
  let : Decidable (Bias.Valid g q w v j l) := by unfold Bias.Valid Form.negOn;infer_instance
  exact of_decide_eq_true h

def Complete (g : Bool) (q : Sector) (xl : List State) : Prop :=
  ∀ x ∈ xl, ∃ n, batch g q n (endings q x)

theorem empty (g : Bool) (q : Sector) : Complete g q [] := by intro _ h;contradiction

theorem next {b : State} {bl : List State} (h : batch g q n (endings q b))
    (after : Complete g q bl) : Complete g q (b::bl) := by
  intro y hy
  rcases List.mem_cons.mp hy with rfl|v
  · exact ⟨n,h⟩
  exact after _ v

theorem impossible (p : Within q k d) (c : Complete g q (seeds g q))
    (qh : q.h ≤ 71)
    (lo : low g*k^2-120*d^2 ≤ 10*B) (hi : 10*B ≤ high g*k^2-120*d^2)
    (orig : hit k d A B X Y 0 0 (t 0) (z 0))
    (h : ∀ i : ℤ, |i| ≤ 3 → ∃ s, |s| ≤ 110 ∧ hit k d A B X Y i s (t i) (z i)) : False := by
  obtain ⟨i,is',g,gs,a⟩ := locate p qh lo hi orig h
  obtain ⟨n,v⟩ := c _ is'
  obtain ⟨y,o⟩ := accepted v gs
  unfold both at o
  rw [Bool.and_eq_true] at o
  exact deny p a lo hi (verified o.1) (verified o.2)

end A366724.Bias
#print axioms A366724.Bias.impossible
