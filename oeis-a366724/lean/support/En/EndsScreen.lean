import EndsHours

namespace A366724.LastFour
open Local Dates
variable {r d b k T m v x : ℕ}

def legal (r d b : ℕ) :=
  let w := R r d (center b)
  decide (129 ≤ r ∧ 0 < d ∧ d < 5*r ∧ r+d < b ∧ 50000 < b+r ∧
    -(center b)^2 < 2*w ∧ 2*w < (center b)^2 ∧
    (w=0 ∨ (b=r+d+1 ∧ w= -192) ∨ (9*r ≤ b ∧ d<r)))

def scan (k b : ℕ) :=
  Pin.all (fun i ↦ Pin.all (fun j ↦ clean (day k i) (day k i-day b j)) (columns k)) (columns k)

def screen (r d : ℕ) :=
  let b := locate r d
  if legal r d b then scan (b+r) b else true

theorem accepts (h : type_of% @OMA.S_oeis_a366724.main) (r d : ℕ) :
    screen r d=true := by
  simp only [screen]
  split
  · exact Pin.all_good.mpr fun _ _ ↦ Pin.all_good.mpr fun _ _ ↦ Dates.result.mp h _ _
  rfl

theorem Lens.transfer (l : Lens r d b) (bk : k=b+r) (high : 50000 < k)
    (w : R r d (center b)=0 ∨ (b=r+d+1 ∧ R r d (center b)= -192) ∨ 9*r ≤ b)
    (last : ∃ i < columns k, day k i=T)
    (pen : ∃ j < columns k, day b j+m=T)
    (bad : clean T m=false) : screen r d=false := by
  subst k
  have t := l.last high
  have s : legal r d b=true := by
    simp only [legal,decide_eq_true_eq]
    refine ⟨t,l.dp,l.ratio,l.inside,high,l.above,l.below,?_⟩
    exact w.imp_right fun h ↦ h.imp_right fun j ↦ ⟨j,l.small j⟩
  obtain ⟨i,il,fi⟩ := last
  obtain ⟨j,jl,fj⟩ := pen
  simp only [screen,l.identifies (by omega),s,if_true]
  rw [← Bool.not_eq_true]
  intro ok
  have n := Pin.all_good.mp (Pin.all_good.mp ok i il) j jl
  rw [fi,show T-day b j=m by omega,bad] at n
  contradiction

theorem Lens.transfer_late (l : Lens r d b) (bk : k=b+r) (high : 50000 < k)
    (h : 9*r ≤ b) (vm : v < b) (vl : 2^(v-1) ≤ k)
    (step : 1 ≤ m)
    (z : Cross.located v (x+v*m) b) (y : Cross.located v (x+(v+1)*m) k)
    (t : T+v=x+(v+1)*m+1) (bad : clean T m=false) : screen r d=false := by
  have limit : v ≤ k.log2+1 := by
    have a := (Nat.le_log2 (show k ≠ 0 by omega)).mpr vl
    omega
  have m1 := Nat.mul_le_mul_left v step
  have eq : (T-m)+v=x+v*m+1 := by
    rw [Nat.add_mul,one_mul] at t
    omega
  obtain ⟨j,jp,g⟩ := on_day vm z eq limit
  have u : v < k := by omega
  apply l.transfer bk high (.inr (.inr h)) (on_day u y t limit) _ bad
  rw [Nat.add_mul,one_mul] at t
  exact ⟨j,jp,by omega⟩

end A366724.LastFour
#print axioms A366724.LastFour.accepts
#print axioms A366724.LastFour.Lens.transfer
#print axioms A366724.LastFour.Lens.transfer_late
