import Prefix2048
import TrioPath

namespace A366724.Connected2048
open Local Four OMA.R_oeis_a366724_R2

def QuadPath : Prop :=
  ∀ x m a b c d r s t : ℕ, 1 ≤ m → 2048 ≤ d → 733721314812 ≤ x+3*m →
    2 ≤ a → a < b → b < c → c < d → front x a →
    r ≤ 2 → s ≤ 2 → t ≤ 2 → (a=2 → (x+1,r,s,t) ∈ live) →
    24*((x:ℤ)+m+1)=pos24 b r →
    24*((x:ℤ)+2*m+1)=pos24 c s →
    24*((x:ℤ)+3*m+1)=pos24 d t →
    (d < 2^99999 → d^3 < 192*(a+2)^5) → False


theorem finalPoint {x m d : ℕ} {u : ℕ → ℕ} (p : Cross.path 2 x m u)
    (eq : u 3=d) (k : 2048 ≤ d) : 733721314812 ≤ x+3*m := by
  subst d
  have a := (Cross.enclosure (p 3 (by decide))).1
  have z := Quartic.p_strict.monotone k
  have bound : Quartic.P 2048=17609311555512 := by decide +kernel
  push_cast at a
  linarith only [a,z,bound]

theorem launch {x m : ℕ} {u : ℕ → ℕ} (p : Cross.path 2 x m u) (hm : 1 ≤ m) :
    2048 ≤ u 3 ∧ 733721314812 ≤ x+3*m ∧
    (u 3 < 2^99999 → u 3^3 < 192*(u 0+2)^5) := by
  obtain ⟨q,k⟩ := Step2048.distant (by decide : 2 ≤ 2) hm p
  exact ⟨k,finalPoint p rfl k,Trio.origin (by decide : 2 ≤ 2) hm p rfl q⟩

theorem rightward (h : Link100.QuadPath) : QuadPath := by
  intro x m a b c d r s t hm k l ha ab bc cd fst hr hs ht score e f g _
  exact h x m a b c d r s t hm ((by decide : 100 ≤ 2048).trans k)
    ((by decide : 4244921 ≤ 733721314812).trans l) ha ab bc cd fst hr hs ht score e f g

theorem leftward (h : QuadPath) : Link100.QuadPath := by
  intro x m a b c d r s t hm _ _ ha ab bc cd fst hr hs ht score e f g
  let u : ℕ → ℕ := fun i ↦ if i=0 then a else if i=1 then b else if i=2 then c else d
  have p : Cross.path 2 x m u := by
    intro i hi
    change i ≤ 3 at hi
    interval_cases i
    · simpa [u] using first_iff.mpr fst
    · change Cross.located 2 _ b
      apply (locations (by omega : 3 ≤ b)).mpr
      exact ⟨r,hr,by push_cast;rwa [one_mul]⟩
    · change Cross.located 2 _ c
      exact (locations (by omega : 3 ≤ c)).mpr ⟨s,hs,by push_cast;exact f⟩
    · change Cross.located 2 _ d
      exact (locations (by omega : 3 ≤ d)).mpr ⟨t,ht,by push_cast;exact g⟩
  have w := launch p hm
  exact h x m a b c d r s t hm w.1 w.2.1 ha ab bc cd fst hr hs ht score e f g w.2.2

theorem four : Link100.QuadPath ↔ QuadPath := ⟨rightward,leftward⟩

def Sparse : Prop :=
  ∀ (v x m : ℕ) (u : ℕ → ℕ), 3 ≤ v → 1 ≤ m → v^2 < 4096*m →
    Cross.path v x m u → 2048 ≤ u (v+1) → 16*v < u (v+1) →
    (1500 ≤ v → v^3 < 81*u (v+1)) →
    (100000 ≤ v → 2^(v/76) ≤ u (v+1)) →
    (15 ≤ v → u (v+1)^3 ≤ 2^39*u 0^4) →
    (255 ≤ v → u (v+1)^7 ≤ 2^89*u 0^8) →
    (100000 ≤ v → 2^(v/88) ≤ u 0) →
    (∀ i j, i < j → j ≤ v+1 → u i < u j) → Cross.separated v u →
    (2^56 ≤ u (v+1) → 2^(v/8+11) ≤ u (v+1)) →
    9*(v+1)^3 < 5*(u (v+1)+1) → u (v+1) ≤ 2*(u 0+2)^2 →
    (u (v+1) < 2^99999 → u (v+1)^3 < 192*(u 0+2)^5) → False



theorem sparse : Link100.Sparse ↔ Sparse := by
  constructor
  · intro h v x m u hv hm f p l far c e a b g d s z _ _ _
    exact h v x m u hv hm f p (by omega) far c e a b g d s z
  intro h v x m u hv hm f p _ far c e a b g d s z
  obtain ⟨l,h1,h2⟩ := Bend.bounds hv hm p rfl far
  exact h v x m u hv hm f p l far c e a b g d s z h1 h2 (Trio.origin (by omega) hm p rfl far)

theorem third : H3 ↔ QuadPath ∧ Sparse := by
  rw [After600.third,four,sparse]
  exact ⟨fun h ↦ h.2,fun h ↦ ⟨Step2048.near,h⟩⟩

def Left : Prop :=
  (∀ b, Fiber.fires b=false) ∧ Dec19.OrdinaryRest ∧ QuadPath ∧ Sparse

theorem tree : (H1 ∧ H2 ∧ H3) ↔ Left :=
  and_congr Fiber.equivalent (and_congr Dec19.second third)

theorem scope : ((type_of% @OMA.S_oeis_a366724.main) ∧ Link100.Rest) ↔ Left :=
  After600.scope.trans (After600.tree.symm.trans tree)

theorem finish (one : ∀ b, Fiber.fires b=false) (two : Dec19.OrdinaryRest)
    (quad : QuadPath) (many : Sparse) : type_of% @OMA.S_oeis_a366724.main := by
  obtain ⟨a,b,c⟩ := tree.mpr ⟨one,two,quad,many⟩
  exact OMA.R_oeis_a366724_R2.main a b c

end A366724.Connected2048
#check @A366724.Connected2048.third
#check @A366724.Connected2048.finish
#print axioms A366724.Connected2048.third
#print axioms A366724.Connected2048.tree
#print axioms A366724.Connected2048.scope
#print axioms A366724.Connected2048.finish
