import CycleWindow
namespace A366724.Bay.Cycle

inductive Goal where
  | line (a b c : ℤ)
  | date
deriving DecidableEq

namespace Goal
variable {R : Type} [CommRing R]

def factor : Goal → ℤ
  | line _ _ _ => 1
  | date => 8

def value (x m : R) : Goal → R
  | line a b c => a*x+b*m+c
  | date => m^2*(3*x^2+26*x*m+61*m^2-29)

def Fits (g : Goal) (n : ℕ) (x m : ℤ) := ∃ z : ℤ, value x m g=g.factor*z^n

variable {p n : ℕ} {x m : ℤ} {g : Goal}

def pass (n : ℕ) (z : ZMod p) : Bool :=
  if (p-1)%n=0 then decide (z=0 ∨ z.val^((p-1)/n)%p=1) else true

theorem accept [Fact p.Prime] (v : ZMod p) : pass n (v^n)=true := by
  unfold pass
  split
  next h =>
    apply decide_eq_true
    by_cases q : v^n=0
    · exact .inl q
    right
    have u : (v^n)^((p-1)/n)=1 := by
      rw [← pow_mul,Nat.mul_div_cancel' (Nat.dvd_of_mod_eq_zero h)]
      by_cases e : v=0
      · have j : 0 < n := by
          by_contra! t
          rw [show n=0 by omega,Nat.mod_zero] at h
          have : 1 < p := (Fact.out : Nat.Prime p).one_lt
          omega
        exact (q (by rw [e,zero_pow j.ne'])).elim
      exact ZMod.pow_card_sub_one_eq_one e
    have r := ZMod.natCast_mod ((v^n).val^((p-1)/n)) p
    rw [Nat.cast_pow,ZMod.natCast_zmod_val,u] at r
    have k := congrArg ZMod.val r
    rwa [ZMod.val_natCast,ZMod.val_one,Nat.mod_mod] at k
  rfl

def trial (g : Goal) (n : ℕ) (x m : ZMod p) :=
  decide (x^3-47*x*m^2-144*m^3-29*x+192=0) &&
  pass n ((g.factor:ZMod p)^(n-1)*value x m g)

theorem cast (g : Goal) (x m : ℤ) :
    value (x:ZMod p) m g=(value x m g:ℤ) := by
  cases g <;> simp only [value,Int.cast_pow,Int.cast_sub,Int.cast_add,Int.cast_mul,Int.cast_ofNat,Int.cast_id]

theorem valid [Fact p.Prime] (e : plane x m=0) (s : Fits g n x m) (h : 0 < n) :
    trial g n (x:ZMod p) m=true := by
  rw [trial,Bool.and_eq_true,decide_eq_true_eq]
  constructor
  · have r := congrArg (Int.castRingHom (ZMod p)) e
    simp only [plane,map_pow,map_mul,map_sub,map_add,map_zero,map_ofNat,Int.coe_castRingHom] at r
    exact r
  obtain ⟨z,u⟩ := s
  rw [cast,u,Int.cast_mul,Int.cast_pow,← mul_assoc,← pow_succ,Nat.sub_add_cancel h,← mul_pow]
  exact accept _

end Goal
end A366724.Bay.Cycle
#print axioms A366724.Bay.Cycle.Goal.valid
