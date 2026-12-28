import ArkDescent
import ArkCover1
import ArkLocal1
import ArkCover3
import ArkLocal3
import ArkCover5
import ArkLocal5
import ArkCover8
import ArkLocal8
import ArkCover15
import ArkLocal15
import ArkCover24
import ArkLocal24
import ArkCover40
import ArkLocal40
import ArkCover120
import ArkLocal120

/-! All residue boxes discharged by kernel reduction. -/
namespace A366724.Ark

theorem check_all : Exhausted := by
  intro P a z u
  rcases P.choices with h|h|h|h|h|h|h|h
  · rw [h] at z
    exact local_exclusion cover1 ruled1 h z u
  · rw [h] at z
    exact local_exclusion cover3 ruled3 h z u
  · rw [h] at z
    exact local_exclusion cover5 ruled5 h z u
  · rw [h] at z
    exact local_exclusion cover8 ruled8 h z u
  · rw [h] at z
    exact local_exclusion cover15 ruled15 h z u
  · rw [h] at z
    exact local_exclusion cover24 ruled24 h z u
  · rw [h] at z
    exact local_exclusion cover40 ruled40 h z u
  · rw [h] at z
    exact local_exclusion cover120 ruled120 h z u

theorem rank_zero (x y : ℚ) :
    y^2 ≠ x^3+5*x^2-148288*x-737216192 := empty check_all x y

end A366724.Ark
#check @A366724.Ark.rank_zero
#print axioms A366724.Ark.check_all
#print axioms A366724.Ark.rank_zero
