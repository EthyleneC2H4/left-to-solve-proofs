import GateSound
namespace A366724.Bay.Check

def cons (s : Sheet) (a : Atlas) : Atlas
  | 0 => s
  | n+1 => a n

theorem on_cons {s : Sheet} {a : Atlas} (u : s.Sound) (h : Sound a) :
    Sound (cons s a) := by
  intro i
  cases i with
  | zero => exact u
  | succ n => exact h n

theorem on_first {s : Sheet} (u : s.Sound) : Sound (fun _ ↦ s) := fun _ ↦ u

theorem sheet_of {p code : ℕ} (b : Book p code) (v : 2 < p) (k : p ≤ 50000)
    (a : p.Prime) : Sheet.Sound ⟨p,code⟩ := ⟨v,k,a,b⟩

end A366724.Bay.Check
#print axioms A366724.Bay.Check.on_cons
