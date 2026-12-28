import ScopeList
namespace A366724.Bay.Scope
open WeierstrassCurve WeierstrassCurve.Affine MW Box

abbrev Tables := List (ℕ × ℕ)
def tag (s : Tables) (x : ℤ) : Bool :=
  s.all (fun p ↦ p.2.testBit (x%p.1).toNat)

def width : ℤ := 10^99
def lo (u : Vec) := (u.x.c-u.x.e)/width
def hi (u : Vec) := (u.x.c+u.x.e)/width
def fits (s : Tables) (side : Bool) (u : Vec) :=
  u.ok && decide (lo u=hi u) && (tag s (lo u)==side)

variable {t u : Vec} {x : ℚ} {xs ys : List Vec} {s : Tables}
theorem cross (a : t.x.Has x) (b : u.x.Has x) : lo t ≤ hi u := by
  apply Int.ediv_le_ediv (by decide : 0 < width)
  have y := abs_le.mp a
  have z := abs_le.mp b
  have p : (t.x.c:ℚ)-t.x.e ≤ u.x.c+u.x.e := by linarith only [y.1,z.2]
  exact_mod_cast p

theorem apart (h : xs.all (fits s true)=true) (g : ys.all (fits s false)=true)
    (l : Includes xs x) (r : Includes ys x) : False := by
  obtain ⟨a,u,b⟩ := l
  obtain ⟨c,v,d⟩ := r
  have y := List.all_eq_true.mp h a u
  have z := List.all_eq_true.mp g c v
  simp only [fits,Bool.and_eq_true,decide_eq_true_eq,beq_iff_eq] at y z
  have e := b y.1.1
  have f := d z.1.1
  have w : lo a=lo c := le_antisymm ((cross e f).trans z.1.2.ge) ((cross f e).trans y.1.2.ge)
  exact Bool.noConfusion (y.2.symm.trans ((congrArg (tag s) w).trans z.2))

variable {a b r : Vec} {P Q R : W.Point} {n : ℕ} {i j : ℤ}

theorem impossible (p : a.At P) (q : b.At Q) (f : r.At R)
    (h : (left n a).all (fits s true)=true) (g : (right n r b).all (fits s false)=true)
    (u : |i| < 2^n) (v : |j| < 2^n) : R ≠ i • P+j • Q := by
  intro e
  have y := rhs f q v
  rw [e,add_sub_cancel_right] at y
  exact apart h g (lhs p u) y

end A366724.Bay.Scope
#print axioms A366724.Bay.Scope.impossible
