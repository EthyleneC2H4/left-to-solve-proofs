import BayProjectionMap

namespace A366724.Bay.Ridge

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
  exact ((((e.pow 3).sub (((Int.ModEq.refl 47).mul e).mul (f.pow 2))).sub
    ((Int.ModEq.refl 144).mul (f.pow 3))).sub ((Int.ModEq.refl 29).mul e)).add (Int.ModEq.refl 192)

def avoid (l : Line) (k : ℤ) (n : ℕ) :=
  decide (0 < n) && batch (fun i ↦ decide
    (plane (l.u*k+l.p*i) (l.v*k+l.q*i)%n ≠ 0)) n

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
  have e := model_mod ((Int.ModEq.refl (l.u*k)).add ((Int.ModEq.refl l.p).mul y))
    ((Int.ModEq.refl (l.v*k)).add ((Int.ModEq.refl l.q).mul y))
  rw [a,b,h] at e
  have j := of_decide_eq_true (take s.2 r)
  unfold Int.ModEq at e
  rw [Int.zero_emod] at e
  exact j e

structure Row extends Line where
  stop : ℤ
  zero : ℕ
  one : ℕ
  two : ℕ

def passed (r : Row) :=
  decide (r.u*r.q-r.v*r.p=1) && avoid r.toLine 0 r.zero &&
    avoid r.toLine 1 r.one && avoid r.toLine 2 r.two

theorem separated (r : Row) (s : passed r=true) (h : plane x m=0) :
    x*r.q-m*r.p < 0 ∨ 2 < x*r.q-m*r.p := by
  simp only [passed,Bool.and_eq_true,decide_eq_true_eq] at s
  obtain ⟨⟨⟨u,z⟩,a⟩,b⟩ := s
  have k0 := disjoint u z h
  have k1 := disjoint u a h
  have k2 := disjoint u b h
  omega

end A366724.Bay.Ridge
#print axioms A366724.Bay.Ridge.separated
