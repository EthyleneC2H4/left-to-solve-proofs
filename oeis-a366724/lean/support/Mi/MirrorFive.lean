import MirrorPrimes
namespace A366724.Mirror
open A366724.Fiber
variable {m t b a r : ℕ}

def five (m t : ℕ) : Fin 5 → ℕ :=
  ![m,overlap1 m t,piece1 m t,overlap6 m t,piece6 m t]

theorem fragments (m t : ℕ) :
    overlap1 m t ∣ t ∧ piece1 m t ∣ t ∧
    overlap6 m t ∣ t+5 ∧ piece6 m t ∣ t+5 := by
  have u : overlap1 m t ∣ t := Nat.gcd_dvd_right _ _
  have v : overlap6 m t ∣ t+5 := Nat.gcd_dvd_right _ _
  exact ⟨u,⟨_,(Nat.mul_div_cancel' u).symm.trans (Nat.mul_comm _ _)⟩,
    v,⟨_,(Nat.mul_div_cancel' v).symm.trans (Nat.mul_comm _ _)⟩⟩

theorem all_div (m t : ℕ) (i : Fin 5) : five m t i ∣ m*t*(t+5) := by
  obtain ⟨u,v,w,y⟩ := fragments m t
  have j (a : ℕ) (d : a ∣ t) : a ∣ m*t*(t+5) :=
    dvd_mul_of_dvd_left (dvd_mul_of_dvd_right d _) _
  fin_cases i
  · exact dvd_mul_of_dvd_left (dvd_mul_right _ _) _
  · exact j _ u
  · exact j _ v
  · exact dvd_mul_of_dvd_right w _
  exact dvd_mul_of_dvd_right y _

theorem apart (h : Candidate b (b+m)) (e : t=m+2*b+1) (k : cross m t) :
    ∀ i j, i≠j → (five m t i).gcd (five m t j) ≤ 6912 := by
  obtain ⟨u,v,w,y⟩ := fragments m t
  obtain ⟨p,q⟩ := line_overlap k
  obtain ⟨s,l⟩ := pair_overlap h e k
  have z : t.gcd (t+5) ∣ 5 :=
    (Nat.dvd_add_iff_right (Nat.gcd_dvd_left _ _)).mpr (Nat.gcd_dvd_right _ _)
  have r1 (a : ℕ) (d : a ∣ t) : m.gcd a ≤ 6912 :=
    (Nat.le_of_dvd (by decide) ((gc_mono (dvd_refl _) d).trans p)).trans (by decide)
  have r2 (a : ℕ) (d : a ∣ t+5) : m.gcd a ≤ 6912 :=
    Nat.le_of_dvd (by decide) ((gc_mono (dvd_refl _) d).trans q)
  have r3 (a f : ℕ) (d : a ∣ t) (g : f ∣ t+5) : a.gcd f ≤ 6912 :=
    (Nat.le_of_dvd (by decide) ((gc_mono d g).trans z)).trans (by decide)
  have sorted : ∀ i j, i<j → (five m t i).gcd (five m t j) ≤ 6912 := by
    intro i j
    fin_cases i <;> fin_cases j <;> intro ij <;> try exact absurd ij (by decide)
    · exact r1 _ u
    · exact r1 _ v
    · exact r2 _ w
    · exact r2 _ y
    · exact (Nat.le_of_dvd (by decide) s).trans (by decide)
    · exact r3 _ _ u w
    · exact r3 _ _ u y
    · exact r3 _ _ v w
    · exact r3 _ _ v y
    exact (Nat.le_of_dvd (by decide) l).trans (by decide)
  intro i j ne
  rcases ne.lt_or_gt with f|f
  · exact sorted i j f
  rw [Nat.gcd_comm]
  exact sorted j i f

end A366724.Mirror
#print axioms A366724.Mirror.apart
