import CycleValue
namespace A366724.Bay.Cycle
open A366724.Bay.Orbit

structure Row (p : ℕ) where
  a : ZMod p
  b : ZMod p
  c : ZMod p

variable {p : ℕ}

def Row.At (r : Row p) (x y : ZMod p) := r.a*x+r.b*y=r.c

def fst (u : Pair (ZMod p)) : Row p :=
  ⟨5*(u.a+2*u.b)-51154*u.b,126*(u.a+2*u.b)+207180*u.b,
   318*(u.a+2*u.b)-413316*u.b⟩

def snd (u : Pair (ZMod p)) : Row p :=
  ⟨71*(u.a+2*u.b)-138368*u.b,394*(u.a+2*u.b)-222692*u.b,
   433*(u.a+2*u.b)-233978*u.b⟩

structure Matrix (p : ℕ) where
  f : Row p
  g : Row p

namespace Matrix

def det (s : Matrix p) := s.f.a*s.g.b-s.g.a*s.f.b
def one (s : Matrix p) := s.f.c*s.g.b-s.g.c*s.f.b
def two (s : Matrix p) := s.f.a*s.g.c-s.g.a*s.f.c
def At (s : Matrix p) (x y : ZMod p) := s.f.At x y ∧ s.g.At x y

theorem cramer {s : Matrix p} {x y : ZMod p} (h : s.At x y) :
    s.one=s.det*x ∧ s.two=s.det*y := by
  obtain ⟨a,b⟩ := h
  unfold Row.At at a b
  unfold one two det
  constructor
  · linear_combination -s.g.b*a+s.f.b*b
  linear_combination s.g.a*a-s.f.a*b

def clears (s : Matrix p) (g : Goal) (n : ℕ) (x m : ZMod p) :=
  ! ((decide (s.f.a*x+s.f.b*m=s.f.c) && decide (s.g.a*x+s.g.b*m=s.g.c)) &&
    g.trial n x m)

variable [Fact p.Prime] {s : Matrix p} {g : Goal} {n : ℕ} {x m : ZMod p}

def single (s : Matrix p) (g : Goal) (n : ℕ) (l : Row p) :=
  if l.a ≠ 0 then Ridge.batch (fun i ↦ s.clears g n ((l.c-l.b*i)/l.a) i) p
  else if l.b ≠ 0 then Ridge.batch (fun i ↦ s.clears g n i ((l.c-l.a*i)/l.b)) p
  else decide (l.c ≠ 0)

def gone (s : Matrix p) (g : Goal) (n : ℕ) :=
  if s.det ≠ 0 then s.clears g n (s.one/s.det) (s.two/s.det)
  else if s.one ≠ 0 ∨ s.two ≠ 0 then true
  else if s.f.a=0 ∧ s.f.b=0 ∧ s.f.c=0 then s.single g n s.g
  else s.single g n s.f

omit [Fact p.Prime] in
theorem stay (h : s.At x m) (v : g.trial n x m=true) : s.clears g n x m ≠ true := by
  unfold At Row.At at h
  simp [clears,h.1,h.2,v]

theorem remains (h : s.At x m) (v : g.trial n x m=true)
    {l : Row p} (t : l.At x m) : s.single g n l ≠ true := by
  intro k
  unfold single at k
  unfold Row.At at t
  apply stay h v
  split at k
  next z =>
    have w := Ridge.take k m.val_lt
    rw [ZMod.natCast_zmod_val,show (l.c-l.b*m)/l.a=x by
      rw [div_eq_iff z];linear_combination -t] at w
    exact w
  split at k
  next z =>
    have w := Ridge.take k x.val_lt
    rw [ZMod.natCast_zmod_val,show (l.c-l.a*x)/l.b=m by
      rw [div_eq_iff z];linear_combination -t] at w
    exact w
  next y =>
    rename_i z
    simp only [ne_eq,not_not] at y z
    exfalso
    apply of_decide_eq_true k
    simpa [y,z] using t.symm

theorem sound (h : s.At x m) (v : g.trial n x m=true) : s.gone g n ≠ true := by
  obtain ⟨u,w⟩ := cramer h
  unfold gone
  split
  next z =>
    rw [u,w,mul_div_cancel_left₀ _ z,mul_div_cancel_left₀ _ z]
    exact stay h v
  next z =>
    rw [not_not.mp z,zero_mul] at u w
    rw [if_neg (not_or_intro (not_not.mpr u) (not_not.mpr w))]
    split
    · exact remains h v h.2
    exact remains h v h.1

end Matrix
end A366724.Bay.Cycle
#print axioms A366724.Bay.Cycle.Matrix.sound
