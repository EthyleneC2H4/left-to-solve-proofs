import HorizCheck
namespace A366724.Horizontal

def Admit (q : Sector) : Prop :=
  640 ≤ q.l ∧ q.l < q.h ∧ q.h ≤ 805 ∧
    100*(q.hi:ℤ) ≤ ((q.h-q.l)*599/1000)*q.h*(1000-q.h)

def Cover (a b : ℕ) : Prop :=
  ∀ (k m : ℕ), a*k^2 ≤ 10000*m → 10000*m ≤ b*k^2 →
    ∃ (q : Sector) (n : ℕ), Admit q ∧ checked q n ∧
      q.lo*k^2 ≤ 10000*m ∧ 10000*m ≤ q.hi*k^2

theorem tile {a b n : ℕ} {l h : ℤ} (ok : Admit ⟨l,h,a,b⟩) (cert : checked ⟨l,h,a,b⟩ n) :
    Cover a b :=
  fun _ _ x y ↦ ⟨_,_,ok,cert,x,y⟩

theorem join {a b c : ℕ} (l : Cover a b) (r : Cover b c) : Cover a c := by
  intro k m lo hi
  rcases le_total (10000*m) (b*k^2) with x|x
  · exact l k m lo x
  exact r k m x hi

end A366724.Horizontal
#print axioms A366724.Horizontal.join
