import ChordStrip

namespace A366724.Chord

def tighten (q : Sector) (i s : ℤ) (r : Range) : Cells → Range
  | [] => r
  | (j,v)::xs =>
    let z := if i < j then bump q r i s j v else if j < i then bump q r j v i s else r
    tighten q i s z xs

def retain (r : Range) := decide (r.l ≤ r.h)

variable {k d A B i s t : ℤ} {q : Sector} {r : Range} {l : Cells}

theorem tight (p : Within q k d) (h : allows r (theta B d))
    (a : evaluate k d A B i s t) (z : ∀ y ∈ l, ∃ t, evaluate k d A B y.1 y.2 t) :
    allows (tighten q i s r l) (theta B d) := by
  induction l generalizing r with
  | nil => exact h
  | cons b l ih =>
    obtain ⟨j,v⟩ := b
    obtain ⟨u,e⟩ := z (j,v) (by simp)
    change evaluate k d A B j v u at e
    have pr : ∀ y ∈ l, ∃ t, evaluate k d A B y.1 y.2 t :=
      fun y w ↦ z _ (List.mem_cons_of_mem _ w)
    rw [tighten]
    split
    · exact ih (bump_ok p h a e (by omega)) pr
    split
    · exact ih (bump_ok p h e a (by omega)) pr
    exact ih h pr

def broad : Sector := ⟨68,80⟩
def one (i s : ℤ) := tighten broad i s (initialRange broad) [(0,0)]

set_option maxHeartbeats 10000000 in
set_option maxRecDepth 8000 in
theorem sparse : ∀ i : Fin 7, ∀ s : Fin 181,
    let a := (i.val:ℤ)-3
    let b := (s.val:ℤ)-90
    a ≠ 0 → retain (one a b) → -2 ≤ b ∧ b ≤ 23 := by decide +kernel

theorem short (p : Within q k d) (lo : -12*d^2 ≤ B) (hi : 10*B ≤ 121*k^2-120*d^2)
    (orig : ∃ r, evaluate k d A B 0 0 r)
    (a : evaluate k d A B i s t) (nz : i ≠ 0) (ip : |i| ≤ 3) (sp : |s| ≤ 90) :
    -2 ≤ s ∧ s ≤ 23 := by
  have kp := p.large
  have dom : Within broad k d := by
    have x := (mul_le_mul_of_nonneg_right p.l0 (by omega : 0 ≤ k)).trans p.low
    have y := p.high.trans (mul_le_mul_of_nonneg_right p.h0 (by omega : 0 ≤ k))
    exact ⟨by decide,by decide,by decide,kp,x,y⟩
  have f : allows (one i s) (theta B d) :=
    tight dom (start_range dom lo hi) a (by simp [orig])
  have ix := abs_le.mp ip
  have sx := abs_le.mp sp
  have z := sparse ⟨(i+3).toNat,by omega⟩ ⟨(s+90).toNat,by omega⟩
  dsimp only at z
  rw [show ((i+3).toNat:ℤ)-3=i by omega,show ((s+90).toNat:ℤ)-90=s by omega] at z
  exact z nz (decide_eq_true (f.1.trans f.2))

end A366724.Chord
#print axioms A366724.Chord.short
