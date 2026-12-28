import DateExact
namespace A366724.Census
open Local Four OMA.R_oeis_a366724_R2

def FourLeft : Prop :=
  ∀ x m a b c d r s t : ℕ, 1 ≤ m → 2048 ≤ d → 733721314812 ≤ x+3*m →
    2 ≤ a → a < b → b < c → c < d → front x a →
    r ≤ 2 → s ≤ 2 → t ≤ 2 → (a=2 → (x+1,r,s,t) ∈ live) →
    24*((x:ℤ)+m+1)=pos24 b r →
    24*((x:ℤ)+2*m+1)=pos24 c s →
    24*((x:ℤ)+3*m+1)=pos24 d t →
    (a ≤ 2048 → 2^99999 ≤ b) →
    (d < 2^99999 → d^3 < 192*(a+2)^5) → False


theorem compact : Connected2048.QuadPath ↔ FourLeft := by
  constructor
  · intro h x m a b c d r s t hm k l ha ab bc cd fst hr hs ht score e f g _ rot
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
  exact h x m a b c d r s t hm k l ha ab bc cd fst hr hs ht score e f g q rot

def Test (y m v : ℕ) := Pin.all (fun i ↦ Dates.mark v (y+i*m)) (v+2)

def FarLeft : Prop :=
  ∀ y m v : ℕ, 3 ≤ v → 1 ≤ m →
    let A := Dates.phase y
    let K := Dates.phase (y+(v+1)*m)
    2048 < A → A < K → 16*v < K → v^3 < 3*A →
    9*(v+1)^3 < 5*(K+1) → 2^(v-1) ≤ K → (25 ≤ v → 2^v ≤ K) →
    K ≤ 2*(A+2)^2 → (7 ≤ v → K^2 < 32*(A+2)^3) →
    (15 ≤ v → K^3 ≤ 2^39*A^4) →
    (255 ≤ v → K^7 ≤ 2^89*A^8) →
    (K < 2^99999 → K^3 < 192*(A+2)^5) → Test y m v=false

theorem decode {x v k y : ℕ} (hv : 3 ≤ v) (b : 2048 < k)
    (d : v^3 < 3*k) (p : Cross.located v x k) (e : y+v=x+1) : Dates.phase y=k := by
  have j := Nat.mul_le_mul_left v (Nat.pow_le_pow_left hv 2)
  have t : 3*v ≤ k := by linarith only [d,j]
  exact (Dates.read (by omega) (by omega) t d (Or.inr b) p e).1

theorem sparse (h : FarLeft) : Connected2048.Sparse := by
  intro v x m u hv hm _ p l f _ _ a b _ d _ _ c initial t
  let y := x+1-v
  obtain ⟨ub,w⟩ := Opening.all_large hv hm p (i:=0) (by omega)
  obtain ⟨endp,z⟩ := Opening.all_large hv hm p (i:=v+1) le_rfl
  have r : line v x m := fun i hi ↦ (as_pos (p i hi)).1
  have e : y+v=x+1 := Nat.sub_add_cancel (Dates.permitted r (by omega))
  have u0 : Dates.phase y=u 0 := decode hv ub w (p 0 (by omega)) (by omega)
  have uk : Dates.phase (y+(v+1)*m)=u (v+1) := decode hv endp z (p _ le_rfl) (by omega)
  have s := h y m v hv hm
  dsimp only at s
  rw [u0,uk] at s
  have fail := s ub (d 0 _ (by omega) le_rfl) f w c (Ladder.exponent (by omega) hm p rfl)
    (fun g ↦ Ladder.exp25 g hm p rfl) initial (fun g ↦ Radical.reach g hm p rfl f) a b t
  have ok : Test y m v=true :=
    Pin.all_good.mpr (fun i hi ↦ Dates.forward (by omega) hm r e i (by omega))
  rw [fail] at ok
  contradiction

theorem needed (h : H3) : FarLeft := by
  intro y m v hv hm A K _ _ _ _ _ _ _ _ _ _ _ _
  by_contra! bad
  have u : Test y m v=true := by simpa using bad
  have w : ∀ i < v+2, Dates.mark v (y+i*m)=true := Pin.all_good.mp u
  have line0 : line v (y+v-1) m :=
    fun i hi ↦ Dates.back (by omega) (w i (by omega)) (by omega)
  change Cross.Remaining at h
  exact Cross.use_constraints h (x:=y+v-1) (by omega : 2 ≤ v) hm
    (fun i h0 ↦ packed_other (by omega) (line0 i h0))

theorem third : H3 ↔ FourLeft ∧ FarLeft := by
  constructor
  · intro h
    exact ⟨compact.mp (Connected2048.third.mp h).1,needed h⟩
  rintro ⟨h,g⟩
  exact Connected2048.third.mpr ⟨compact.mpr h,sparse g⟩

def Rest : Prop := (∀ b, Fiber.fires b=false) ∧ Dec19.OrdinaryRest ∧ FourLeft ∧ FarLeft

theorem result : (type_of% @OMA.S_oeis_a366724.main) ↔ Rest := by
  constructor
  · intro h
    obtain ⟨one,two,three,_⟩ := Connected2048.exact_root.mp h
    exact ⟨one,two,compact.mp three,needed (Connected2048.root_iff.mp h).2.2⟩
  rintro ⟨one,two,three,four⟩
  exact Connected2048.finish one two (compact.mpr three) (sparse four)

end A366724.Census
#check @A366724.Census.result
#check @A366724.Census.third
#print axioms A366724.Census.third
#print axioms A366724.Census.compact
#print axioms A366724.Census.sparse
#print axioms A366724.Census.needed
#print axioms A366724.Census.result
