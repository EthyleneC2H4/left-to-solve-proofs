import OrbitLaw
namespace A366724.Bay.Orbit
open WeierstrassCurve WeierstrassCurve.Affine MW

variable {F : Type} [Field F] {x y t z w : Pair F}

def force (u : Pair F) (k l : F) := (k ≠ 0 ∨ l ≠ 0) ∧ k*u.a=l*u.b
def Lock (x y z t : Pair F) :=
  force z (bot x y*t.a) (top x y*t.b) ∨
  force z (bot x y*t.b) (mid x y*t.b-bot x y*t.a) ∨
  force z (mid x y*t.a-top x y*t.b) (top x y*t.a)

theorem force.same {k l : F} (s : force z k l) (a : k*w.a=l*w.b) :
    w.a*z.b=z.a*w.b := by
  rcases s with ⟨b|b,e⟩
  · apply mul_left_cancel₀ b
    linear_combination z.b*a-w.b*e
  apply mul_left_cancel₀ b
  linear_combination z.a*a-w.a*e

theorem Lock.same (s : Lock x y z t) (h : Law x y w t) : w.a*z.b=z.a*w.b := by
  rcases s with b|b|b
  · apply b.same;linear_combination h.1
  · apply b.same;linear_combination h.2.1
  apply b.same;linear_combination -h.2.2

variable {p : ℕ}
noncomputable section
def residue (p : ℕ) (P : W.Point) : Pair (ZMod p) := (raw P).map (Int.castRingHom _)
def Red (P : W.Point) (k : Pair (ZMod p)) := ∃ u : ZMod p, (residue p P).byVal u=k

variable {P Q : W.Point} {a b c d : Pair (ZMod p)}

theorem Red.test (h : Red P a) :
    (residue p P).a*a.b=a.a*(residue p P).b := by
  obtain ⟨_,rfl⟩ := h
  simp only [Pair.byVal]
  ring

variable [Fact p.Prime]

theorem nonzero (P : W.Point) (h : (residue p P).b=0) : (residue p P).a ≠ 0 := by
  intro e
  obtain ⟨u,v,f⟩ := primitive P
  have k := congrArg (Int.castRingHom (ZMod p)) f
  rw [map_add,map_mul,map_mul,map_one] at k
  change _*(residue p P).a+_*(residue p P).b=1 at k
  rw [e,h,mul_zero,mul_zero,zero_add] at k
  exact zero_ne_one k

theorem red (h : (residue p P).a*a.b=a.a*(residue p P).b) : Red P a := by
  by_cases u : (residue p P).b=0
  · have k := nonzero P u
    refine ⟨a.a/(residue p P).a,?_⟩
    cases a
    simp only [Pair.byVal,Pair.mk.injEq] at h ⊢
    exact ⟨div_mul_cancel₀ _ k,by field_simp;linear_combination -h⟩
  refine ⟨a.b/(residue p P).b,?_⟩
  cases a
  simp only [Pair.byVal,Pair.mk.injEq] at h ⊢
  exact ⟨by field_simp;linear_combination h,div_mul_cancel₀ _ u⟩

theorem advance (s : Lock a b c d) (f : Red P a) (g : Red Q b) (k : Red (P-Q) d) :
    Red (P+Q) c := by
  obtain ⟨u,rfl⟩ := f
  obtain ⟨v,rfl⟩ := g
  obtain ⟨r,rfl⟩ := k
  have h := ((universal P Q).reduce (Int.castRingHom (ZMod p))).scale u v 1 r
  have t : ∀ y : Pair (ZMod p), y.byVal 1=y := by intro y;cases y;simp [Pair.byVal]
  rw [t] at h
  exact red (s.same h)

end
end A366724.Bay.Orbit
#print axioms A366724.Bay.Orbit.advance
