import PinLink
import Seven
import InsidePhase
namespace A366724.Pin
open Local RowTest
open Seven (Token cost area_full)
variable {k j m p v L y : ℕ}

def depth (k y : ℕ) : ℤ := 24*((Local.span k (k+1):ℤ)-y)

theorem trap_open (hp : 1 ≤ p) (l : Local.span k j < y) (r : y ≤ Local.span k (j+p)) :
    ∃ i, j ≤ i ∧ i < j+p ∧ Local.span k i < y ∧ y ≤ Local.span k (i+1) := by
  induction p,hp using Nat.le_induction with
  | base => exact ⟨j,le_rfl,by omega,l,r⟩
  | succ n _ ih =>
    rcases le_or_gt y (Local.span k (j+n)) with h|h
    · obtain ⟨i,a,b,c,d⟩ := ih h
      exact ⟨i,a,by omega,c,d⟩
    exact ⟨j+n,by omega,by omega,h,by rw [Nat.add_assoc];exact r⟩

theorem from_interior (big : 99 ≤ k) (pass : Pass k y)
    (left : k < y) (right : y ≤ Local.span k k) : Marked k (depth k y) := by
  have z : Local.span k 2=k := by simp [Local.span]
  have a : 2+(k-2)=k := by omega
  obtain ⟨j,hj,jk,l,r⟩ := trap_open (show 1 ≤ k-2 by omega)
    (show Local.span k 2 < y by omega) (show y ≤ Local.span k (2+(k-2)) by rwa [a])
  have top : j < k := by omega
  obtain ⟨t,tj,eq⟩ := pass j hj top l.le r
  have pos : 0 < t := by
    by_contra! h
    rw [show t=0 by omega,zero_mul,add_zero] at eq
    omega
  refine ⟨(k+1-j:ℕ),t,⟨by omega,by omega,by omega,by omega⟩,?_⟩
  have b := formula (show j ≤ k+1 by omega)
  have c := formula (k:=k) (j:=k+1) le_rfl
  unfold T at b c
  push_cast at c
  rw [eq]
  unfold depth cost
  push_cast [Nat.cast_sub (show j ≤ k+1 by omega)]
  linarith only [b,c]

theorem sample_flat (big : 99 ≤ k) (g : Interior k v m L)
    (l : k+3*m < y) (r : y+3*m ≤ Local.span k k) (cy : y ≡ L [MOD m])
    (i : ℤ) (hi : |i| ≤ 3) :
    Marked (stage ⟨k,false⟩ i) (walk ⟨k,false⟩ (depth k y) m i) := by
  have h := abs_le.mp hi
  have a := mul_le_mul_of_nonneg_right h.1 (Int.natCast_nonneg m)
  have b := mul_le_mul_of_nonneg_right h.2 (Int.natCast_nonneg m)
  let z := ((y:ℤ)+i*m).toNat
  have ze : (z:ℤ)=y+i*m := Int.toNat_of_nonneg (by omega)
  have lk : k < z := by omega
  have uk : z ≤ Local.span k k := by omega
  have c : z ≡ y [MOD m] := Nat.modEq_iff_dvd.mpr ⟨-i,by rw [ze];ring⟩
  have u : Pass k z := g.grid z lk.le (uk.trans g.full) (c.trans cy)
  have t := from_interior big u lk uk
  change Marked k (depth k y+24*(time (k+1)-time (k+1)-i*m))
  convert t using 1
  unfold depth
  rw [ze]
  ring

theorem edges (big : 99 ≤ k) (upper : 100*m ≤ 234*k^2) :
    72*m+24*k ≤ base k*k^2 ∧
    (base k+57)*k^2+72*m+24*k < 24*Local.span k (k+1) := by
  have lo : 171 ≤ base k := by unfold base; simp only [beq_iff_eq];split <;> omega
  have hi : base k+57 ≤ 4*k-158 := by unfold base; simp only [beq_iff_eq];split <;> omega
  have a := Nat.mul_le_mul_right (k^2) lo
  have b := Nat.mul_le_mul_right (k^2) (show base k+57+158 ≤ 4*k by omega)
  have c := Nat.mul_le_mul_right k big
  have e := area_full k
  rw [span_step,show k+1-k=1 by omega,mul_one]
  have w : 24*Local.span k k+16*k=4*k^3+12*k^2 := by
    exact_mod_cast (show 24*(Local.span k k:ℤ)+16*k=4*(k:ℤ)^3+12*(k:ℤ)^2 by omega)
  constructor <;> linarith only [a,b,c,w,upper,big]

theorem flat_block (big : 99 ≤ k) (g : Interior k v m L) (step : k^2 < 2*m)
    (tested : run ⟨k,false⟩ = true) : 234*k^2 < 100*m := by
  by_contra! upper
  obtain ⟨l,h⟩ := edges big upper
  have e : Local.span k (k+1)=Local.span k k+k := by
    rw [span_step,show k+1-k=1 by omega,mul_one]
  let y0 := Local.span k (k+1)-(base k+57)*k^2/24
  have z : (base k+57)*k^2=base k*k^2+57*k^2 := by ring
  have w : k+3*m < y0 := by unfold y0;omega
  have f : y0+m+3*m ≤ Local.span k k := by unfold y0;omega
  have t := g.full
  obtain ⟨y,y1,y2,c⟩ := next_hit (show 1 ≤ m by omega) (show y0 ≤ L by omega)
  refine sieve (q:=⟨k,false⟩) (w:=depth k y) (m:=m) tested ?_ ?_ ?_ ?_
    (sample_flat big g (by omega) (by omega) c)
  · change ((100*base k*k^2:ℕ):ℤ) ≤ 100*depth k y
    rw [Nat.mul_assoc]
    unfold depth
    unfold y0 at y1 y2
    omega
  · change 100*depth k y ≤ ((100*(base k+57)*k^2:ℕ):ℤ)
    rw [Nat.mul_assoc]
    unfold depth
    unfold y0 at y1 y2
    omega
  · change k^2/2 ≤ m
    omega
  change m ≤ 234*k^2/100
  omega

end A366724.Pin
#print axioms A366724.Pin.sample_flat
#print axioms A366724.Pin.edges

#print axioms A366724.Pin.flat_block
