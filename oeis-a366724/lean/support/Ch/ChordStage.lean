import ChordVisit
import SevenLane

namespace A366724.Chord
open Local Quartic Arc
open Seven (heading cost change Token motion value value_eq area_full)
variable {K k v x m n y : ℕ} {i a b : ℤ}

theorem inside (big : 100 ≤ k) (vk : v ≤ k)
    (low : (k:ℤ)^3 ≤ value k v a) (high : 10*value k v a ≤ 39*(k:ℤ)^3) :
    (start k:ℤ) < a ∧ a < (start k:ℤ)+Local.span k k := by
  have n : (100:ℤ) ≤ k := by omega
  have c := mul_le_mul_of_nonneg_right n (sq_nonneg (k:ℤ))
  have f := mul_le_mul_of_nonneg_right n (Int.natCast_nonneg k)
  have s : (v:ℤ) ≤ k := by exact_mod_cast vk
  rw [value_eq (by omega : 2 ≤ k)] at low high
  constructor <;> linarith only [low,high,n,c,f,s,area_full k,Int.natCast_nonneg v]

theorem from_hit (big : 100 ≤ k) (vk : v ≤ k)
    (low : (k:ℤ)^3 ≤ value k v y) (high : 10*value k v y ≤ 39*(k:ℤ)^3)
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

theorem select_hit {x m K : ℕ} (huge : 100 ≤ k) (vk : v ≤ k)
    (lo : x < start k) (hi : k < K)
    (initial : ∀ i : ℕ, x+i*m < start K → pos v (x+i*m))
    (md : (m:ℤ) ∣ a-x)
    (low : (k:ℤ)^3 ≤ value k v a) (high : 10*value k v a ≤ 39*(k:ℤ)^3) :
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

theorem headingbound (big : 560 ≤ k) (lo : rate k ≤ n*m) (hi : n*m ≤ rate (k+1)) :
    10*|heading k n m| ≤ 61*(k:ℤ)^2 := by
  have lower := rate_closed (by omega : 2 ≤ k)
  have upper := rate_closed (by omega : 2 ≤ k+1)
  unfold Q at lower upper
  push_cast at upper
  have a : (rate k:ℤ) ≤ (n:ℤ)*m := by exact_mod_cast lo
  have b : (n:ℤ)*m ≤ rate (k+1) := by exact_mod_cast hi
  have kp : (560:ℤ) ≤ k := by omega
  have sq := mul_le_mul_of_nonneg_right kp (Int.natCast_nonneg k)
  rw [← abs_of_pos (show 0 < (10:ℤ) by decide),← abs_mul,abs_le,heading]
  constructor <;> linarith only [lower,upper,a,b,kp,sq]



theorem choose_center (big : 560 ≤ k)
    (lo : rate k ≤ n*m) (hi : n*m ≤ rate (k+1)) :
    ∃ z : ℕ, k ≤ z ∧ z ≤ k+1 ∧ 0 ≤ heading z n m ∧ 10*heading z n m ≤ 121*(z:ℤ)^2 := by
  have c := headingbound big lo hi
  have c1 := neg_le_abs (heading k n m)
  have k0 : (560:ℤ) ≤ k := by omega
  have kk := mul_le_mul_of_nonneg_right k0 (Int.natCast_nonneg k)
  rcases le_or_gt 0 (heading k n m) with g|g
  · exact ⟨k,le_rfl,by omega,g,by linarith only [c,le_abs_self (heading k n m),sq_nonneg (k:ℤ)]⟩
  refine ⟨k+1,by omega,le_rfl,?_⟩
  have eq : heading (k+1) n m = heading k n m+12*(k:ℤ)^2+48*(k:ℤ)+20 := by
    unfold heading
    push_cast
    ring
  rw [eq,Nat.cast_add,Nat.cast_one]
  constructor <;> linarith only [c,c1,g,kk,k0]


theorem remains (big : 560 ≤ k) (near : band k a)
    (lim : headingOK k b) (pi : |i| ≤ 3) :
    ((k:ℤ)+i)^3 ≤ a+change k b i ∧ 10*(a+change k b i) ≤ 39*((k:ℤ)+i)^3 := by
  have kp : (560:ℤ) ≤ k := by omega
  have ki := abs_le.mp pi
  have lo := pow_le_pow_left₀ (by omega : 0 ≤ (k:ℤ)-3)
    (show (k:ℤ)-3 ≤ k+i by omega) 3
  have hi := pow_le_pow_left₀ (by omega : 0 ≤ (k:ℤ)+i)
    (show (k:ℤ)+i ≤ k+3 by omega) 3
  have w := mul_le_mul_of_nonneg_right kp (Int.natCast_nonneg k)
  have gr := mul_le_mul_of_nonneg_right kp (sq_nonneg (k:ℤ))
  obtain ⟨l,r⟩ := abs_le.mp (change_bound kp pi lim)
  constructor <;> linarith only [lo,hi,l,r,near.1,near.2,w,gr,kp]

theorem pace (big : 560 ≤ k) (hi : n*m ≤ rate (k+1)) (nm : 8 ≤ n) :
    2400*m ≤ 51*k^3 := by
  have f := rate_closed (by omega : 2 ≤ k+1)
  have g := (Nat.mul_le_mul_right m nm).trans hi
  have kp : (560:ℤ) ≤ k := by omega
  have w := mul_le_mul_of_nonneg_right kp (Int.natCast_nonneg k)
  have gr := mul_le_mul_of_nonneg_right kp (sq_nonneg (k:ℤ))
  have l : 8*(m:ℤ) ≤ rate (k+1) := by exact_mod_cast g
  unfold Q at f
  push_cast at f
  exact_mod_cast (show 2400*(m:ℤ) ≤ 51*(k:ℤ)^3 by linarith only [gr,w,l,kp,f])

end A366724.Chord
#print axioms A366724.Chord.select_hit
#print axioms A366724.Chord.choose_center
#print axioms A366724.Chord.pace
