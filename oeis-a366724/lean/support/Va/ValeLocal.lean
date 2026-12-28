import ValeSpecial
import ValeVerify
namespace A366724.Vale
open Elm

def delta : ℕ → Elm ℤ
  | 0 => 1
  | 1 => alpha 8220 1
  | 2 => alpha 24496684 2209
  | 3 => alpha 95586192 10609
  | 4 => alpha 24500873508 303601
  | 5 => alpha 28091884176 100489
  | 6 => alpha 2233605840 5929
  | 7 => alpha 1241626209168 140968129
  | _ => 0

abbrev Cert := ℕ × Ark.Record
def read (q : Ark.Record) : Elm ℤ := ⟨q.1,q.2.1,q.2.2⟩

def audit (g : ℕ) (q : Ark.Record) (c : Cert) : Bool :=
  if c.1 < 8 then decide (read q*delta c.1=(read c.2)^2) else !allow g (read q)

def validate (g : ℕ) : Ark.Hits → List Cert → Bool
  | [],_ => true
  | _::_,[] => false
  | q::w,c::v => audit g q c && validate g w v

def tested (g : ℕ) : Verdict := fun x y z ↦
  allow g ⟨x,y,z⟩=true → ∃ i, i < 8 ∧ ∃ v : Elm ℤ, (⟨x,y,z⟩:Elm ℤ)*delta i=v^2

variable {g h n : ℕ} {k b : ℤ} {S : List Ark.Mod} {w : Ark.Hits} {c : List Cert}
theorem verify (e : validate g w c=true) : ∀ y ∈ w, tested g y.1 y.2.1 y.2.2 := by
  induction w generalizing c with
  | nil => simp
  | cons q w ih =>
    cases c with
    | nil => simp [validate] at e
    | cons r c =>
      rw [validate,Bool.and_eq_true] at e
      intro y v
      rcases List.mem_cons.mp v with eq|mem
      · subst y
        intro h
        have t := e.1
        unfold audit at t
        split at t
        · next l => exact ⟨r.1,l,read r.2,of_decide_eq_true t⟩
        change allow g (read q)=true at h
        rw [h] at t
        contradiction
      exact ih e.2 _ mem

theorem rows (gp : 0 < g) (ok : Valid g k S)
    (t : Ark.batch (row h g (g*k) w S) b n=true) (r : validate g w c=true) :
    Pane h g k b n (tested g) :=
  apply_pane (X:=tested g) gp ok t (verify r)

end A366724.Vale
#print axioms A366724.Vale.rows
