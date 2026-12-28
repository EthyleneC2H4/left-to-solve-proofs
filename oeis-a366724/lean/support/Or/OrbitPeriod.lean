import OrbitLock

namespace A366724.Bay.Orbit
open WeierstrassCurve WeierstrassCurve.Affine MW

abbrev Table := List (ℕ × ℕ)

def idx (n : ℕ) (i : ℤ) := (i%n).toNat
def vec (p : ℕ) (l : Table) (j : ℤ) : Pair (ZMod p) :=
  let coord := l.getD (idx l.length j) (0,0)
  ⟨coord.1,coord.2⟩

def Pulse (p : ℕ) [Fact p.Prime] (l : Table) (t : ℤ) :=
  0 < l.length ∧ ∀ i : Fin l.length,
    Lock (vec p l i.val) (vec p l t) (vec p l (i.val+t)) (vec p l (i.val-t)) ∧
    Lock (vec p l i.val) (vec p l t) (vec p l (i.val-t)) (vec p l (i.val+t))

instance (p : ℕ) [Fact p.Prime] (l : Table) (t : ℤ) : Decidable (Pulse p l t) := by
  unfold Pulse Lock force
  infer_instance

variable {p : ℕ} [Fact p.Prime] {l : Table} {t : ℤ}

theorem periodic (i : ℤ) (s : Pulse p l t) :
    Lock (vec p l i) (vec p l t) (vec p l (i+t)) (vec p l (i-t)) ∧
    Lock (vec p l i) (vec p l t) (vec p l (i-t)) (vec p l (i+t)) := by
  have h : 0 < (l.length:ℤ) := by exact_mod_cast s.1
  have e : idx l.length i < l.length := by
    have r := Int.emod_lt_of_pos i h
    unfold idx;omega
  have q := s.2 ⟨_,e⟩
  simp only [vec,idx,Int.toNat_of_nonneg (Int.emod_nonneg i h.ne'),Int.emod_emod,
    Int.emod_add_emod,Int.emod_sub_emod] at q
  exact q

theorem raw_neg (P : W.Point) : raw (-P)=raw P := by
  cases P with
  | zero => rfl
  | some x y h => rw [Point.neg_some];rfl

theorem walk (P Q : W.Point) (z : ℤ) (s : Pulse p l t)
    (q : Red Q (vec p l t)) (a : Red P (vec p l z))
    (b : Red (P+Q) (vec p l (z+t))) (i : ℤ) :
    Red (P+i • Q) (vec p l (z+i*t)) := by
  let atIndex (i : ℤ) := Red (P+i • Q) (vec p l (z+i*t))
  have h : ∀ i : ℤ, atIndex i ∧ atIndex (i+1) := by
    intro j
    induction j using Int.induction_on with
    | zero => simpa [atIndex,zero_zsmul,one_zsmul] using And.intro a b
    | succ i ih =>
      refine ⟨ih.2,?_⟩
      have k := (periodic (z+((i:ℤ)+1)*t) s).1
      have d : Red (P+((i:ℤ)+1) • Q-Q) (vec p l (z+((i:ℤ)+1)*t-t)) := by
        rw [add_zsmul,one_zsmul,← add_assoc,add_sub_cancel_right,
          show z+((i:ℤ)+1)*t-t=z+i*t by ring]
        exact ih.1
      unfold atIndex
      rw [add_zsmul,one_zsmul,← add_assoc,show z+((i:ℤ)+1+1)*t=z+((i:ℤ)+1)*t+t by ring]
      exact advance k ih.2 q d
    | pred i ih =>
      rw [sub_add_cancel]
      refine ⟨?_,ih.1⟩
      have k := (periodic (z+ (-(i:ℤ))*t) s).2
      have d : Red (P+ (-(i:ℤ)) • Q- -Q) (vec p l (z+ (-(i:ℤ))*t+t)) := by
        rw [sub_neg_eq_add,add_assoc]
        simpa only [one_zsmul,add_zsmul,add_mul,one_mul,add_assoc,atIndex] using ih.2
      have w : Red (-Q) (vec p l t) := by unfold Red residue;rw [raw_neg];exact q
      unfold atIndex
      rw [sub_zsmul,one_zsmul,← add_assoc,show z+ (-(i:ℤ)-1)*t=z+ (-(i:ℤ))*t-t by ring]
      exact advance k ih.1 w d
  exact (h i).1

end A366724.Bay.Orbit
#print axioms A366724.Bay.Orbit.walk
