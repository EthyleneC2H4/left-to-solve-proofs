import PeakVal
import PeakTwo
import PeakThree
import PeakVerify

namespace A366724.Peak
open Elm

def is_direct (a : Elm ℤ) : Bool :=
  let u := (a.y-5)/2
  decide (a.z=12 ∧ a.y=2*u+5 ∧ a.x=u^2+22608)

def review (g : ℕ) (r : Ark.Record) : Bool :=
  let a : Elm ℤ := ⟨r.1,r.2.1,r.2.2⟩
  is_direct a || !(Binary.ok a && smallOk g a && ContentOk g a)

def tested (g : ℕ) : Verdict := fun x y z ↦ review g (x,y,z)=true

theorem is_square {P : Base} {a : Elm ℤ}
    (v : tested P.g a.x a.y a.z) (h : Linked P a) :
    ∃ u : Elm ℤ, a=u^2 := by
  change (is_direct a || !(Binary.ok a && smallOk P.g a && ContentOk P.g a))=true at v
  rw [Binary.valid h,small_ok h,legitimate h] at v
  have b : is_direct a=true := by simpa using v
  simp only [is_direct,decide_eq_true_eq] at b
  obtain ⟨c,d,e⟩ := b
  refine ⟨⟨(a.y-5)/2,1,0⟩,?_⟩
  rw [sq]
  ext <;> simp only [mul_def,prod] <;> linarith only [c,d,e]

theorem rows {g h n : ℕ} {k b : ℤ} {S : List Ark.Mod} {w : Ark.Hits}
    (gp : 0 < g) (ok : Valid g k S)
    (t : Ark.batch (row h g (g*k) w S) b n=true) (r : w.all (review g)=true) :
    Pane h g k b n (tested g) := by
  exact apply_pane (X:=tested g) gp ok t (fun a v ↦ List.all_eq_true.mp r _ v)

end A366724.Peak
#print axioms A366724.Peak.is_square
#print axioms A366724.Peak.rows
