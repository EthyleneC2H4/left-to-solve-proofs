import DeepDefs
import SieveCert

namespace A366724.Deep
open Moving Filters

variable {h m a l n j p cap : ℕ} {L : Exceptions}

theorem pick {f : ℕ → Bool} (q : each f l n=true) (s : l ≤ j) (u : j < l+n) :
    f j=true := by
  induction n with
  | zero => omega
  | succ n ih =>
    rw [each,Bool.and_eq_true] at q
    by_cases v : j=l+n
    · rw [v];exact q.1
    exact ih q.2 (by omega)

theorem invalid (q : fail h m p=true) (e : Actual a h m) : False := by
  rw [fail,Bool.and_eq_true,decide_eq_true_eq] at q
  have f := pick q.2 (Nat.zero_le (a%p)) (by have := Nat.mod_lt a q.1;omega)
  have y := of_decide_eq_true f
  rw [Nat.mod_add_mod,Nat.add_assoc,Nat.mod_add_mod,← Nat.add_assoc a h m] at y
  exact y (lookup q.1 e)

theorem within (e : Actual a h m) (s : lo h ≤ m) (u : m < hi h)
    (b : hi h ≤ cap+1) : (clip h cap).testBit (m-lo h)=true := by
  rw [clip,Nat.testBit_shiftRight,Nat.add_sub_cancel' s,Nat.testBit_and,Bool.and_eq_true]
  constructor
  · have v := u
    unfold hi at v
    exact Filters.pass live e (by omega) (by omega)
  rw [box,Nat.shiftLeft_eq,one_mul,Nat.testBit_two_pow_sub_one,decide_eq_true_eq]
  exact u

theorem rejects (v : valid L=true) (u : certified L h (clip h cap)=true)
    (k : (clip h cap).testBit (m-lo h)=true) (s : lo h ≤ m) (e : Actual a h m) : False := by
  obtain ⟨⟨g,t,p⟩,mem,eq⟩ := List.any_eq_true.mp u
  have f := List.all_eq_true.mp v _ mem
  simp only [Bool.and_eq_true,decide_eq_true_eq] at eq
  obtain ⟨⟨rfl,w⟩,y⟩ := eq
  rw [y,Nat.shiftLeft_eq,one_mul,Nat.testBit_two_pow] at k
  have z : t=m := by
    simp at k
    omega
  subst t
  exact invalid f e

def Safe (l n : ℕ) :=
  ∀ a h m : ℕ, l ≤ h → h < l+n → lo h ≤ m → m < hi h → ¬Actual a h m

theorem window (v : valid L=true) (q : cover L cap l n=true) : Safe l n := by
  intro a h m d r s t e
  have k := pick q d r
  simp only [fast,Bool.and_eq_true,Bool.or_eq_true,decide_eq_true_eq] at k
  have w := within e s t k.1
  rcases k.2 with z|z
  · simp [z] at w
  exact rejects v z w s e

theorem union {t : ℕ} (a : Safe l n) (b : Safe j t) (e : j=l+n) : Safe l (n+t) := by
  intro u h m x y w z
  rcases lt_or_ge h j with k|k
  · exact a _ _ _ x (by omega) w z
  exact b _ _ _ k (by omega) w z

end A366724.Deep
#print axioms A366724.Deep.window
