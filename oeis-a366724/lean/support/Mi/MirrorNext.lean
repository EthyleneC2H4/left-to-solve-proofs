import MirrorCarry
namespace A366724.Mirror
open A366724.Fiber OMA.R_oeis_a366724_R2
variable {m : ℕ}

def numerator (m : ℕ) := PellPoint.axis (start m) (start m+m)

structure Survives (m : ℕ) : Prop where
  large : 10^9989 < m
  small_primes : ∀ p ∈ barred, ¬ p ∣ m
  simultaneous : ∀ p, (p=7 ∨ p=107) → p ∣ m → p ∣ endpoint m
  first_overlap : m.gcd (endpoint m) ∣ 749
  second_overlap : m.gcd (endpoint m+5) ∣ 6912
  left_factor : (piece1 m (endpoint m):ℤ) ∣ left m
  right_factor : (piece6 m (endpoint m):ℤ) ∣ right m
  left_size : (start m)^8 < (piece1 m (endpoint m))^11
  right_size : (start m)^8 < (piece6 m (endpoint m))^11
  powers : sturdy m
  dual : ∀ d, d ∣ numerator m → (PellPoint.support d ↔ ¬5 ∣ d ∧ ¬227 ∣ d)
  valuation : ∀ p, (p=5 ∨ p=227) → p ∣ numerator m → p^2 ∣ numerator m ∧ ¬p^3 ∣ numerator m
  start_split : Screen (start m) (start m+m)

theorem survives (l : 10^9989 < m) (z : fast m=false) : Survives m := by
  obtain ⟨h,k⟩ := unpack l z
  obtain ⟨a,b⟩ := line_overlap k
  obtain ⟨d,e⟩ := split h (show endpoint m=m+2*start m+1 by rfl) k
  obtain ⟨_,u,_,v⟩ := sizes h (show endpoint m=m+2*start m+1 by rfl)
  refine ⟨l,fun p t s ↦ no_root t (witness k s),fun p t s ↦ large_shared k t s,
    a,b,d,e,u,v,must_carry l z,fun _ ↦ PellPoint.where_supported h,
    fun _ ↦ PellPoint.exceptional_square h,?_⟩
  have q : 24+Fiber.poly (start m+m)=2*Fiber.poly (start m) := by
    have eq := h.zero
    unfold Equation rhs at eq
    unfold Fiber.poly
    linear_combination eq
  have r := forced_root h.cone q
  have p : 10 ≤ start m := (by decide +kernel : (10:ℕ) ≤ 10^9990).trans h.large.le
  have s := screen_of p (by omega) (by rwa [r,show (2*(start m+m)+1)/2=start m+m by omega])
  rw [r,show (2*(start m+m)+1)/2=start m+m by omega] at s
  exact s

def Left : Prop := ∀ m, Survives m → fast m=true

theorem iff_left : H1 ↔ Left := by
  rw [full]
  constructor
  · exact fun h m a ↦ h m a.large
  intro h m l
  by_contra! z
  have f : fast m=false := by simpa using z
  exact Bool.false_ne_true (f.symm.trans (h m (survives l f)))

theorem finish (a : Left) (b : H2) (c : H3) :
    type_of% @OMA.S_oeis_a366724.main :=
  OMA.R_oeis_a366724_R2.main (iff_left.mpr a) b c

end A366724.Mirror
#check @A366724.Mirror.iff_left
#check @A366724.Mirror.finish
#print axioms A366724.Mirror.survives
#print axioms A366724.Mirror.iff_left
#print axioms A366724.Mirror.finish
