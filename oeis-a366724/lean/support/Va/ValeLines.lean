import Mathlib.Data.Int.ModEq
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.GCongr

namespace A366724.Vale.Beam

def plane (x m : ℤ) := x^3-111*x*m^2-1600*m^3-261*x+5184

structure Line where
  p : ℤ
  q : ℤ
  u : ℤ
  v : ℤ

def batch (f : ℕ → Bool) : ℕ → Bool
  | 0 => true
  | n+1 => f n && batch f n

theorem take {n i : ℕ} {f : ℕ → Bool} (g : batch f n=true) (r : i < n) : f i=true := by
  induction n with
  | zero => omega
  | succ n ih =>
    rw [batch,Bool.and_eq_true] at g
    rcases Nat.lt_succ_iff.mp r |>.eq_or_lt with w|w
    · rw [w];exact g.1
    exact ih g.2 w

theorem model_mod {x m y l w : ℤ} (e : x ≡ y [ZMOD w]) (f : m ≡ l [ZMOD w]) :
    plane x m ≡ plane y l [ZMOD w] := by
  unfold plane
  exact ((((e.pow 3).sub (((Int.ModEq.refl 111).mul e).mul (f.pow 2))).sub
    ((Int.ModEq.refl 1600).mul (f.pow 3))).sub ((Int.ModEq.refl 261).mul e)).add (Int.ModEq.refl 5184)

def avoid (l : Line) (k : ℤ) (n : ℕ) :=
  decide (0 < n) && batch (fun i ↦ decide
    (plane ((l.u*k)%n+l.p%n*i) ((l.v*k)%n+l.q%n*i)%n ≠ 0)) n

variable {x m k : ℤ} {l : Line}

theorem disjoint {n : ℕ} (det : l.u*l.q-l.v*l.p=1) (s : avoid l k n=true)
    (h : plane x m=0) : x*l.q-m*l.p ≠ k := by
  intro v
  simp only [avoid,Bool.and_eq_true,decide_eq_true_eq] at s
  let t := l.u*m-l.v*x
  have a : l.u*k+l.p*t=x := by unfold t;linear_combination x*det-l.u*v
  have b : l.v*k+l.q*t=m := by unfold t;linear_combination m*det-l.v*v
  have p : 0 < (n:ℤ) := by exact_mod_cast s.1
  let i := (t%n).toNat
  have r : i < n := by
    have z := Int.emod_lt_of_pos t p
    omega
  have y : (i:ℤ) ≡ t [ZMOD n] := by
    rw [show (i:ℤ)=t%n from Int.toNat_of_nonneg (Int.emod_nonneg t p.ne')]
    exact Int.mod_modEq _ _
  have e := model_mod ((Int.mod_modEq (l.u*k) n).add ((Int.mod_modEq l.p n).mul y))
    ((Int.mod_modEq (l.v*k) n).add ((Int.mod_modEq l.q n).mul y))
  rw [a,b,h] at e
  have j := of_decide_eq_true (take s.2 r)
  unfold Int.ModEq at e
  rw [Int.zero_emod] at e
  exact j e


def orient (l : Line) : Line :=
  if l.u*l.q-l.v*l.p=1 then l else ⟨l.p,l.q,-l.u,-l.v⟩

theorem basic (l : Line) : (orient l).p=l.p ∧ (orient l).q=l.q := by
  unfold orient;split <;> exact ⟨rfl,rfl⟩

def digit (code i : ℕ) := (code >>> (8*i)) % 256

def passed (l : Line) (code : ℕ) :=
  let t := orient l
  decide (t.u*t.q-t.v*t.p=1) && batch (fun i ↦ avoid t i (digit code i)) 10

theorem separated {code : ℕ} (s : passed l code=true) (h : plane x m=0)
    (v : 0 ≤ x*l.q-m*l.p ∧ x*l.q-m*l.p ≤ 9) : False := by
  simp only [passed,Bool.and_eq_true,decide_eq_true_eq] at s
  let i := (x*l.q-m*l.p).toNat
  have r := take s.2 (i:=i) (by unfold i;omega)
  apply disjoint s.1 r h
  rw [(basic l).1,(basic l).2,show (i:ℤ)=x*l.q-m*l.p by unfold i;omega]

end A366724.Vale.Beam
#print axioms A366724.Vale.Beam.separated
