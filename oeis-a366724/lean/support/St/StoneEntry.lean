import PeakEntry
import StoneBound
namespace A366724.Stone
open Contact Dec26 Quartic

def Conditions (a m d : ℕ) : Prop :=
  let x := (a:ℤ)
  let b := (a:ℤ)+(m+d:ℕ)
  let c := b+m
  let G := Stone.common (der x) (der b) (der c)
  let g := Contact.common m d
  let l := g/(g.gcd (Contact.V m d))
  G=Stone.common (der b) (b-x) (c-b) ∧
  l ∣ 2*G ∧ G ∣ 224443*l ∧
  ∀ i j k r s t : ℤ, tangent x b c i j k → tangent x b c r s t →
    der c ∣ (G:ℤ)*(i*s-j*r)

theorem check {a m d : ℕ} (h : Hit a m d) : Conditions a m d := by
  let g := Contact.common m d
  let u := Contact.U m d
  let v := Contact.V m d
  let b := (a:ℤ)+(m+d:ℕ)
  let c := b+m
  have q : P a+P c=2*P b := by
    have e := h.eq
    unfold P c b
    unfold Moving.P at e
    push_cast at e ⊢
    exact e
  have x : b-g*((u:ℤ)+v)=a := by
    rw [← Nat.cast_add,← Nat.cast_mul,mul_add]
    unfold g u v b
    rw [(decomp m d).1,(decomp m d).2.1]
    ring
  have y : b+g*(u:ℤ)=c := by
    rw [← Nat.cast_mul]
    unfold g u c
    rw [(decomp m d).1]
  have top : P (b-g*((u:ℤ)+v))+P (b+g*(u:ℤ))=2*P b := by rw [x,y];exact q
  have k := controlled (b:=b) (g:=g) (u:=u) (v:=v) h.cp h.primitive.symm top
  dsimp only at k
  change (let G := Stone.common (der (b-g*((u:ℤ)+v))) (der b) (der (b+g*(u:ℤ)))
          let l := g/g.gcd v
          l ∣ 2*G ∧ G ∣ 224443*l) at k
  dsimp only at k
  rw [x,y] at k
  refine ⟨?_,k.1,k.2,?_⟩
  · change Stone.common (der a) (der b) (der c)=Stone.common (der b) (b-a) (c-b)
    apply Nat.dvd_antisymm
    · apply Int.ofNat_dvd.mp
      let G := Stone.common (der a) (der b) (der c)
      have g1 := (Stone.factor (a:=der a) (b:=der b) (c:=der c) (g:=(G:ℤ))).mp (dvd_refl _)
      exact Stone.factor.mpr ⟨g1.2.1,forward q g1.1 g1.2.1 g1.2.2⟩
    apply Int.ofNat_dvd.mp
    let G := Stone.common (der b) (b-a) (c-b)
    have g1 := (Stone.factor (a:=der b) (b:=b-a) (c:=c-b) (g:=(G:ℤ))).mp (dvd_refl _)
    exact Stone.factor.mpr ⟨transfer (by rw [← neg_sub b (a:ℤ)];exact dvd_neg.mpr g1.2.1) g1.1,
      g1.1,transfer g1.2.2 g1.1⟩
  intro i j k r s t m n
  have e := minor q m n
  rw [← exact_gcd q] at e
  exact e

def rest (C : ℕ → ℕ) : Prop := ∀ a m d : ℕ, 1 ≤ a → 1 ≤ m → 7 ≤ d →
  1000000 < m+d+m → Atlas.factors a m d → Sun.improved a m d →
  d ≠ 2*m → d ≠ 4*m → Conditions a m d → PowerRestrictions a m d → LargeRatio a m d →
  PowerData a m d → Supports a m d → Triple.Extra a m d → Cover.Rule a m d → Incidence a m d →
  let Y := 2*(a+(m+d))+1
  let L := m+d+m
  d*Y < 4*L^2 →
  (∀ n : ℕ, 0 < n → L^(2*n) ≤ C n*d^(3*n+1) ∧
    Y^n ≤ C n*d^(2*n+1) ∧ Y^(3*n+1) ≤ C n*L^(4*n+2)) →
  Pencil.cubic (Pencil.slope m d) (Pencil.center a m d) (Pencil.scale m d) 1 ≠ 0


theorem convert_step (C : ℕ → ℕ) : Peak.rest C ↔ rest C := by
  constructor
  · intro h a m d ha hm hd r u v z w _
    exact h a m d ha hm hd r u v z w
  intro h a m d ha hm hd r u v z w p f b e x i o Y L k l y
  have t := to_ray ha hm (by omega) y
  exact h a m d ha hm hd r u v z w (check t) p f b e x i o k l y

theorem mother :
    ∃ C : ℕ → ℕ, (∀ n, 0 < C n) ∧
    ((type_of% @OMA.S_oeis_a366724.main) ↔ Joint.Beyond ∧ rest C ∧ Sun.paths) := by
  obtain ⟨C,p,e⟩ := Peak.mother
  exact ⟨C,p,e.trans (and_congr_right fun _ ↦ and_congr (convert_step C) Iff.rfl)⟩

end A366724.Stone
#check @A366724.Stone.mother
#print axioms A366724.Stone.check
#print axioms A366724.Stone.mother
