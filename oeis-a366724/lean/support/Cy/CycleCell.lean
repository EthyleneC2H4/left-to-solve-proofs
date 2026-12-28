import CycleWalk
import CycleLinear
import OrbitConstraints

namespace A366724.Bay.Cycle
open MW Orbit

structure Rule where
  mesh : Mesh
  mask : ℕ

def Rule.ok (r : Rule) (i j : ℤ) := r.mask.testBit (r.mesh.place i j)
def Fits (v : Goal) (n : ℕ) (r : Rule) : Prop :=
  ∀ x m i j : ℤ, ∀ e : plane x m=0, ∀ s : 6 ≤ m,
    point e s=word i j → v.Fits n x m → r.ok i j=true

variable {p : ℕ} [Fact p.Prime] {q : Grid} {x m i j : ℤ} {v : Goal} {n : ℕ}

def mat (p : ℕ) (q : Grid) (i j : ℤ) : Matrix p :=
  ⟨fst (q.vec p i j),snd (q.vec p (i+1) j)⟩

theorem matching (z : q.Ready p) (e : plane x m=0) (s : 6 ≤ m) (w : point e s=word i j) :
    (mat p q i j).At x m := by
  have b : Red (point e s) (q.vec p i j) := w.symm ▸ Grid.all z i j
  have c : Red (point e s+A) (q.vec p (i+1) j) := by
    rw [w,show word i j+A=word (i+1) j by rw [word,word,add_zsmul,one_zsmul];abel]
    exact Grid.all z _ _
  have y := (MW.between e s).1
  have h := project e s
  have u := Orbit.link h.1 (n:=num x m) (by omega) (P:=point e s) rfl b
  have t := Orbit.link (d:=D1 x m) (n:=N1 x m)
      (by unfold D1;omega) (by unfold D1 N1;omega) (fixed e s) c
  unfold den num at u
  unfold D1 N1 at t
  push_cast at u t
  simp only [mat,Matrix.At,Row.At,fst,snd]
  constructor
  · linear_combination u
  linear_combination t

def check (p : ℕ) [Fact p.Prime] (q : Grid) (v : Goal) (n f : ℕ) :=
  full q.g (fun a b ↦ f.testBit (q.g.place a b) || (mat p q a b).gone v n)

theorem passed (z : q.Ready p) (a : 0 < n) {f : ℕ} (h : check p q v n f=true) :
    Fits v n ⟨q.g,f⟩ := by
  intro x m i j e s w g
  obtain ⟨r,b,c,d⟩ := Mesh.inside z.1 i j
  have test := full_spec h r b c d
  have t := (Mesh.self z.1).at_place i j 0 0
  have k := Grid.reduce (p:=p) z.1 i j 0 0
  have l := Grid.reduce (p:=p) z.1 i j 1 0
  simp only [add_zero] at t k l
  simp only [t,mat,k,l,Bool.or_eq_true] at test
  exact test.resolve_right (Matrix.sound (matching z e s w) (Goal.valid e g a))

end A366724.Bay.Cycle
#print axioms A366724.Bay.Cycle.passed
