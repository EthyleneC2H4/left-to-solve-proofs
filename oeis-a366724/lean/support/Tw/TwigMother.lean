import DahliaMother
import TwigApplied
import TwigFactors
import FiberFactors
import FiberRoot

namespace A366724.Twig
open OMA.R_oeis_a366724_R2
variable {b c w : ℕ}

theorem initial (l : Mirror.window b c) (f : Jade.hit b c w) :
    Fiber.Candidate b c := by
  have q := Mirror.window_iff.mp l
  have e : 24+Fiber.poly c=2*Fiber.poly b := by
    have i := f.2.2.1
    have j := f.2.2.2
    unfold Ample.R at i j
    unfold Fiber.poly
    linear_combination j-2*i
  have y := Mirror.forced_root q e
  have p : 10≤b := (show 10≤10^40 by decide).trans l.1
  have r : Fiber.Y b/2=c := by omega
  have a := Fiber.candidate (b:=b) p (by omega) (by rwa [r])
  rwa [r] at a

def extra (b c : ℕ) :=
  (∀ j : ℤ, Fjord.arc b c=3*j^2 → Both b c 1 8 j ∧ FourDivisors b) ∧
  (∀ j : ℤ, Fjord.arc b c=2*j^2 → Both b c 6 4 j ∧ FourDivisors b)

theorem obtained (l : Mirror.window b c) (f : Jade.hit b c w) : extra b c := by
  have t := initial l f
  have h := Fiber.factorization t
  have k : 1 < b := (by decide : (1:ℕ)<10^40).trans_le l.1
  have c₀ := f.2.1.le
  have e : Curve b c := t.zero
  have c₁ : c≤2*b := by exact_mod_cast t.cone.limits.2.2
  have fg : (b.gcd (c+1)).gcd (b.gcd (c+6)) ≤ 82 :=
    (Nat.le_of_dvd (by decide) h.fg).trans (by decide)
  have ft : (b.gcd (c+1)).gcd (b.gcd (Fiber.quad c)) ≤ 82 :=
    (Nat.le_of_dvd (by decide) h.ft).trans (by decide)
  have gt : (b.gcd (c+6)).gcd (b.gcd (Fiber.quad c)) ≤ 82 :=
    Nat.le_of_dvd (by decide) h.gt
  constructor
  · intro j y
    have a := triple (j:=j) t.large c₀ c₁ e y h.bf.1
    exact ⟨a,collect k a (by decide) (by decide) h.gb h.tb h.bg.1 (h.heavy k) fg ft gt⟩
  intro j y
  have a := twice (j:=j) t.large c₀ c₁ e y h.bg.1
  rw [Nat.gcd_comm (b.gcd (c+1)) (b.gcd (c+6))] at fg
  exact ⟨a,collect k a (by decide) (by decide) h.fb h.tb h.bf.1 (h.heavy k) fg gt ft⟩

theorem cofactor (l : Mirror.window b c) (f : Jade.hit b c w) {j : ℤ}
    (q : Fjord.arc b c=2*j^2 ∨ Fjord.arc b c=3*j^2)
    {p r s i k n m : ℕ} (hp : p.Prime) (hr : r.Prime) (hs : s.Prime) (u : 0 < m)
    (v : b ∣ p^i*r^k*s^n*m) : b < m^16 := by
  obtain ⟨a,d⟩ := obtained l f
  have y : FourDivisors b := q.elim (fun h ↦ (d j h).2) (fun h ↦ (a j h).2)
  exact y.strength (initial l f).large hp hr hs u v

def remains := ∀ b c w z n : ℕ, Mirror.window b c → Jade.tests b c w →
    w=z^2*n → Squarefree n → 15419 < n → Haven.branches b c n →
    (∀ i : ℕ, Fjord.arc b c ≠ (i:ℤ)^2) → Opal.condition b c →
    (∀ k d : ℕ, k ∈ Cairn.units → Odd d → d%3≠0 → n=k*d → Lilac.rules b c d k) →
    extra b c → ¬Jade.hit b c w

theorem refine_iff : Dahlia.remains ↔ remains := by
  constructor
  · intro s b c w z n l t e u h i j v a _
    exact s b c w z n l t e u h i j v a
  intro s b c w z n l t e u h i j v a f
  exact s b c w z n l t e u h i j v a (obtained l f) f

theorem h1 : H1 ↔ remains := Dahlia.h1.trans refine_iff

theorem mother :
    (type_of% @OMA.S_oeis_a366724.main) ↔
      remains ∧ (Thyme.short ∧ Thyme.long) ∧ Brace.late :=
  Dahlia.mother.trans (and_congr refine_iff Iff.rfl)

end A366724.Twig
#check @A366724.Twig.mother
#print axioms A366724.Twig.initial
#print axioms A366724.Twig.obtained
#print axioms A366724.Twig.cofactor
#print axioms A366724.Twig.h1
#print axioms A366724.Twig.mother
