import QuadRaise
import Mathlib.Tactic.Choose
namespace A366724.Planes
variable {D a b c : ℤ} {n : ℕ}

theorem linearFamily {l : ℤ → ℤ} {p q : Quad}
    (h : ∀ t : ℤ, (p.cut 1 t 0 t).b * (q.cut 1 t 0 t).a=l t) : DegreeTwo l := by
  refine ⟨0,(2*p.h+p.i)*q.h,p.l*q.h,fun t ↦ ?_⟩
  rw [← h]
  simp only [Quad.cut]
  ring

theorem quadraticFamily {m : ℤ → ℤ} {p q : Quad}
    (h : ∀ t : ℤ, (p.cut 1 t 0 t).c * (q.cut 1 t 0 t).a=m t) : DegreeTwo m := by
  refine ⟨(p.h+p.i+p.j)*q.h,(p.l+p.m)*q.h,p.n*q.h,fun t ↦ ?_⟩
  rw [← h]
  simp only [Quad.cut,Quad.eval]
  ring

theorem Splits.evaluate (p : Splits 1 D a b c) (dp : (D:F)≠0)
    (hn : 1 ≤ n) (w : Near n D a b c) (t : ℤ) (f : (factor t:F)=0) :
    P (n+1) ∣ (line D a b c t).d ∧ P (n+1) ∣ (line D a b c t).e := by
  obtain ⟨s,q,e⟩ := p
  choose l r u v el er eu ev h using
    fun t : ℤ ↦ (restriction e 1 t 0 t).components
  have test (i : Fin 5) :=
    divisors hn (h (support i)) (w.standard_at hn dp (support i))
  have pl := linearFamily el
  have pr := linearFamily er
  have du := quadraticFamily eu
  have dv := quadraticFamily ev
  have a1 := pl.extend (i:=0) (j:=1) (k:=2) (by decide) (by decide)
    (test 0).1 (test 1).1 (test 2).1 t
  have a2 := pr.extend (i:=0) (j:=1) (k:=2) (by decide) (by decide)
    (test 0).2.1 (test 1).2.1 (test 2).2.1 t
  have m := distribute du dv (fun i ↦ (test i).2.2)
  exact improve hn (h t) (w.standard_at hn dp t) f a1 a2
    (m.imp (fun y ↦ y t) (fun y ↦ y t))

end A366724.Planes
#print axioms A366724.Planes.Splits.evaluate
