import CubicHeight
import DateRaw

namespace A366724.Jet
open Series Dates
variable {v x m K k o j r w : ℕ} {u : ℕ → ℕ}

theorem bounds (hj : 1 ≤ j) (j4 : j ≤ 4) (hr : r < j) :
    col j r ≤ 9 ∧ delay j r ≤ 21 := by
  have g : ∀ j r : Fin 5, 1 ≤ j.val → r.val < j.val →
      col j.val r.val ≤ 9 ∧ delay j.val r.val ≤ 21 := by decide +kernel
  exact g ⟨j,by omega⟩ ⟨r,by omega⟩ hj hr

theorem relation (i : Index) (e : 24*((x+i.val*m:ℕ)+1:ℤ)=Quartic.P k+24*o)
    (w : o+delay j r=k*col j r+v) :
    quartic (2*(k:ℤ)+1)+192*col j r*(2*(k:ℤ)+1) -
      (((384*(x+1)+576*m:ℕ):ℤ)+abscissa i*(192*m)) =
      1863+192*(col j r:ℤ)+384*delay j r-384*v := by
  have g := Int.ofNat_inj.mpr w
  unfold quartic abscissa
  unfold Quartic.P at e
  push_cast at e g ⊢
  linarith only [e,g]

theorem costs (i : Index) (sv : v ≤ 4) (vk : v < k)
    (h : Cross.located v (x+i.val*m) k) :
    ∃ s : ℤ, (0 ≤ s ∧ s ≤ 9) ∧
      |quartic (2*(k:ℤ)+1) + 192*s*(2*(k:ℤ)+1) -
        (((384*(x+1)+576*m:ℕ):ℤ)+abscissa i*(192*m))| ≤ 100000 := by
  obtain ⟨o,_,e,b⟩ := h
  rcases b with n|⟨j,r,w,hj,jk,hr,_,eq,jv⟩|n
  · omega
  · have f := number hj jk r
    obtain ⟨c,l⟩ := bounds hj (by omega) hr
    refine ⟨col j r,⟨by omega,by omega⟩,?_⟩
    rw [relation (j:=j) (r:=r) (o:=o) (v:=v) i e (by omega),abs_le]
    omega
  omega

theorem samples (hv : 2 ≤ v) (sv : v ≤ 4) (h : Cross.path v x m u) (vk : v < u 0)
    (endp : K=u (v+1)) :
    ∃ s : Vec ℤ, Fits K m (384*(x+1)+576*m) (fun i ↦ 2*(u i:ℤ)+1) s := by
  have hi (i : Index) : i.val ≤ v+1 := by have := i.isLt;omega
  have low (i : Index) := vk.trans_le (Cross.path_mono h (Nat.zero_le _) (hi i))
  choose s e using (fun i : Index ↦ costs i sv (low i) (h i (hi i)))
  refine ⟨s,fun i ↦ ⟨?_,e i⟩⟩
  change 0 ≤ 2*(u i.val:ℤ)+1 ∧ 2*(u i.val:ℤ)+1 ≤ 4*K
  have a := low i
  have b := Cross.path_mono h (hi i) le_rfl
  omega

end A366724.Jet
#print axioms A366724.Jet.costs
#print axioms A366724.Jet.samples

