import PinMask
import TokenBridge
namespace A366724.Pin
open Seven (Token cost)
open Local Quartic
variable {q : Task} {d j y k r n z m : ℕ} {w : ℤ}

def Marked (k : ℕ) (w : ℤ) : Prop :=
  ∃ d t : ℤ, Token k d t ∧ cost k d t=w

theorem locate_point (h : Marked k w) :
    ∃ d j y, Point k d j y ∧ 24*(y:ℤ)=w := by
  obtain ⟨a,t,⟨l,r,f,g⟩,e⟩ := h
  let d := a.toNat
  let j := ((k:ℤ)+1-a-t).toNat
  let y := arc k (d-1)+j*d
  have de : (d:ℤ)=a := Int.toNat_of_nonneg (by omega)
  have je : (j:ℤ)=k+1-a-t := Int.toNat_of_nonneg (by omega)
  have hk : d ≤ k := by omega
  refine ⟨d,j,y,⟨by omega,hk,by omega,rfl⟩,?_⟩
  have p := Int.ofNat_inj.mpr (arc_num hk)
  have u := Int.ofNat_inj.mpr (arc_pred (by omega : 1 ≤ d) hk)
  unfold y
  push_cast [Nat.cast_sub (by omega : d ≤ k+1)] at p u ⊢
  unfold cost at e
  rw [← de] at e je
  linarith only [p,u,e,congrArg (fun x : ℤ ↦ x*(d:ℤ)) je]

theorem time_eq (h : 2 ≤ k) : 24*time k=P k := by
  change 24*(P k/24)=P k
  rw [start_agree h,Int.mul_ediv_cancel_left _ (by decide : (24:ℤ) ≠ 0)]

def walk (q : Task) (w : ℤ) (m : ℕ) (i : ℤ) : ℤ :=
  w+24*(time (stage q i+1)-time (q.k+1)-i*m)

theorem sieve (h : run q=true) (a : (floorY q:ℤ) ≤ 100*w)
    (b : 100*w ≤ roofY q) (l : lower q ≤ m) (u : m ≤ upper q)
    (p : ∀ i : ℤ, |i| ≤ 3 → Marked (stage q i) (walk q w m i)) : False := by
  have g := p 0 (by decide)
  have k0 : stage q 0=q.k := by simp [stage]
  simp only [walk,k0,zero_mul,sub_self,mul_zero,add_zero] at g
  obtain ⟨d,j,y,f,e⟩ := locate_point g
  refine no_path (r:=m-lower q) h f (by omega) (by omega) (by unfold days;omega) ?_
  intro i hi
  obtain ⟨d',j',y',t,eq⟩ := locate_point (p i hi)
  refine ⟨d',j',y',t,?_⟩
  unfold walk at eq
  unfold offset
  rw [Nat.cast_sub l]
  linarith only [eq,e]

end A366724.Pin
#print axioms A366724.Pin.sieve
