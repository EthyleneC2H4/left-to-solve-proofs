import GateData
namespace A366724.Bay.Check

open A366724.Ark (reduce read_mod mod_lt)
abbrev Roots := List (ℤ × ℤ)
def atRoot (p i : ℕ) (N L : ZMod p) (s : ℤ × ℤ) :=
  let D := mark p s.1 s.2 i
  (if L=0 then decide (N=0) || yes D else true) &&
    yes ((N-L*(s.1:ZMod p))*L*D)
def active (p i x m : ℕ) (l : Roots) :=
  (if p=3 then decide (x=0 ↔ i=0 ∨ i=3) else true) &&
    l.all (atRoot p i (num x m) (den x m))

def F (p x m : ℕ) := (x*x*x+192+p-((47*x*m*m+144*m*m*m+29*x)%p))%p
def G (p x m : ℕ) := (3*x*x+26*x*m+61*m*m+p-29%p)%p

def position (p i s j : ℕ) := (2*i+s)*p+j

def markOK (p code i x m : ℕ) (l : Roots) : Bool :=
  if active p i x m l then
    let j := G p x m
    code.testBit (position p i 1 j) && (decide (j=0) || code.testBit (position p i 0 m))
  else true

def cell (p code : ℕ) (l : Roots) (x m : ℕ) :=
  if F p x m=0 then
    markOK p code 0 x m l && markOK p code 1 x m l &&
    markOK p code 2 x m l && markOK p code 3 x m l
  else true

def run (f : ℕ → Bool) (l : ℕ) : ℕ → Bool
  | 0 => true
  | n+1 => f (l+n) && run f l n

def sweep (p code : ℕ) (l : Roots) (first count : ℕ) :=
  run (fun x ↦ run (cell p code l x) 0 p) first count

def Book (p code : ℕ) : Prop :=
  ∀ {x m i}, Admitted x m i →
    code.testBit (position p i 1 (reduce p (J x m)))=true ∧
    (¬(p:ℤ) ∣ J x m → code.testBit (position p i 0 (reduce p m))=true)

def Checks (p : ℕ) (l : Roots) := ∀ t ∈ l, Disc p ∧ Chart p t.1 t.2

variable {p i : ℕ} {x m : ℤ} {l : Roots}

theorem castF (hp : 0 < p) :
    (F p (reduce p x) (reduce p m):ZMod p)=(plane x m:ZMod p) := by
  unfold F plane
  rw [ZMod.natCast_mod,Nat.cast_sub (by have := Nat.mod_lt (47*reduce p x*reduce p m*
    reduce p m+144*reduce p m*reduce p m*reduce p m+29*reduce p x) hp;omega),
    Nat.cast_add,ZMod.natCast_self,ZMod.natCast_mod]
  push_cast
  rw [read_mod x hp,read_mod m hp]
  ring

theorem castG (hp : 0 < p) : G p (reduce p x) (reduce p m)=reduce p (J x m) := by
  have e : (G p (reduce p x) (reduce p m):ZMod p)=(reduce p (J x m):ZMod p) := by
    rw [read_mod _ hp,G,ZMod.natCast_mod,Nat.cast_sub (by have := Nat.mod_lt 29 hp;omega),
      Nat.cast_add,ZMod.natCast_self,ZMod.natCast_mod,J]
    push_cast
    rw [read_mod x hp,read_mod m hp]
    ring
  have v := congrArg ZMod.val e
  simpa only [ZMod.val_natCast,Nat.mod_eq_of_lt (show G p (reduce p x) (reduce p m) < p from
    Nat.mod_lt _ hp),Nat.mod_eq_of_lt (mod_lt _ hp)] using v

theorem reduce_zero (p : ℕ) (x : ℤ) (hp : 0 < p) : reduce p x=0 ↔ (p:ℤ) ∣ x := by
  unfold reduce
  have v := Int.emod_nonneg x (show (p:ℤ) ≠ 0 by omega)
  rw [Int.dvd_iff_emod_eq_zero]
  omega

variable [Fact p.Prime]
theorem retained (h : Admitted x m i) (cs : Checks p l) :
    active p i (reduce p x) (reduce p m) l=true := by
  have hp := (Fact.out : p.Prime).pos
  rw [active,Bool.and_eq_true]
  constructor
  · split
    · next e =>
      subst p
      simp only [decide_eq_true_eq,reduce_zero 3 _ hp]
      exact h.three
    rfl
  rw [List.all_eq_true]
  intro s q
  obtain ⟨a,b⟩ := cs s q
  have d := h.test p a _ _ b
  simp only [atRoot,Bool.and_eq_true]
  have v : ((num (reduce p x) (reduce p m):ℤ):ZMod p)=((num x m:ℤ):ZMod p) := by
    unfold num;push_cast;rw [read_mod x hp,read_mod m hp]
  have u : ((den (reduce p x) (reduce p m):ℤ):ZMod p)=((den x m:ℤ):ZMod p) := by
    unfold den;push_cast;rw [read_mod x hp,read_mod m hp]
  rw [v,u]
  refine ⟨?_,yes_iff.mpr d.2⟩
  split
  · next j =>
    rw [Bool.or_eq_true,decide_eq_true_eq,yes_iff]
    exact or_iff_not_imp_left.mpr (d.1 j)
  rfl

end A366724.Bay.Check
#print axioms A366724.Bay.Check.retained
