import TwigMother
import BrookCore

namespace A366724.Brook
open OMA.R_oeis_a366724_R2

def gate (b c n : ℕ) :=
  branches b c n ∧ (∀ j : ℕ, Fjord.arc b c=↑(6*j^2:ℕ) → Filter b c n)

theorem obtain_gate {b c w z n : ℕ} (l : Mirror.window b c) (f : Jade.hit b c w)
    (e : w=z^2*n) (s : Squarefree n) : gate b c n := by
  have p : 100 ≤ b := (show 100≤10^40 by decide).trans l.1
  obtain ⟨a,d⟩ := Twig.obtained l f
  exact ⟨alternatives p f e s (fun _ h ↦ (a _ h).2) (fun _ h ↦ (d _ h).2),
    fun _ h ↦ six p f h e s⟩

theorem off_diagonal {b c w z n i j k p q r m : ℕ}
    (l : Mirror.window b c) (f : Jade.hit b c w) (e : w=z^2*n) (s : Squarefree n)
    (hp : p.Prime) (hq : q.Prime) (hr : r.Prime) (m₀ : 0 < m)
    (v : b∣p^i*q^j*r^k*m) (u : m^16≤b)
    (h : b%32≠17 ∨ c%32≠23 ∨ n%8≠3 ∨ ∃ t, Nat.Prime t ∧ t∣b ∧ t%312∈barred) :
    Haven.splits b c n :=
  forced (Twig.initial l f).large (obtain_gate l f e s).1 hp hq hr m₀ v u h

def remains := ∀ b c w z n : ℕ, Mirror.window b c → Jade.tests b c w →
    w=z^2*n → Squarefree n → 15419 < n → Haven.branches b c n →
    (∀ i : ℕ, Fjord.arc b c ≠ (i:ℤ)^2) → Opal.condition b c →
    (∀ k d : ℕ, k ∈ Cairn.units → Odd d → d%3≠0 → n=k*d → Lilac.rules b c d k) →
    Twig.extra b c → gate b c n → ¬Jade.hit b c w

theorem update : Twig.remains ↔ remains := by
  constructor
  · intro s b c w z n l t e u h i j v a q _
    exact s b c w z n l t e u h i j v a q
  intro s b c w z n l t e u h i j v a q f
  exact s b c w z n l t e u h i j v a q (obtain_gate l f e u) f

theorem h1 : H1 ↔ remains := Twig.h1.trans update

theorem mother :
    (type_of% @OMA.S_oeis_a366724.main) ↔
      remains ∧ (Thyme.short ∧ Thyme.long) ∧ Brace.late :=
  Twig.mother.trans (and_congr update Iff.rfl)

end A366724.Brook
#check @A366724.Brook.mother
#print axioms A366724.Brook.obtain_gate
#print axioms A366724.Brook.off_diagonal
#print axioms A366724.Brook.h1
#print axioms A366724.Brook.mother
