import MeasureParity

namespace A366724.Bay.MW
open WeierstrassCurve WeierstrassCurve.Affine
noncomputable section

def word (i j : ℤ) : W.Point := i • A+j • B

theorem part (i : ℤ) : ∃ u v : ℤ, i=u+u+v ∧ (v=0 ∨ v=1) :=
  ⟨i/2,i%2,by omega,by omega⟩

theorem split (i j : ℤ) (h : word i j=0) :
    ∃ a b, i=a+a ∧ j=b+b ∧ word a b=0 := by
  obtain ⟨u,v,g,s⟩ := part i
  obtain ⟨r,t,k,d⟩ := part (-j)
  have m : j= -r+ -r+ -t := by omega
  have p : -word u (-r) + -word u (-r)=word v (-t) := by
    rw [g,m,word,add_zsmul,add_zsmul,add_zsmul,add_zsmul] at h
    calc
      _ = word v (-t)-((u • A+u • A+v • A)+(-r • B+ -r • B+ -t • B)) := by
        unfold word
        abel
      _ = word v (-t) := by rw [h,sub_zero]
  rcases s with rfl|rfl <;> rcases d with rfl|rfl
  · refine ⟨u,-r,by omega,by omega,?_⟩
    apply neg_eq_zero.mp
    apply no_two
    rw [p]
    simp [word]
  · exact (oddB (word u (-r)) (by simpa [word] using congrArg Neg.neg p)).elim
  · exact (oddA _ (by simpa [word] using p)).elim
  exact (oddC _ (by simpa [word,← subtract,sub_eq_add_neg] using p)).elim

theorem kernel (i j : ℤ) (h : word i j=0) : i=0 ∧ j=0 := by
  by_cases s : i=0 ∧ j=0
  · exact s
  obtain ⟨a,b,rfl,rfl,y⟩ := split i j h
  obtain ⟨u,v⟩ := kernel a b y
  omega
termination_by i.natAbs+j.natAbs
decreasing_by omega

theorem independent {i j u v : ℤ} (h : i • A+j • B=u • A+v • B) : i=u ∧ j=v := by
  have c : word (i-u) (j-v)=0 := by
    rw [word,sub_zsmul,sub_zsmul]
    calc
      _ = (i • A+j • B)-(u • A+v • B) := by abel
      _ = 0 := by rw [h,sub_self]
  obtain ⟨r,s⟩ := kernel _ _ c
  exact ⟨sub_eq_zero.mp r,sub_eq_zero.mp s⟩

theorem unique (h : Reviewed) (R : W.Point) :
    ∃! k : ℤ × ℤ, R=k.1 • A+k.2 • B := by
  obtain ⟨i,j,e⟩ := generates h R
  refine ⟨(i,j),e,?_⟩
  rintro ⟨u,v⟩ a
  exact Prod.ext (independent (a.symm.trans e)).1 (independent (a.symm.trans e)).2

end
end A366724.Bay.MW
#print axioms A366724.Bay.MW.independent
#print axioms A366724.Bay.MW.unique
