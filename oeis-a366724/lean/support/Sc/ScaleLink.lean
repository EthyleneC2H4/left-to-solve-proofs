import SpanJump
import MirrorLink
namespace A366724.Constraints
open Local Four OMA.R_oeis_a366724_R2

def Required (v m A K : ℕ) : Prop :=
  K^v ≤ (4096*(K+2-A))^(v+1) ∧ K^(4*v+3) < (491520*(v+1)*m)^(v+1) ∧
  (3 ≤ v → K^2 < 2^15*(A+2)^3) ∧ (7 ≤ v → K^3 < 2^15*(A+2)^4) ∧
  (17 ≤ v → K^5 ≤ (2^73*(A+2)^2)^3) ∧
  ∀ n D (z : Fin n → ℤ), 2 ≤ n → 2*n^2 ≤ v+1 → 0 < D → Powers.Matches D z →
    K^(2*n-1) ≤ (Powers.multiplier D z*(A+2)^2)^n

theorem applies {v x m : ℕ} {u : ℕ → ℕ} (hv : 2 ≤ v) (hm : 1 ≤ m)
    (p : Cross.path v x m u) : Required v m (u 0) (u (v+1)) := by
  have f := (Step2048.distant hv hm p).1
  exact ⟨Span.close hv hm p,Span.stride hv hm p rfl,
    fun h ↦ Dyadic.basic h hm p rfl f, fun h ↦ Dyadic.high h hm p rfl f,
    fun h ↦ Powers.example3 h hm p rfl,
    fun _ _ _ a b d c ↦ Powers.weighted a c d b hm p rfl⟩

def Quad : Prop :=
  ∀ x m a b c d r s t : ℕ, 1 ≤ m → 2048 ≤ d → 733721314812 ≤ x+3*m →
    2 ≤ a → a < b → b < c → c < d → front x a →
    r ≤ 2 → s ≤ 2 → t ≤ 2 → (a=2 → (x+1,r,s,t) ∈ live) →
    24*((x:ℤ)+m+1)=pos24 b r →
    24*((x:ℤ)+2*m+1)=pos24 c s →
    24*((x:ℤ)+3*m+1)=pos24 d t →
    (a ≤ 2048 → 2^99999 ≤ b) →
    (d < 2^99999 → d^3 < 192*(a+2)^5) → Required 2 m a d → False


theorem compact : Connected2048.QuadPath ↔ Quad := by
  constructor
  · intro h x m a b c d r s t hm k l ha ab bc cd fst hr hs ht score e f g _ rot _
    exact h x m a b c d r s t hm k l ha ab bc cd fst hr hs ht score e f g rot
  intro h x m a b c d r s t hm k l ha ab bc cd fst hr hs ht score e f g rot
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
  have q : a ≤ 2048 → 2^99999 ≤ b := Opening.bigPair Opening.through hm p
  exact h x m a b c d r s t hm k l ha ab bc cd fst hr hs ht score e f g q rot (applies (by decide) hm p)

def Many : Prop :=
  ∀ y m v : ℕ, 3 ≤ v → 1 ≤ m →
    let A := Dates.phase y
    let K := Dates.phase (y+(v+1)*m)
    2048 < A → A < K → 16*v < K → v^3 < 3*A →
    9*(v+1)^3 < 5*(K+1) → 2^(v-1) ≤ K → (25 ≤ v → 2^v ≤ K) →
    K ≤ 2*(A+2)^2 → (7 ≤ v → K^2 < 32*(A+2)^3) →
    (15 ≤ v → K^3 ≤ 2^39*A^4) →
    (255 ≤ v → K^7 ≤ 2^89*A^8) →
    (K < 2^99999 → K^3 < 192*(A+2)^5) → Required v m A K → Census.Test y m v=false

theorem sparse (h : Many) : Connected2048.Sparse := by
  intro v x m u hv hm _ p l f _ _ a b _ d _ _ c initial t
  let y := x+1-v
  obtain ⟨ub,w⟩ := Opening.all_large hv hm p (i:=0) (by omega)
  obtain ⟨endp,z⟩ := Opening.all_large hv hm p (i:=v+1) le_rfl
  have r : line v x m := fun i hi ↦ (as_pos (p i hi)).1
  have e : y+v=x+1 := Nat.sub_add_cancel (Dates.permitted r (by omega))
  have u0 : Dates.phase y=u 0 := Census.decode hv ub w (p 0 (by omega)) (by omega)
  have uk : Dates.phase (y+(v+1)*m)=u (v+1) := Census.decode hv endp z (p _ le_rfl) (by omega)
  have s := h y m v hv hm
  dsimp only at s
  rw [u0,uk] at s
  have fail := s ub (d 0 _ (by omega) le_rfl) f w c (Ladder.exponent (by omega) hm p rfl)
    (fun g ↦ Ladder.exp25 g hm p rfl) initial (fun g ↦ Radical.reach g hm p rfl f) a b t
    (applies (by omega) hm p)
  have ok : Census.Test y m v=true :=
    Pin.all_good.mpr (fun i hi ↦ Dates.forward (by omega) hm r e i (by omega))
  rw [fail] at ok
  contradiction


theorem third : H3 ↔ Quad ∧ Many := by
  constructor
  · intro h
    refine ⟨compact.mp (Connected2048.third.mp h).1,?_⟩
    intro y m v hv hm _ _ j k l n a b c d e f g i _
    exact Census.needed h y m v hv hm j k l n a b c d e f g i
  rintro ⟨a,b⟩
  exact Connected2048.third.mpr ⟨compact.mpr a,sparse b⟩

theorem mother :
    (type_of% @OMA.S_oeis_a366724.main) ↔
      Mirror.Left ∧ Dec19.OrdinaryRest ∧ Quad ∧ Many := by
  rw [← third,Census.third,Mirror.mother]

end A366724.Constraints
#check @A366724.Constraints.mother
#print axioms A366724.Constraints.applies
#print axioms A366724.Constraints.third
#print axioms A366724.Constraints.mother
