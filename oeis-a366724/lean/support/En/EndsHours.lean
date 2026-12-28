import EndsLong
import DateIff
namespace A366724.LastFour
open Local Depot Dates
variable {i j v k K x y m t : ℕ}

/-- Each possible phase and column determine a date after removal of the label. -/
def day (k i : ℕ) :=
  let j := group i
  floor24 k/24+k*i-delay j (i-triangle j)

def columns (K : ℕ) := triangle (K.log2+2)

theorem zero_day (k : ℕ) : day k 0=floor24 k/24 := by
  have g : group 0=1 := by decide
  simp [day,g,delay]

theorem bound_col (pj : 1 ≤ j) (ij : i < j) (h : j ≤ K.log2+1) :
    col j i < columns K := by
  have p : 2*triangle (K.log2+2)=(K.log2+2)*(K.log2+1) := by
    rw [twice,show K.log2+2-1=K.log2+1 by omega]
  have w : 2*triangle j+j=j*j := by
    rw [twice]
    have t := congrArg (fun z ↦ j*z) (Nat.sub_add_cancel pj)
    simpa only [Nat.mul_add,mul_one] using t
  have l := Nat.mul_le_mul (show j+1 ≤ K.log2+2 by omega) h
  unfold col columns
  linarith only [l,ij,p,w]

theorem on_day (vk : v < k) (site : Cross.located v x k) (e : y+v=x+1)
    (h : v ≤ K.log2+1) : ∃ i < columns K, day k i=y := by
  obtain ⟨o,ha,c,d⟩ := site
  have na : 24*(x+1)=floor24 k+24*o := by
    rw [← cast_floor (by omega : 1 ≤ k)] at c
    exact_mod_cast c
  rcases d with q|⟨j,r,w,hj,jk,rj,_,eq,vj⟩|q
  · omega
  · have z := number hj jk r
    have s : 24*(y+delay j r)=floor24 k+24*k*col j r := by
      linarith only [z,eq,vj,e,na]
    refine ⟨col j r,bound_col hj rj (by omega),?_⟩
    simp only [day,decode_group hj rj,show col j r-triangle j=r by unfold col;omega]
    rw [mul_assoc 24 k] at s
    omega
  omega

theorem one_slot (h : 1 ≤ k) (e : 24*(x:ℤ)=Quartic.P k) :
    day k 0=x := by
  rw [← cast_floor h] at e
  rw [zero_day]
  omega

theorem first_slot (K : ℕ) : 0 < columns K := by
  simpa [col,triangle] using bound_col (i:=0) (j:=1) (by decide) (by decide)
    (show 1 ≤ K.log2+1 by omega)

end A366724.LastFour
#print axioms A366724.LastFour.on_day
#print axioms A366724.LastFour.one_slot
