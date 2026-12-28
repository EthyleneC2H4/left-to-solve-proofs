import CycleWindow
import OrbitStart
namespace A366724.Bay.Cycle.Grid
open WeierstrassCurve WeierstrassCurve.Affine MW Orbit

variable {p : ℕ} [Fact p.Prime] {q : Grid} {a b : ℤ}

theorem walk (P Q : W.Point) (x y : ℤ) (live : q.g.Live)
    (h : q.pulse p a b=true) (g : Red Q (q.vec p a b)) (f : Red P (q.vec p x y))
    (v : Red (P+Q) (q.vec p (x+a) (y+b))) (i : ℤ) :
    Red (P+i • Q) (q.vec p (x+i*a) (y+i*b)) := by
  let atIndex (i : ℤ) := Red (P+i • Q) (q.vec p (x+i*a) (y+i*b))
  have k : ∀ i : ℤ, atIndex i ∧ atIndex (i+1) := by
    intro j
    induction j using Int.induction_on with
    | zero => simpa [atIndex,zero_zsmul,one_zsmul] using And.intro f v
    | succ i ih =>
      refine ⟨ih.2,?_⟩
      have t := (safe live h (x+((i:ℤ)+1)*a) (y+((i:ℤ)+1)*b)).1
      have d : Red (P+((i:ℤ)+1) • Q-Q)
          (q.vec p (x+((i:ℤ)+1)*a-a) (y+((i:ℤ)+1)*b-b)) := by
        rw [add_zsmul,one_zsmul,← add_assoc,add_sub_cancel_right,
          show x+((i:ℤ)+1)*a-a=x+i*a by ring,
          show y+((i:ℤ)+1)*b-b=y+i*b by ring]
        exact ih.1
      unfold atIndex
      rw [add_zsmul,one_zsmul,← add_assoc,
        show x+((i:ℤ)+1+1)*a=x+((i:ℤ)+1)*a+a by ring,
        show y+((i:ℤ)+1+1)*b=y+((i:ℤ)+1)*b+b by ring]
      exact advance t ih.2 g d
    | pred i ih =>
      rw [sub_add_cancel]
      refine ⟨?_,ih.1⟩
      have t := (safe live h (x+ (-(i:ℤ))*a) (y+ (-(i:ℤ))*b)).2
      have d : Red (P+ (-(i:ℤ)) • Q- -Q)
          (q.vec p (x+ (-(i:ℤ))*a+a) (y+ (-(i:ℤ))*b+b)) := by
        rw [sub_neg_eq_add,add_assoc]
        simpa only [one_zsmul,add_zsmul,add_mul,one_mul,add_assoc,atIndex] using ih.2
      have w : Red (-Q) (q.vec p a b) := by unfold Red residue;rw [raw_neg];exact g
      unfold atIndex
      rw [sub_zsmul,one_zsmul,← add_assoc,
        show x+ (-(i:ℤ)-1)*a=x+ (-(i:ℤ))*a-a by ring,
        show y+ (-(i:ℤ)-1)*b=y+ (-(i:ℤ))*b-b by ring]
      exact advance t ih.1 w d
  exact (k i).1

def Ready (p : ℕ) [Fact p.Prime] (q : Grid) :=
  q.g.Live ∧ (q.vec p 0 0).b=0 ∧ matchX 11904 (q.vec p 1 0) ∧
    matchX (13668768/8281) (q.vec p 0 1) ∧ matchX (356902928677/294946276) (q.vec p 1 1) ∧
    q.pulse p 1 0=true ∧ q.pulse p 0 1=true

instance (p : ℕ) [Fact p.Prime] (q : Grid) : Decidable (Ready p q) := by
  unfold Ready matchX
  infer_instance

theorem starts (h : q.Ready p) :
    Red 0 (q.vec p 0 0) ∧ Red A (q.vec p 1 0) ∧ Red B (q.vec p 0 1) ∧
    Red (A+B) (q.vec p 1 1) := by
  refine ⟨red ?_,red ?_,red ?_,?_⟩
  · change ((1:ℤ):ZMod p)*(q.vec p 0 0).b=(q.vec p 0 0).a*((0:ℤ):ZMod p)
    rw [h.2.1,Int.cast_zero,mul_zero,mul_zero]
  · change ((11904:ℚ).num:ZMod p)*(q.vec p 1 0).b=(q.vec p 1 0).a*(((11904:ℚ).den:ℤ):ZMod p)
    rw [Int.cast_natCast];exact h.2.2.1
  · change ((13668768/8281:ℚ).num:ZMod p)*(q.vec p 0 1).b=
      (q.vec p 0 1).a*(((13668768/8281:ℚ).den:ℤ):ZMod p)
    rw [Int.cast_natCast];exact h.2.2.2.1
  rw [Seed.sum]
  apply red
  change ((356902928677/294946276:ℚ).num:ZMod p)*(q.vec p 1 1).b=
      (q.vec p 1 1).a*(((356902928677/294946276:ℚ).den:ℤ):ZMod p)
  rw [Int.cast_natCast];exact h.2.2.2.2.1

theorem all (h : q.Ready p) (i j : ℤ) : Red (word i j) (q.vec p i j) := by
  obtain ⟨a,b,c,d⟩ := starts h
  have e : Red (j • B) (q.vec p 0 j) := by
    simpa only [zero_add,mul_zero,mul_one] using walk 0 B 0 0 h.1 h.2.2.2.2.2.2 c a
      (by simpa only [zero_add] using c) j
  have f : Red (j • B+A) (q.vec p 1 j) := by
    rw [add_comm]
    simpa only [zero_add,add_zero,mul_zero,mul_one] using
      walk A B 1 0 h.1 h.2.2.2.2.2.2 c b (by simpa only [zero_add,add_zero] using d) j
  rw [word,add_comm]
  simpa only [zero_add,add_zero,mul_zero,mul_one] using
    walk (j • B) A 0 j h.1 h.2.2.2.2.2.1 b e (by simpa only [zero_add,add_zero] using f) i

end A366724.Bay.Cycle.Grid
#print axioms A366724.Bay.Cycle.Grid.all
