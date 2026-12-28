import HorizWidth
namespace A366724.Horizontal
open Local RowTest
open Seven (cost)
variable {k j y m L : ℕ} {q : Sector} {n : ℕ}

def value (k y : ℕ) : ℤ := 24*((Local.span k (k+1):ℤ)-y)

theorem readHit (a : 2 ≤ j) (b : j < k) (h : Hit k j y) :
    ∃ t : ℤ, Mark k (k+1-j:ℕ) t ∧ cost k (k+1-j:ℕ) t=value k y := by
  obtain ⟨r,rr,eq⟩ := h
  refine ⟨r,⟨by omega,by omega,by omega,by omega⟩,?_⟩
  have left := formula (show j ≤ k+1 by omega)
  have right := formula (k:=k) (j:=k+1) le_rfl
  unfold T at left right
  push_cast at right
  rw [eq]
  unfold value cost
  push_cast [Nat.cast_sub (show j ≤ k+1 by omega)]
  linarith only [left,right]

theorem available (large : 599 ≤ k) (pass : Pass k y)
    (left : k ≤ y) (right : y ≤ Local.span k k) :
    ∃ d t : ℤ, Mark k d t ∧ cost k d t=value k y := by
  have z : Local.span k 2=k := by simp [Local.span]
  have a : 2+(k-2)=k := by omega
  obtain ⟨j,hj,jk,l,r⟩ := trap (show 1 ≤ k-2 by omega)
    (show Local.span k 2 ≤ y by omega) (show y ≤ Local.span k (2+(k-2)) by rwa [a])
  have top : j < k := by omega
  exact ⟨_,readHit hj top (pass j hj top l r)⟩

theorem five (big : 599 ≤ k) (g : Grid k m false L) (full : Local.span k k ≤ L)
    (y0 : k+2*m ≤ y) (y1 : y+2*m ≤ Local.span k k) (co : y ≡ L [MOD m])
    (i : ℤ) (hi : |i| ≤ 2) :
    ∃ d r : ℤ, Mark k d r ∧ cost k d r=value k y + 24*m*i := by
  have ix := abs_le.mp hi
  have l := mul_le_mul_of_nonneg_right ix.1 (Int.natCast_nonneg m)
  have r := mul_le_mul_of_nonneg_right ix.2 (Int.natCast_nonneg m)
  let z := ((y:ℤ)-i*m).toNat
  have ze : (z:ℤ)=y-i*m := Int.toNat_of_nonneg (by omega)
  have lk : k ≤ z := by omega
  have uk : z ≤ Local.span k k := by omega
  have cy : z ≡ y [MOD m] := Nat.modEq_iff_dvd.mpr ⟨i,by rw [ze];ring⟩
  have pass : Pass k z := g z lk (uk.trans full) (cy.trans co)
  obtain ⟨d,t,p,e⟩ := available big pass lk uk
  refine ⟨d,t,p,?_⟩
  rw [e]
  unfold value
  rw [ze];ring

theorem prevent (big : 599 ≤ k) (g : Grid k m false L)
    (full : Local.span k k ≤ L) (mp : 1 ≤ m) (cost : 10*m ≤ 17*k^2)
    (ad : Admit q) (cert : checked q n)
    (bot : q.lo*k^2 ≤ 10000*m) (top : 10000*m ≤ q.hi*k^2) : False := by
  obtain ⟨j,p,hp,j0,cap,wide,h⟩ := place big ad mp top
  have left := edge big cost j0 (by omega)
  have right := far_edge big cost j0 cap
  have le := span_floor (k:=k) (j:=j) (q:=p) cap
  obtain ⟨y,y0,y1,co⟩ := next_hit mp (by omega : Local.span k j ≤ L)
  obtain ⟨i,ji,ij,l,r⟩ := trap hp y0 (show y ≤ Local.span k (j+p) by omega)
  have it : i < k := by omega
  have ip : 2 ≤ i := by omega
  have pass : Pass k y := g y (by omega) (by omega) co
  obtain ⟨t,ht,eq⟩ := readHit ip it (pass _ ip it l r)
  refine obstruction (m:=m) (h i ji ij) cert (by omega) (by exact_mod_cast cost)
    (by exact_mod_cast bot) (by exact_mod_cast top) ht ?_
  rw [eq]
  exact five big g full (by omega) (by omega) co

end A366724.Horizontal
#print axioms A366724.Horizontal.five
#print axioms A366724.Horizontal.prevent
