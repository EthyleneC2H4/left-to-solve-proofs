import OrbitPeriod
import ScaleSeed

namespace A366724.Bay.Orbit
open WeierstrassCurve WeierstrassCurve.Affine MW

def matchX (x : ℚ) {p : ℕ} (a : Pair (ZMod p)) := (x.num:ZMod p)*a.b=a.a*x.den

def Ready (p : ℕ) [Fact p.Prime] (l : Table) (t : ℤ) :=
  (vec p l 0).b=0 ∧ matchX 11904 (vec p l 1) ∧
  matchX (13668768/8281) (vec p l t) ∧
  matchX (356902928677/294946276) (vec p l (1+t)) ∧ Pulse p l 1 ∧ Pulse p l t

instance (p : ℕ) [Fact p.Prime] (l : Table) (t : ℤ) : Decidable (Ready p l t) := by
  unfold Ready matchX
  infer_instance

variable {p : ℕ} [Fact p.Prime] {l : Table} {t : ℤ}

theorem starts (h : Ready p l t) :
    Red 0 (vec p l 0) ∧ Red A (vec p l 1) ∧ Red B (vec p l t) ∧
    Red (A+B) (vec p l (1+t)) := by
  refine ⟨red ?_,red ?_,red ?_,?_⟩
  · change ((1:ℤ):ZMod p)*(vec p l 0).b=(vec p l 0).a*((0:ℤ):ZMod p)
    rw [h.1,Int.cast_zero,mul_zero,mul_zero]
  · change ((11904:ℚ).num:ZMod p)*(vec p l 1).b=(vec p l 1).a*(((11904:ℚ).den:ℤ):ZMod p)
    rw [Int.cast_natCast];exact h.2.1
  · change ((13668768/8281:ℚ).num:ZMod p)*(vec p l t).b=
      (vec p l t).a*(((13668768/8281:ℚ).den:ℤ):ZMod p)
    rw [Int.cast_natCast];exact h.2.2.1
  rw [Seed.sum]
  apply red
  change ((356902928677/294946276:ℚ).num:ZMod p)*(vec p l (1+t)).b=
      (vec p l (1+t)).a*(((356902928677/294946276:ℚ).den:ℤ):ZMod p)
  rw [Int.cast_natCast];exact h.2.2.2.1

theorem all_words (h : Ready p l t) (i j : ℤ) :
    Red (word i j) (vec p l (i+t*j)) := by
  obtain ⟨a,b,c,d⟩ := starts h
  have e : Red (j • B) (vec p l (j*t)) := by
    simpa only [zero_add] using walk 0 B 0 h.2.2.2.2.2 c a
      (by simpa only [zero_add] using c) j
  have f : Red (j • B+A) (vec p l (j*t+1)) := by
    rw [add_comm,add_comm (j*t)]
    exact walk A B 1 h.2.2.2.2.2 c b d j
  rw [word,add_comm,add_comm i,mul_comm t j]
  simpa only [mul_one] using walk (j • B) A (j*t) h.2.2.2.2.1 b e f i

end A366724.Bay.Orbit
#print axioms A366724.Bay.Orbit.all_words
