import QuadDiv

namespace A366724.Planes
variable {f g : ℤ → ℤ} {n : ℕ}

def DegreeTwo (f : ℤ → ℤ) : Prop :=
  ∃ a b c : ℚ, ∀ t : ℤ, (f t:ℚ)=a*t^2+b*t+c

theorem DegreeTwo.lagrange (p : DegreeTwo f) (x y z t : ℤ) :
    (x-y)*(x-z)*(y-z)*f t =
      (y-z)*(t-y)*(t-z)*f x+(z-x)*(t-x)*(t-z)*f y+(x-y)*(t-x)*(t-y)*f z := by
  obtain ⟨a,b,c,h⟩ := p
  apply Int.cast_injective (α:=ℚ)
  push_cast
  simp only [h]
  ring

theorem distinct :
    ∀ i j k : Fin 5, i < j → j < k →
      (((support i-support j)*(support i-support k)*(support j-support k):ℤ):F) ≠ 0 :=
  by decide +kernel

theorem DegreeTwo.extend {i j k : Fin 5} (p : DegreeTwo f) (u : i < j) (v : j < k)
    (hi : P n ∣ f (support i)) (hj : P n ∣ f (support j)) (hk : P n ∣ f (support k)) :
    ∀ t, P n ∣ f t := by
  intro t
  apply cancel (distinct i j k u v)
  rw [p.lagrange]
  exact dvd_add (dvd_add (dvd_mul_of_dvd_right hi _) (dvd_mul_of_dvd_right hj _))
    (dvd_mul_of_dvd_right hk _)

def flag (a b c d e : Bool) (i : Fin 5) :=
  match i.val with
  | 0 => a
  | 1 => b
  | 2 => c
  | 3 => d
  | _ => e

theorem triple_color (w : Fin 5 → Bool) :
    ∃ i j k : Fin 5, i < j ∧ j < k ∧ w i=w j ∧ w j=w k := by
  have e : w=flag (w 0) (w 1) (w 2) (w 3) (w 4) := by
    funext i
    have q : ∀ z : Fin 5, z=0 ∨ z=1 ∨ z=2 ∨ z=3 ∨ z=4 := by decide
    rcases q i with rfl|rfl|rfl|rfl|rfl <;> rfl
  have t : ∀ a b c d e : Bool,
      ∃ i j k : Fin 5, i < j ∧ j < k ∧ flag a b c d e i=flag a b c d e j ∧
        flag a b c d e j=flag a b c d e k := by decide +kernel
  rw [e]
  exact t _ _ _ _ _

theorem distribute (p : DegreeTwo f) (q : DegreeTwo g)
    (h : ∀ i, P n ∣ f (support i) ∨ P n ∣ g (support i)) :
    (∀ t, P n ∣ f t) ∨ (∀ t, P n ∣ g t) := by
  let w (i : Fin 5) := decide (P n ∣ f (support i))
  obtain ⟨i,j,k,u,v,a,b⟩ := triple_color w
  by_cases l : w k=true
  · left
    apply p.extend u v
    · exact of_decide_eq_true (a.trans (b.trans l))
    · exact of_decide_eq_true (b.trans l)
    exact of_decide_eq_true l
  right
  have g1 (x : Fin 5) (t : w x=w k) : P n ∣ g (support x) :=
    (h x).resolve_left (fun r ↦ l (t.symm.trans (decide_eq_true r)))
  exact q.extend u v (g1 i (a.trans b)) (g1 j b) (g1 k rfl)

end A366724.Planes
#print axioms A366724.Planes.distribute
