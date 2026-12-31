import TwigKernel
import TwigWide1
import TwigWide6

namespace A366724.Twig

set_option maxHeartbeats 1400000 in
theorem first_small : wide1.small := by decide +kernel
set_option maxHeartbeats 1400000 in
theorem second_small : wide6.small := by decide +kernel

variable {b c : ℕ} {j : ℤ}

theorem triple (p : 10^9990 < b) (bc : b ≤ c) (cb : c ≤ 2*b)
    (e : Curve b c) (g : G b c=3*j^2) (w : b^5<(b.gcd (c+1))^22) :
    Both b c 1 8 j :=
  both (h:=3) p bc cb (by unfold Meets;decide +kernel) first_small full1 e g (by decide +kernel) w

theorem twice (p : 10^9990 < b) (bc : b ≤ c) (cb : c ≤ 2*b)
    (e : Curve b c) (g : G b c=2*j^2) (w : b^5<(b.gcd (c+6))^22) :
    Both b c 6 4 j :=
  both (h:=2) p bc cb (by unfold Meets;decide +kernel) second_small full6 e g (by decide +kernel) w

end A366724.Twig
#print axioms A366724.Twig.first_small
#print axioms A366724.Twig.second_small
#print axioms A366724.Twig.triple
#print axioms A366724.Twig.twice
