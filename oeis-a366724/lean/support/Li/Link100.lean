import ScoreTest
import First100
import Proof18

namespace A366724.Link100
open Local Four Quartic OMA.R_oeis_a366724_R2

theorem after100 {v x m : ℕ} {u : ℕ → ℕ} (hv : 2 ≤ v) (hm : 1 ≤ m)
    (p : Cross.path v x m u) : 100 ≤ u (v+1) ∧ 4244921 ≤ x+(v+1)*m := by
  have big : 100 ≤ u (v+1) := le_of_not_gt (Depot.terminal100 hv hm p)
  have k := (start_mono big).trans (as_pos (p _ le_rfl)).2.2.1
  rw [show start 100=4244921 by decide +kernel] at k
  exact ⟨big,k⟩

def Early : Prop :=
  ∀ (v x m : ℕ) (u : ℕ → ℕ), 54 ≤ v → 4901 ≤ m → v^2 < 4096*m →
    Cross.path v x m u → 4244921 ≤ x+(v+1)*m → x+(v+1)*m < start (10^18) →
    100 ≤ u (v+1) → u (v+1) < 10^18 → u (v+1) ≤ 16*v →
    (u (v+1)-v)^3 ≤ 400*u (v+1)^2 → (u (v+1)-7)^2 < 3*v^2 →
    u 0+3 ≤ u (v+1) → (u (v+1)-1)^2 < 2*m →
    (501 ≤ u (v+1) → 11*(u (v+1)-1)^2 < 20*m) → False

theorem initial : March18.Middle ↔ Early := by
  constructor
  · intro h v x m u hv hm c p lo hi k l f g j a _ n
    exact h v x m u (by omega) (by omega) c p (by omega) hi (by omega) l f g j a n
  intro h v x m u hv hm c p _ hi _ l f g j a n
  obtain ⟨k,lo⟩ := after100 hv hm p
  have m0 := Pool.all_steps hv hm p
  have x1 := Nat.pow_le_pow_left (show 93 ≤ u (v+1)-7 by omega) 2
  have y1 := Nat.pow_le_pow_left (show 99 ≤ u (v+1)-1 by omega) 2
  have large : 54 ≤ v := by
    by_contra! z
    have d := Nat.pow_le_pow_left (show v ≤ 53 by omega) 2
    norm_num at x1 d
    omega
  norm_num at y1
  exact h v x m u large (by omega) c p lo hi k l f g j a m0 n

def QuadPath : Prop :=
  ∀ x m a b c d r s t : ℕ, 1 ≤ m → 100 ≤ d → 4244921 ≤ x+3*m →
    2 ≤ a → a < b → b < c → c < d → front x a →
    r ≤ 2 → s ≤ 2 → t ≤ 2 → (a=2 → (x+1,r,s,t) ∈ live) →
    24*((x:ℤ)+m+1)=pos24 b r →
    24*((x:ℤ)+2*m+1)=pos24 c s →
    24*((x:ℤ)+3*m+1)=pos24 d t → False


theorem second : Four.NoFour ↔ QuadPath := by
  constructor
  · intro h x m a b c d r s t hm k l
    exact h x m a b c d r s t hm (by omega) (by omega)
  intro h x m a b c d r s t hm _ _ ha ab bc cd fst hr hs ht score e f g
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
  obtain ⟨k,l⟩ := after100 (by decide : 2 ≤ 2) hm p
  exact h x m a b c d r s t hm k l ha ab bc cd fst hr hs ht score e f g

def Sparse : Prop :=
  ∀ (v x m : ℕ) (u : ℕ → ℕ), 3 ≤ v → 1 ≤ m → v^2 < 4096*m →
    Cross.path v x m u → 100 ≤ u (v+1) → 16*v < u (v+1) →
    (1500 ≤ v → v^3 < 81*u (v+1)) →
    (100000 ≤ v → 2^(v/76) ≤ u (v+1)) →
    (15 ≤ v → u (v+1)^3 ≤ 2^39*u 0^4) →
    (255 ≤ v → u (v+1)^7 ≤ 2^89*u 0^8) →
    (100000 ≤ v → 2^(v/88) ≤ u 0) →
    (∀ i j, i < j → j ≤ v+1 → u i < u j) → Cross.separated v u →
    (2^56 ≤ u (v+1) → 2^(v/8+11) ≤ u (v+1)) → False


theorem late : Tight.Sparse ↔ Sparse := by
  constructor
  · intro h v x m u hv hm k p n
    exact h v x m u hv hm k p (by omega)
  intro h v x m u hv hm k p _
  exact h v x m u hv hm k p (after100 (by omega) hm p).1

theorem third : H3 ↔ Early ∧ QuadPath ∧ Sparse :=
  Tight.third.trans (and_congr initial (and_congr second late))

def Left : Prop :=
  (∀ b, Fiber.fires b=false) ∧ December.Guarded (10^2320) ∧ Early ∧ QuadPath ∧ Sparse

theorem tree : (H1 ∧ H2 ∧ H3) ↔ Left :=
  and_congr Fiber.equivalent (and_congr December.second_iff third)

def Rest : Prop := ∀ t v m, 4244921 ≤ t → t < start (10^18) → 1 ≤ v → 1 ≤ m →
  (∀ i < v+2, i*m ≤ t ∧ pos v (t-i*m)) → False

theorem scope : ((type_of% @OMA.S_oeis_a366724.main) ∧ Rest) ↔ Left := by
  have r : Rest ↔ RemainingPrefix (10^18) := by
    constructor
    · intro f t v m low top hv hm p
      rcases lt_or_ge t 4244921 with pre|late
      · apply Depot.remaining t v m low _ hv hm p
        rwa [show start 100=4244921 by decide +kernel]
      exact f t v m late top hv hm p
    exact fun f t v m low ↦ f t v m (by omega)
  exact (and_congr Iff.rfl r).trans ((Merged.exact_scope Restore.safe_cut).symm.trans tree)

theorem finish (one : ∀ b, Fiber.fires b=false) (two : December.Guarded (10^2320))
    (near : Early) (quad : QuadPath) (far : Sparse) :
    type_of% @OMA.S_oeis_a366724.main := by
  obtain ⟨a,b,c⟩ := tree.mpr ⟨one,two,near,quad,far⟩
  exact OMA.R_oeis_a366724_R2.main a b c
end A366724.Link100
#check @A366724.Link100.finish
#check @A366724.Link100.scope
#print axioms A366724.Link100.third
#print axioms A366724.Link100.scope
#print axioms A366724.Link100.finish
