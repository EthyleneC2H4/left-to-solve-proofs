import PinFlatCase
import PinFlatFull
import PinPick
import PinVStage
namespace A366724.Pin
open Local
open Seven (value)
variable {K k v x m n : ℕ} {u : ℕ → ℕ}

theorem vertical (hk : 82 ≤ k) (hi : k < 596)
    (vk : v+3 ≤ k) (b : Bar k n m) (hm : 1 ≤ m)
    (x0 : x < start (k-3)) (kk : k+4 ≤ K)
    (path : ∀ i : ℕ, x+i*m < start K → pos v (x+i*m))
    (done : run (up k)=true) : False := by
  obtain ⟨y,md,l,h⟩ := center b.shape hm x v
  refine sieve (q:=up k) (m:=n*m) done l h b.lo b.hi ?_
  intro i hi'
  have range := abs_le.mp hi'
  let j := stage (up k) i
  have e : (j:ℤ)=k+i := by
    change ((((k:ℤ)+i).toNat):ℤ)=_
    omega
  obtain ⟨a,c⟩ := safe hk hi b l h hi'
  have g : walk (up k) (value k v y) (n*m) i=value j v (y+i*n*m) :=
    walk_eq (j:=j) (by omega) (by omega) rfl
  rw [g] at a c ⊢
  refine select_hit (k:=j) (m:=m) (x:=x) (by omega) (by omega)
    (x0.trans_le (start_mono (by omega))) (by omega) path ?_ a c
  rw [show y+i*n*m-x=(y-x)+i*n*m by ring]
  exact dvd_add md (dvd_mul_left _ _)

theorem require_up (hv : 2 ≤ v) (hm : 1 ≤ m) (p : Cross.path v x m u)
    (e : K = u (v+1)) (near : K ≤ 16*v) (lo : 100 ≤ K) (hi : K < 600)
    (ak : u 0+3 ≤ K) (m0 : (K-1)^2 < 2*m) :
    ∃ k, 82 ≤ k ∧ k < 596 ∧ run (up k) ≠ true := by
  obtain ⟨f,g⟩ := A366724.Inner.path_cap hv hm p e near lo
  have t := bar_limit f hm lo hi g
  obtain ⟨_,va,l0,r0⟩ := as_pos (p 0 (by omega))
  rw [zero_mul,add_zero] at l0 r0
  have gap := gap_fit (show v < K by omega) (Rigid.ends hv hm p e).1
  obtain ⟨L,inK⟩ := RowTest.middle hv hm p (show u 0 < K-1 by omega) (by omega)
  have hstep := flat_block (by omega) inK m0 (batchFlatFull _ (by omega) (by omega))
  have hsites := sites lo hi g gap t l0 f.top hstep
  obtain ⟨k,n,h,j,kk,b⟩ := dispatch hi hm hsites
  have pts (i : ℕ) (lt : x+i*m < start K) : pos v (x+i*m) := by
    have y := Nat.le_of_mul_le_mul_right
      (show i*m ≤ (v+1)*m by have := f.last;omega) hm
    exact (as_pos (p _ y)).1
  exact ⟨k,h,by omega,vertical h (by omega) (by omega) b hm
    (r0.trans_le (start_mono (by omega))) kk pts⟩

end A366724.Pin
#print axioms A366724.Pin.vertical
#print axioms A366724.Pin.require_up
