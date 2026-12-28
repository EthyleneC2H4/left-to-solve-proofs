import VistaWidth
import Mathlib.Data.Nat.Sqrt
namespace A366724.Vista
variable {a b c i j x y s t : ℤ} {g : Grid}

theorem lattice (e : g.a*g.d-g.c*g.p=1)
    (p : 2*b+1=g.a*i+g.c*j) (q : 2*c+1=g.p*i+g.d*j)
    (f : 0 ≤ i) (r : i ≤ g.j) (u : g.lo ≤ j) (v : j ≤ g.hi) :
    ∃ I J : ℤ, (g.c-g.d+1)/2 ≤ I ∧ I ≤ (g.j+g.c-g.d)/2 ∧
      (g.lo+g.p-g.a+1)/2 ≤ J ∧ J ≤ (g.hi+g.p-g.a)/2 ∧
      b=g.a*I+g.c*J ∧ c=g.p*I+g.d*J := by
  let I := g.d*b-g.c*c
  let J := g.a*c-g.p*b
  have h : i=2*I+g.d-g.c := by
    unfold I
    linear_combination -g.d*p+g.c*q-i*e
  have k : j=2*J+g.a-g.p := by
    unfold J
    linear_combination g.p*p-g.a*q-j*e
  refine ⟨I,J,by omega,by omega,by omega,by omega,?_,?_⟩
  · unfold I J
    linear_combination -b*e
  unfold I J
  linear_combination -c*e

def poly (b : ℤ) := (b-1)*(b^3+3*b^2-10*b+72)

theorem translated (b : ℤ) : Q (2*b+1)=16*poly b+1863 := by
  unfold Q poly
  ring

def fail (q : ℤ) :=
  decide (q ≠ 0) && decide (poly (Nat.sqrt (Nat.sqrt q.toNat)) ≠ q)

theorem near (a : ℤ) (ha : 2 ≤ a) : a^4 < poly a ∧ poly a < (a+1)^4 := by
  obtain ⟨w,r,rfl⟩ := exists_nonneg_add_of_le ha
  unfold poly
  have t : 0 ≤ w*(2*w^2-1*w+50) :=
    mul_nonneg r (by nlinarith only [sq_nonneg (2*w-1)])
  constructor
  · linarith only [t,r]
  linarith only [r,sq_nonneg w,pow_nonneg r 3]

theorem event (ha : 1 ≤ a) : fail (poly a)=false ∧ 0 ≤ poly a ∧ poly a < (a+1)^4 := by
  rcases ha.eq_or_lt with h|h
  · rw [← h];decide +kernel
  obtain ⟨v,t⟩ := near a (by omega)
  have w : 0 ≤ poly a := (by positivity : 0 ≤ a^4).trans v.le
  have f : Nat.sqrt (Nat.sqrt (poly a).toNat)=a.toNat := by
    apply le_antisymm
    · apply Nat.le_of_lt_succ
      rw [Nat.sqrt_lt',Nat.sqrt_lt',← pow_mul]
      apply Int.ofNat_lt.mp
      rw [Int.toNat_of_nonneg w,Nat.cast_pow,Nat.cast_succ,Int.toNat_of_nonneg (by omega : 0 ≤ a)]
      exact t
    rw [Nat.le_sqrt',Nat.le_sqrt',← pow_mul]
    apply Int.ofNat_le.mp
    rw [Int.toNat_of_nonneg w,Nat.cast_pow,Int.toNat_of_nonneg (by omega : 0 ≤ a)]
    exact v.le
  refine ⟨?_,w,t⟩
  simp [fail,f,Int.toNat_of_nonneg (by omega : 0 ≤ a)]

def check (g : Grid) (m : ℤ) (i j : ℤ) : Bool :=
  let b := g.a*i+g.c*j
  let c := g.p*i+g.d*j
  if 2*b+1 < g.b then true else
  if g.t < 2*b+1 then true else
  let v := 2*poly b-poly c
  if v < 0 then true else if m ≤ v then true else fail v

theorem rejected (q : check g s i j=true)
    (w : g.b ≤ 2*b+1) (r : 2*b+1 ≤ g.t) (h : 1 ≤ a) (m : (a+1)^4 ≤ s)
    (f : poly a+poly c=2*poly b) (u : b=g.a*i+g.c*j) (v : c=g.p*i+g.d*j) : False := by
  obtain ⟨t,e,k⟩ := event h
  have y : 2*poly b-poly c=poly a := by omega
  simp only [check,← u,← v,if_neg (not_lt.mpr w),if_neg (not_lt.mpr r),y,
    if_neg (not_lt.mpr e),if_neg (not_le.mpr (k.trans_le m)),t] at q
  contradiction

end A366724.Vista
#print axioms A366724.Vista.lattice
#print axioms A366724.Vista.event
#print axioms A366724.Vista.rejected
