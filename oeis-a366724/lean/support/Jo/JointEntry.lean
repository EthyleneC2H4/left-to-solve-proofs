import JointResult
import More1000001
namespace A366724.Joint
open Dec26

def restrict (b m : ℕ) : Prop :=
  Int.gcd m (chord (↑(m+2*b+1):ℤ) m) ∣ 4 ∧
  ∀ n w : ℕ, banned n → Fiber.poly b ≠ 24*((w:ℤ)^n+1)

theorem isolate {b m : ℕ} (pos : 0 < m)
    (e : 24+Fiber.poly (b+m)=2*Fiber.poly b) : restrict b m := by
  let t := m+2*b+1
  have h : pair t m := by
    unfold pair quartic t
    unfold Fiber.poly at e
    push_cast at e ⊢
    linear_combination 16*e
  refine ⟨joint h,?_⟩
  intro n w h₁ v
  apply no_power (w:=w) h pos (by unfold t;omega) h₁
  unfold quartic t
  unfold Fiber.poly at v
  push_cast
  linear_combination 16*v

theorem exceptional {b c w n : ℕ} (bc : b < c) (e : 24+Fiber.poly c=2*Fiber.poly b)
    (s : banned n) : Fiber.poly b ≠ 24*((w:ℤ)^n+1) :=
  (isolate (Nat.sub_pos_of_lt bc) (by rwa [Nat.add_sub_of_le bc.le])).2 n w s

theorem necessary {m : ℕ} (l : 10^9989 < m) (z : Mirror.fast m=false) :
    restrict (Mirror.start m) m := by
  have e := (Mirror.unpack l z).1.zero
  unfold Fiber.Equation Fiber.rhs at e
  apply isolate (lt_trans (by positivity) l)
  unfold Fiber.poly
  linear_combination e

def Beyond : Prop := ∀ m, Mirror.Survives m → restrict (Mirror.start m) m → Mirror.fast m=true

theorem keep : Mirror.Left ↔ Beyond := by
  constructor
  · exact fun v m a _ ↦ v m a
  intro v m a
  by_contra! w
  have z : Mirror.fast m=false := by simpa using w
  exact Bool.false_ne_true (z.symm.trans (v m a (necessary a.large z)))

theorem mother :
    ∃ C : ℕ → ℕ, (∀ n, 0 < C n) ∧
    ((type_of% @OMA.S_oeis_a366724.main) ↔ Beyond ∧ FarOrdinary 1000000 C ∧ FarPath 1000000) := by
  obtain ⟨C,p,e⟩ := Through1000001.beyond
  exact ⟨C,p,e.trans (and_congr keep Iff.rfl)⟩

end A366724.Joint
#check @A366724.Joint.mother
#print axioms A366724.Joint.isolate
#print axioms A366724.Joint.exceptional
#print axioms A366724.Joint.necessary
#print axioms A366724.Joint.keep
#print axioms A366724.Joint.mother
