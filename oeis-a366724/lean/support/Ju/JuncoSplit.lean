import JuncoGate

namespace A366724.Junco
def slot (t z : Nat) : Nat :=
  let w := slice 5 (slots5*16) W5 t
  match z with
  | 0 => w
  | 1 => w >>> 16
  | 2 => (w >>> 16) >>> 16
  | _ => ((w >>> 16) >>> 16) >>> 16

def fragment (f : Nat → Bool) (v : Nat) :=
  if v=0 then true else f (v &&& 65535)

theorem parts {t : Nat} {f : Nat → Bool} (a : fragment f (slot t 0)=true)
    (b : fragment f (slot t 1)=true) (c : fragment f (slot t 2)=true)
    (d : fragment f (slot t 3)=true) (j : (slot t 3 >>> 16)=0) :
    visitPage 5 slots5 W5 t f = true := by
  have w (i v : Nat) (h : fragment f v=true) (l : visit f i (v >>> 16)=true) :
      visit f (i+1) v=true := by
    by_cases e : v=0
    · simp [visit,e]
    simp only [fragment,if_neg e] at h
    simp [visit,e,h,l]
  exact w 3 _ a (w 2 _ b (w 1 _ c (w 0 (slot t 3) d (by rw [j];rfl))))

def partF (t base n a : Nat) :=
  visitPage 7 slots7 W7 t fun b ↦ visitPage 9 slots9 W9 t fun c ↦
    visitPage 64 slots64 W64 t fun d ↦ block kept t n (base+a+b+c+d)

def part (t i : Nat) :=
  let v := vAt t
  let q := (discr v).toNat.sqrt + 1
  let base := (((lower v q/scale+Int.ofNat K).toNat/M)-4)*M
  let n := ((upper v q/scale+Int.ofNat K).toNat-base)/M+1
  (bound t base n q && decide ((slot t 3 >>> 16)=0)) &&
    fragment (partF t base n) (slot t i)

theorem join {t : Nat} (a : part t 0=true) (b : part t 1=true)
    (c : part t 2=true) (d : part t 3=true) : job kept t=true := by
  simp only [part,Bool.and_eq_true,decide_eq_true_eq] at a b c d
  unfold job
  dsimp only
  split
  · rfl
  rw [Bool.and_eq_true]
  exact ⟨a.1.1,parts a.2 b.2 c.2 d.2 a.1.2⟩

end A366724.Junco
#print axioms A366724.Junco.parts
#print axioms A366724.Junco.join
