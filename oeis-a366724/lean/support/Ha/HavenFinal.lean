import HavenCase
import HavenLedger
namespace A366724.Haven
open Fjord Cairn
variable {b c w z n i j : ℕ}

theorem excludes (l : 10 ≤ b) (f : Jade.hit b c w) (i : ℕ) :
    arc b c ≠ (i:ℤ)^2 := arc_not_sq complete l f i

theorem two_roots (l : 10 ≤ b) (f : Jade.hit b c w)
    (e : w=z^2*n) (u : Squarefree n) (y : n%4≠3 ∨ w=i^2+j^2) : splits b c n :=
  y.elim (split_forced complete l f e u) (sum_two complete l f e u)

def branches (b c n : ℕ) : Prop :=
  splits b c n ∨ (n%4=3 ∧ ∃ h j a d i : ℕ, h ∈ units ∧ h≠1 ∧
     arc b c=(↑(h*j^2:ℕ):ℤ) ∧ c-b=a*d*i^2 ∧
     n=scale h a*d ∧ profile (d%24) (scale h a) h a)

theorem alternative (l : 10 ≤ b) (f : Jade.hit b c w)
    (e : w=z^2*n) (u : Squarefree n) : branches b c n :=
  branch complete l f e u
end A366724.Haven
#print axioms A366724.Haven.excludes
#print axioms A366724.Haven.two_roots
#print axioms A366724.Haven.alternative
