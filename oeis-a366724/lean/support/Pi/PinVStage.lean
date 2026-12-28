import PinLink

namespace A366724.Pin
open Local Quartic Arc
open Seven (cost Token value value_eq area_full)
variable {K k v x m n y : ℕ} {i a b : ℤ}

theorem inside (big : 79 ≤ k) (vk : v ≤ k)
    (low : 50*(k:ℤ)^3 ≤ 100*value k v a) (high : 100*value k v a ≤ 390*(k:ℤ)^3) :
    (start k:ℤ) < a ∧ a < (start k:ℤ)+Local.span k k := by
  have n : (79:ℤ) ≤ k := by omega
  have c := mul_le_mul_of_nonneg_right n (sq_nonneg (k:ℤ))
  have f := mul_le_mul_of_nonneg_right n (Int.natCast_nonneg k)
  have s : (v:ℤ) ≤ k := by exact_mod_cast vk
  rw [value_eq (by omega : 2 ≤ k)] at low high
  constructor <;> linarith only [low,high,n,c,f,s,area_full k,Int.natCast_nonneg v]

theorem from_hit (big : 79 ≤ k) (vk : v ≤ k)
    (low : 50*(k:ℤ)^3 ≤ 100*value k v y) (high : 100*value k v y ≤ 390*(k:ℤ)^3)
    (hit : pos v y) : ∃ d t, Token k d t ∧ cost k d t=value k v y := by
  obtain ⟨lo,hi⟩ := inside big vk low high
  have step := start_step k (by omega)
  obtain ⟨o,e,s⟩ := same_phase (k:=k) (by omega) (by omega) (by omega) hit
  rcases row_rep s with z|⟨j,r,hj,jk,_,shift,cap⟩
  · omega
  have lr : r+1 ≤ j := by
    rw [span_step,shift] at cap
    exact Nat.le_of_mul_le_mul_right (Nat.le_of_add_le_add_left cap) (by omega)
  let d : ℤ := (k:ℤ)+1-j
  have t : Token k d ((r:ℤ)+1) := by unfold Token d;omega
  have z : (y:ℤ)+(k:ℤ)-v=start k+(Local.span k j:ℤ)+((r:ℤ)+1)*d := by
    have p := congrArg (fun n : ℕ ↦ (n:ℤ)) shift
    change ((o+(k-v):ℕ):ℤ)=((Local.span k j+(r+1)*(k+1-j):ℕ):ℤ) at p
    rw [Nat.cast_add,Nat.cast_sub vk,Nat.cast_add,Nat.cast_mul,Nat.cast_sub (by omega)] at p
    push_cast at p
    unfold d;rw [e,Nat.cast_add];linarith only [p]
  have b := Cross.span_closed k j (by omega)
  rw [← Local.span_agree] at b
  refine ⟨d,(r:ℤ)+1,t,?_⟩
  rw [value_eq (by omega : 2 ≤ k)]
  unfold cost
  unfold d at z ⊢
  linarith only [area_full k,b,z]

theorem select_hit {x m K : ℕ} (huge : 79 ≤ k) (vk : v ≤ k)
    (lo : x < start k) (hi : k < K)
    (initial : ∀ i : ℕ, x+i*m < start K → pos v (x+i*m))
    (md : (m:ℤ) ∣ a-x)
    (low : 50*(k:ℤ)^3 ≤ 100*value k v a) (high : 100*value k v a ≤ 390*(k:ℤ)^3) :
    ∃ d t, Token k d t ∧ cost k d t=value k v a := by
  obtain ⟨l,r⟩ := inside huge vk low high
  have u := start_step k (by omega)
  have v₁ := start_mono (show k+1 ≤ K by omega)
  let z := a.toNat
  have e : (z:ℤ)=a := by unfold z;omega
  rw [← e] at low high md ⊢
  have q := Nat.modEq_iff_dvd.mpr md
  obtain ⟨n,en⟩ := (Nat.modEq_iff_dvd' (by omega : x ≤ z)).mp q
  have s : z=x+n*m := by rw [mul_comm] at en;omega
  apply from_hit huge vk low high
  rw [s]
  exact initial _ (by omega)

theorem center (sm : floorY ⟨k,true⟩+2400*m ≤ roofY ⟨k,true⟩) (hm : 1 ≤ m) (x v : ℕ) :
    ∃ y : ℤ, (m:ℤ) ∣ y-x ∧ (floorY ⟨k,true⟩:ℤ) ≤ 100*value k v y ∧
    100*value k v y ≤ roofY ⟨k,true⟩ := by
  let a := (roofY ⟨k,true⟩:ℤ)-100*value k v x
  let q := a/(2400*m)
  have pos : 0 < 2400*(m:ℤ) := by positivity
  have small1 := Int.ofNat_le.mpr sm
  push_cast at small1
  have p : 0 ≤ a-2400*(m:ℤ)*q ∧ a-2400*(m:ℤ)*q < 2400*m := by
    unfold q
    rw [← Int.emod_def]
    exact ⟨Int.emod_nonneg _ pos.ne',Int.emod_lt_of_pos _ pos⟩
  refine ⟨(x:ℤ)-m*q,⟨-q,by ring⟩,?_⟩
  have y : value k v ((x:ℤ)-m*q) = value k v x+24*m*q := by unfold value;ring
  unfold a at p
  rw [y]
  constructor <;> linarith only [p.1,p.2,small1]

theorem walk_eq {y : ℤ} {j : ℕ} (hj : 1 ≤ j) (hk : 1 ≤ k)
    (eq : j=stage ⟨k,true⟩ i) :
    walk ⟨k,true⟩ (value k v y) (n*m) i=value j v (y+i*n*m) := by
  have a := time_eq (show 2 ≤ k+1 by omega)
  have b := time_eq (show 2 ≤ j+1 by omega)
  unfold walk
  rw [← eq]
  change value k v y+24*(time (j+1)-time (k+1)-i*↑(n*m))=_
  unfold value
  push_cast
  linarith only [a,b]

end A366724.Pin
#print axioms A366724.Pin.select_hit
#print axioms A366724.Pin.center
#print axioms A366724.Pin.walk_eq
