import ScopeDiv
import MeasurePoints

namespace A366724.Bay.Scope
open WeierstrassCurve WeierstrassCurve.Affine MW

theorem whole_nat (n : ℕ) : (Box.whole n).Has n := by exact_mod_cast Box.holds (n:ℤ)

structure Vec where
  ok : Bool
  x : Box
  y : Box

namespace Vec
open Box

def flip (a : Vec) : Vec := ⟨a.ok,a.x,a.y.flip⟩
def finish (a b : Vec) (ok : Bool) (l : Box) : Vec :=
  let z := (((l.mul l).sub a.x).sub b.x).sub (whole 5)
  ⟨ok,z,(l.mul (a.x.sub z)).sub a.y⟩
def plus (a b : Vec) :=
  let d := a.x.sub b.x
  finish a b (a.ok && b.ok && d.free) ((a.y.sub b.y).div d)
def twice (a : Vec) :=
  let n := ((((a.x.mul a.x).mul (whole 3)).add ((whole 10).mul a.x)).sub (whole 619248))
  let d := (whole 2).mul a.y
  finish a a (a.ok && d.free) (n.div d)

def At (a : Vec) (P : W.Point) : Prop := a.ok=true →
  ∃ x y : ℚ, ∃ f : W.Nonsingular x y, P=Point.some x y f ∧ a.x.Has x ∧ a.y.Has y

variable {a b : Vec} {x y z t r : ℚ} {P Q : W.Point} {l : Box}

theorem At.coord (u : a.At P) (s : a.ok=true) : a.x.Has (MW.coord P) := by
  obtain ⟨_,_,_,rfl,g,_⟩ := u s
  exact g

theorem At.flip (u : a.At P) : a.flip.At (-P) := by
  intro h
  obtain ⟨x,y,f,rfl,s,t⟩ := u h
  rw [Point.neg_some]
  exact ⟨_,_,_,rfl,s,by rw [MW.neg];exact t.flip⟩

theorem written (s : a.x.Has x) (t : a.y.Has y) (k : b.x.Has z) (m : l.Has r)
    (f : W.Nonsingular (W.addX x z r) (W.addY x z y r)) (u : Bool) :
    ∃ X Y, ∃ g : W.Nonsingular X Y,
    Point.some _ _ f=Point.some X Y g ∧ (finish a b u l).x.Has X ∧ (finish a b u l).y.Has Y := by
  have h : (finish a b u l).x.Has (W.addX x z r) := by
    rw [add_x,sq]
    exact (((m.mul m).sub s).sub k).sub (whole_nat 5)
  refine ⟨_,_,_,rfl,h,?_⟩
  rw [show W.addY x z y r=r*(x-W.addX x z r)-y by rw [addY,MW.neg,negAddY];ring]
  exact (m.mul (s.sub h)).sub t

theorem At.plus (u : a.At P) (v : b.At Q) : (a.plus b).At (P+Q) := by
  intro w
  change (a.ok && b.ok && (a.x.sub b.x).free)=true at w
  simp only [Bool.and_eq_true] at w
  obtain ⟨x,y,h,rfl,s,t⟩ := u w.1.1
  obtain ⟨z,j,g,rfl,c,d⟩ := v w.1.2
  have e : x ≠ z := sub_ne_zero.mp ((s.sub c).ne w.2)
  have n := (t.sub d).div (s.sub c) w.2
  rw [Point.add_of_X_ne e]
  apply written s t c
  rw [slope_of_X_ne e]
  exact n

theorem At.twice (u : a.At P) : a.twice.At (P+P) := by
  intro w
  change (a.ok && ((whole 2).mul a.y).free)=true at w
  rw [Bool.and_eq_true] at w
  obtain ⟨x,y,h,rfl,s,t⟩ := u w.1
  have m := (((s.mul s).mul (whole_nat 3)).add ((whole_nat 10).mul s)).sub (whole_nat 619248)
  have n := m.div ((whole_nat 2).mul t) w.2
  have c : y ≠ W.negY x y := by rw [MW.neg];exact different ((on_iff x y).mp h.1)
  rw [Point.add_self_of_Y_ne c]
  apply written s t s
  rw [slope_of_Y_ne rfl c,MW.neg]
  norm_num at n
  simp only [MW.W]
  convert n using 1
  congr 1 <;> ring

end Vec
end A366724.Bay.Scope
#print axioms A366724.Bay.Scope.Vec.At.twice
#print axioms A366724.Bay.Scope.Vec.At.plus
