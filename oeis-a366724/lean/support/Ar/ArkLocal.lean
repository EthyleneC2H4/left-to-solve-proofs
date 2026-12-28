import ArkTwo
import ArkSpecial
import ArkPrimes
import ArkGrid

/-! Combining the local exclusions on small integral representatives. -/
namespace A366724.Ark

def denied (g : ℕ) (t : Record) :=
  let a : Elm ℤ := ⟨t.1,t.2.1,t.2.2⟩
  !(Binary.ok g a && smallOk g a && primes.all (passes g a))

theorem permitted {P : Base} {a : Elm ℤ} (h : Linked P a) (s : (P.g:ℤ) ∣ a.x-54*a.y)
    (t : (P.g:ℤ) ∣ a.z) : denied P.g (a.x,a.y,a.z)=false := by
  unfold denied
  dsimp only
  rw [Binary.follows h s t,small_ok h,goodAt h]
  rfl

theorem local_exclusion {g n : ℕ} {w : Hits} {P : Base} {a : Elm ℤ}
    (q : Covered g n w) (v : w.all (denied g)=true) (eq : P.g=g)
    (i : Inside g n a.x a.y a.z) (u : Linked P a) : False := by
  subst g
  have e := List.all_eq_true.mp v _ (q _ _ _ i)
  rw [permitted u i.da i.dc] at e
  contradiction

end A366724.Ark
#print axioms A366724.Ark.local_exclusion

